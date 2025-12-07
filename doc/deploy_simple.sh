#!/usr/bin/env bash
set -euo pipefail

# ====== تنظیمات ======
REPO_SSH="git@github.com:codevteam/alpha.git"
APP_DIR="/var/www/alpha"
DEPLOY_USER="root"
APP_URL="http://45.139.11.60"
DB_NAME="alpha"
DB_USER="root"
DB_PASS="zxcasdqwe123!@#"
# ====================

apt update -y
apt install -y nginx git php php-fpm php-mbstring php-xml php-bcmath php-json php-curl php-zip php-mysql php-gd php-intl unzip zip composer

# ساخت مسیر پروژه
mkdir -p "$APP_DIR"
chown -R "$DEPLOY_USER":www-data "$APP_DIR"

# clone یا pull
if [ ! -d "$APP_DIR/.git" ]; then
    git clone "$REPO_SSH" "$APP_DIR"
else
    cd "$APP_DIR" && git pull
fi

# composer
cd "$APP_DIR"
composer install --no-interaction --prefer-dist

# env
if [ ! -f .env ]; then
    cp .env.example .env
fi

sed -i "s|APP_URL=.*|APP_URL=$APP_URL|" .env
sed -i "s|DB_DATABASE=.*|DB_DATABASE=$DB_NAME|" .env
sed -i "s|DB_USERNAME=.*|DB_USERNAME=$DB_USER|" .env
sed -i "s|DB_PASSWORD=.*|DB_PASSWORD=$DB_PASS|" .env

# key + migrate
php artisan key:generate || true
php artisan migrate --force || true
php artisan storage:link || true

# permissions
chown -R "$DEPLOY_USER":www-data "$APP_DIR"
chmod -R 775 storage bootstrap/cache

# nginx config
cat > /etc/nginx/sites-available/default <<NGCONF
server {
    listen 80 default_server;
    server_name _;
    root $APP_DIR/public;

    index index.php;

    location / {
        try_files \$uri \$uri/ /index.php?\$query_string;
    }

    location ~ \.php\$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/run/php/php-fpm.sock;
    }

    location ~ /\.ht {
        deny all;
    }
}
NGCONF

nginx -t && systemctl reload nginx

echo "=== DONE ==="
