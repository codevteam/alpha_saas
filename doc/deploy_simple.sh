#!/usr/bin/env bash
set -euo pipefail

# === === === تنظیمات === === ===
REPO_SSH="git@github.com:codevteam/alpha.git"
APP_DIR="/var/www/alpha"
SERVER_IP="45.139.11.60"
DEPLOY_USER="root"

DB_NAME="alpha"
DB_USER="root"
DB_PASS="zxcasdqwe123!@#"
DB_SQL_FILE="/root/alpha.sql"  # مسیر فایل sql که میخوای ایمپورت کنی

GITHUB_SSH_KEY_COMMENT="server-deploy-key"
# ===========================

echo "=== STEP 1: نصب پیش‌نیازها ==="
apt update -y && apt upgrade -y
apt install -y sudo curl wget git nginx unzip zip mysql-server php8.3 php8.3-cli php8.3-common php8.3-fpm \
php8.3-mbstring php8.3-xml php8.3-bcmath php8.3-curl php8.3-zip php8.3-mysql php8.3-gd php8.3-intl unzip zip composer

# ======================
# STEP 2 — SSH DEPLOY KEY
# ======================
echo "=== STEP 2: بررسی یا ایجاد کلید SSH ==="
SSH_DIR="/root/.ssh"
mkdir -p "$SSH_DIR"
chmod 700 "$SSH_DIR"

if [ ! -f "$SSH_DIR/id_ed25519" ]; then
    echo "→ کلید وجود ندارد، در حال ساخت کلید جدید..."
    ssh-keygen -t ed25519 -C "$GITHUB_SSH_KEY_COMMENT" -f "$SSH_DIR/id_ed25519" -N ""
else
    echo "→ کلید SSH از قبل وجود دارد، از همان استفاده می‌شود."
fi

echo ""
echo "=== لطفا این public key را در GitHub → Deploy Keys اضافه کن ==="
echo "--------------------------------------------------------------------"
cat "$SSH_DIR/id_ed25519.pub"
echo "--------------------------------------------------------------------"
echo "بعد از اضافه کردن کلید، Enter بزن تا ادامه دهم..."
read -r _

# اضافه کردن github به known_hosts
ssh-keyscan github.com >> "$SSH_DIR/known_hosts" 2>/dev/null
ssh -T git@github.com || true

# ======================
# STEP 3 — تنظیم دیتابیس MySQL
# ======================
echo "=== STEP 3: تنظیم دیتابیس MySQL ==="
mysql -e "CREATE DATABASE IF NOT EXISTS \`$DB_NAME\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
mysql -e "CREATE USER IF NOT EXISTS '$DB_USER'@'%' IDENTIFIED BY '$DB_PASS';"
mysql -e "GRANT ALL PRIVILEGES ON \`$DB_NAME\`.* TO '$DB_USER'@'%';"
mysql -e "GRANT ALL PRIVILEGES ON \`$DB_NAME\`.* TO '$DB_USER'@'localhost';"
mysql -e "FLUSH PRIVILEGES;"

# امکان دسترسی بیرونی
sed -i "s/^bind-address.*/bind-address = 0.0.0.0/" /etc/mysql/mysql.conf.d/mysqld.cnf
systemctl restart mysql

# ایمپورت SQL
if [ -f "$DB_SQL_FILE" ]; then
    echo "→ در حال ایمپورت فایل SQL به دیتابیس..."
    mysql -u "$DB_USER" -p"$DB_PASS" "$DB_NAME" < "$DB_SQL_FILE"
else
    echo "⚠ فایل SQL پیدا نشد: $DB_SQL_FILE"
fi

# ======================
# STEP 4 — کلون پروژه
# ======================
echo "=== STEP 4: کلون پروژه ==="
mkdir -p "$APP_DIR"
chown -R "$DEPLOY_USER":www-data "$APP_DIR"

if [ ! -d "$APP_DIR/.git" ]; then
    git clone "$REPO_SSH" "$APP_DIR"
else
    echo "→ ریپو وجود دارد، git pull انجام می‌شود."
    (cd "$APP_DIR" && git pull)
fi

# ======================
# STEP 5 — Composer
# ======================
if ! command -v composer >/dev/null 2>&1; then
    echo "=== نصب Composer ==="
    EXPECTED_SIGNATURE=$(curl -s https://composer.github.io/installer.sig)
    php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');"
    php composer-setup.php --install-dir=/usr/local/bin --filename=composer
    rm composer-setup.php
fi

cd "$APP_DIR"
composer install --no-interaction --prefer-dist --optimize-autoloader

# ======================
# STEP 6 — ENV
# ======================
echo "=== STEP 6: کپی و تنظیم .env ==="
cp .env.example .env
sed -i "s|APP_URL=.*|APP_URL=http://$SERVER_IP|" .env
sed -i "s/DB_CONNECTION=.*/DB_CONNECTION=mysql/" .env
sed -i "s/DB_DATABASE=.*/DB_DATABASE=$DB_NAME/" .env
sed -i "s/DB_USERNAME=.*/DB_USERNAME=$DB_USER/" .env
sed -i "s/DB_PASSWORD=.*/DB_PASSWORD=$DB_PASS/" .env

# ======================
# STEP 7 — Permissions
# ======================
echo "=== STEP 7: تنظیم پرمیشن‌ها ==="
chown -R "$DEPLOY_USER":www-data "$APP_DIR"
chmod -R 775 storage bootstrap/cache

# ======================
# STEP 8 — NGINX
# ======================
echo "=== STEP 8: تنظیم nginx ==="
NGINX_CONF="/etc/nginx/sites-available/laravel-app"

cat > "$NGINX_CONF" <<EOF
server {
    listen 80;
    server_name $SERVER_IP;
    root $APP_DIR/public;

    index index.php;

    location / {
        try_files \$uri \$uri/ /index.php?\$query_string;
    }

    location ~ \.php\$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/run/php/php8.3-fpm.sock;
        fastcgi_param SCRIPT_FILENAME \$realpath_root\$fastcgi_script_name;
        include fastcgi_params;
    }
}
EOF

ln -sf "$NGINX_CONF" /etc/nginx/sites-enabled/default
nginx -t && systemctl reload nginx

echo ""
echo "======================================"
echo "🎉 دیپلوی کامل شد!"
echo "آدرس سایت:"
echo "➡ http://$SERVER_IP/"
echo "======================================"
