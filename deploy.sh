# install curl
apt update
apt install curl

# install nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash

# configure nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# install node
nvm install node


# install composer
php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');"
php composer-setup.php
php -r "unlink('composer-setup.php');"

# configure to composer to become global command
mv composer.phar /usr/local/bin/composer
chmod +x /usr/local/bin/composer


# install npm packages
npm install -y

# create npm components
npm run build


# install components
composer install --no-dev --optimize-autoloader

# create missing folders
mkdir -p /home/site/wwwroot/framework/cache /home/site/wwwroot/storage/framework/views

# perform migration
cd /home/site/wwwroot

php artisan migrate:fresh --force
php artisan config:cache
php artisan route:cache
php artisan view:cache

php artisan storage:link
