#!/bin/bash
set -e

echo "🚀 Starting base server setup..."

# Update packages
sudo apt update && sudo apt upgrade -y

# Add PHP PPA
sudo apt install -y software-properties-common
sudo add-apt-repository ppa:ondrej/php -y
sudo apt update

# Install PHP 8.2 + extensions
sudo apt install -y php8.2 php8.2-fpm php8.2-mysql php8.2-cli php8.2-mbstring php8.2-xml \
php8.2-bcmath php8.2-curl php8.2-zip php8.2-readline php8.2-common php8.2-soap php8.2-intl php8.2-gd unzip curl git



# Install Composer
php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');"
sudo php composer-setup.php --install-dir=/usr/local/bin --filename=composer
php -r "unlink('composer-setup.php');"
composer --version

# Install Nginx
sudo apt install -y nginx

# Install Supervisor
sudo apt install -y supervisor


# Install Node.js (18 LTS)
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs build-essential

# Enable & Restart services
sudo systemctl enable php8.2-fpm nginx supervisor
sudo systemctl restart php8.2-fpm nginx supervisor

echo "✅ Server setup completed!"
php -v
composer --version
nginx -v
node -v
npm -v
