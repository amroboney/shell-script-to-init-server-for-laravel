#!/bin/bash
set -e

read -p "Enter Laravel app name: " LARAVEL_APP
read -p "Enter domain name (e.g. example.com): " DOMAIN

APP_PATH="/var/www/$LARAVEL_APP"

NGINX_CONF="/etc/nginx/sites-available/$LARAVEL_APP"

sudo tee $NGINX_CONF > /dev/null <<EOL
server {
    listen 80;
    server_name $DOMAIN;
    root $APP_PATH/public;

    index index.php index.html;

    location / {
        try_files \$uri \$uri/ /index.php?\$query_string;
    }

    location ~ \.php\$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/var/run/php/php8.2-fpm.sock;
        fastcgi_param SCRIPT_FILENAME \$document_root\$fastcgi_script_name;
        include fastcgi_params;
    }

    location ~ /\.ht {
        deny all;
    }
}
EOL

sudo ln -s $NGINX_CONF /etc/nginx/sites-enabled/
sudo nginx -t && sudo systemctl reload nginx

echo "✅ Nginx configured for $DOMAIN"
