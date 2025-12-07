#!/usr/bin/env bash
set -euo pipefail

# === === ===  باید اینها رو تنظیم کنید === === ===
REPO_SSH="git@github.com:codevteam/alpha.git"        # git@github.com:you/repo.git
APP_DIR="/var/www/alpha" # /var/www/myapp
DOMAIN="givapp.ir"            # example.com
DEPLOY_USER="root"         # ubuntu یا اسم یوزر شما
DB_NAME="alpha"
DB_USER="root"
DB_PASS="zxcasdqwe123!@#"
GITHUB_SSH_KEY_COMMENT="deploy-key-$(echo $DOMAIN | tr . -)"
# === === === end variables === === ===

# update & basics
apt update && apt upgrade -y
apt install -y sudo curl wget ca-certificates lsb-release gnupg apt-transport-https unzip zip software-properties-common

# install nginx, git, mysql
apt install -y nginx git mysql-server

# install PHP 8.3 and common extensions (adjust if you want 8.4 via ondrej)
apt install -y php8.3 php8.3-fpm php8.3-mbstring php8.3-xml php8.3-bcmath php8.3-json php8.3-curl php8.3-zip php8.3-mysql php8.3-gd php8.3-intl php8.3-cli

# install composer (global)
EXPECTED_SIGNATURE=$(curl -s https://composer.github.io/installer.sig)
php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');"
php -r "if (hash_file('sha384','composer-setup.php') === '$EXPECTED_SIGNATURE') { echo 'Installer verified'; } else { echo 'Installer corrupt'; unlink('composer-setup.php'); exit(1);} echo PHP_EOL;"
php composer-setup.php --install-dir=/usr/local/bin --filename=composer
rm composer-setup.php

# create deploy user (if not exist) and give permissions
if ! id -u "$DEPLOY_USER" >/dev/null 2>&1; then
  adduser --disabled-password --gecos "" "$DEPLOY_USER"
  usermod -aG www-data "$DEPLOY_USER"
fi

# create app dir
mkdir -p "$APP_DIR"
chown -R "$DEPLOY_USER":www-data "$APP_DIR"
chmod -R 775 "$APP_DIR"

# configure MySQL: create database & user
# note: mysql must be secured separately (mysql_secure_installation recommended)
mysql -e "CREATE DATABASE IF NOT EXISTS \`$DB_NAME\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
mysql -e "CREATE USER IF NOT EXISTS '$DB_USER'@'localhost' IDENTIFIED BY '$DB_PASS';"
mysql -e "GRANT ALL ON \`$DB_NAME\`.* TO '$DB_USER'@'localhost';"
mysql -e "FLUSH PRIVILEGES;"

# setup SSH key for git deploy (as DEPLOY_USER)
sudo -u "$DEPLOY_USER" bash <<EOF
set -e
SSH_DIR="\$HOME/.ssh"
mkdir -p "\$SSH_DIR"
chmod 700 "\$SSH_DIR"
if [ ! -f "\$SSH_DIR/id_rsa" ]; then
  ssh-keygen -t ed25519 -C "$GITHUB_SSH_KEY_COMMENT" -f "\$SSH_DIR/id_rsa" -N ""
  echo "---- ADD THIS PUBLIC KEY TO GITHUB DEPLOY KEYS OR YOUR REPO ----"
  cat "\$SSH_DIR/id_rsa.pub"
  echo "--------------------------------------------------------------"
fi
# optional: configure git user
git config --global user.name "Deploy Bot"
git config --global user.email "deploy@${DOMAIN#*.}"
EOF

# clone repo as deploy user (first time)
if [ ! -d "$APP_DIR/.git" ]; then
  sudo -u "$DEPLOY_USER" git clone "$REPO_SSH" "$APP_DIR"
else
  echo "Repo already present; doing git pull"
  sudo -u "$DEPLOY_USER" bash -c "cd $APP_DIR && git pull"
fi

# install composer deps
cd "$APP_DIR"
sudo -u "$DEPLOY_USER" composer install --no-interaction --prefer-dist --optimize-autoloader

# copy env
if [ ! -f .env ]; then
  sudo -u "$DEPLOY_USER" cp .env.example .env || echo "Please create .env"
fi

# update env DB settings (simple replace; adjust if .env uses different keys)
sed -i "s/DB_DATABASE=.*/DB_DATABASE=$DB_NAME/" .env
sed -i "s/DB_USERNAME=.*/DB_USERNAME=$DB_USER/" .env
sed -i "s/DB_PASSWORD=.*/DB_PASSWORD=$DB_PASS/" .env
sed -i "s/APP_URL=.*/APP_URL=https:\/\/$DOMAIN/" .env

# permissions
chown -R "$DEPLOY_USER":www-data "$APP_DIR"
find "$APP_DIR" -type f -exec chmod 664 {} \;
find "$APP_DIR" -type d -exec chmod 775 {} \;
mkdir -p storage framework bootstrap/cache
chown -R "$DEPLOY_USER":www-data storage bootstrap/cache
chmod -R ug+rwx storage bootstrap/cache

# artisan commands
sudo -u "$DEPLOY_USER" php artisan key:generate || true
sudo -u "$DEPLOY_USER" php artisan migrate --force || true
sudo -u "$DEPLOY_USER" php artisan storage:link || true
sudo -u "$DEPLOY_USER" php artisan config:cache || true
sudo -u "$DEPLOY_USER" php artisan route:cache || true
sudo -u "$DEPLOY_USER" php artisan view:cache || true

# nginx site config
NGINX_CONF="/etc/nginx/sites-available/$DOMAIN"
cat > "$NGINX_CONF" <<NGCONF
server {
    listen 80;
    server_name $DOMAIN www.$DOMAIN;
    root $APP_DIR/public;

    add_header X-Frame-Options "SAMEORIGIN";
    add_header X-Content-Type-Options "nosniff";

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

    location ~ /\.ht {
        deny all;
    }
}
NGCONF

ln -sf "$NGINX_CONF" /etc/nginx/sites-enabled/
nginx -t
systemctl reload nginx

# install certbot and obtain cert
apt install -y certbot python3-certbot-nginx
certbot --nginx -d "$DOMAIN" -d "www.$DOMAIN" --non-interactive --agree-tos -m "admin@$DOMAIN" || true

echo "=== DEPLOY DONE ==="
echo "If you used SSH key, add the printed public key to GitHub deploy keys (read-only) or to your account."
