#!/bin/bash
set -e

read -p "Enter Laravel app name: " LARAVEL_APP
read -p "Enter GitHub repository (git@github.com:user/repo.git): " GITHUB_REPO

APP_PATH="/var/www/$LARAVEL_APP"
mkdir $LARAVEL_APP
# Clone app
sudo git clone $GITHUB_REPO $APP_PATH

# Set permissions
sudo chown -R www-data:www-data $APP_PATH
sudo chmod -R 775 $APP_PATH/storage $APP_PATH/bootstrap/cache

# Install dependencies
cd $APP_PATH
composer install --optimize-autoloader --no-dev

# Setup env
if [ ! -f .env ]; then
  cp .env.example .env
  php artisan key:generate
fi

echo "✅ Laravel app $LARAVEL_APP deployed at $APP_PATH"
