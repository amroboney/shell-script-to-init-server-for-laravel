#!/bin/bash
set -e

read -p "Enter Laravel app name: " LARAVEL_APP
read -p "Enter Number of process: " PROCESS_NO
APP_PATH="/var/www/$LARAVEL_APP"

SUP_CONF="/etc/supervisor/conf.d/${LARAVEL_APP}-worker.conf"

sudo tee $SUP_CONF > /dev/null <<EOL
[program:${LARAVEL_APP}-worker]
process_name=%(program_name)s_%(process_num)02d
command=php $APP_PATH/artisan queue:work --sleep=3 --tries=3 --max-time=3600
autostart=true
autorestart=true
user=www-data
numprocs=${PROCESS_NO}
redirect_stderr=true
stdout_logfile=$APP_PATH/storage/logs/worker.log
EOL

sudo supervisorctl reread
sudo supervisorctl update
sudo supervisorctl start ${LARAVEL_APP}-worker:*

echo "✅ Supervisor configured for $LARAVEL_APP queue workers"
