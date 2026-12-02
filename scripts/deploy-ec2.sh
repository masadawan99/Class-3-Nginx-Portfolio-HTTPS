#!/usr/bin/env bash
# Deploy static site to /var/www/mysite with www-data ownership
set -euo pipefail

sudo mkdir -p /var/www/mysite
sudo rm -rf /var/www/mysite/*
sudo cp -r ./site/* /var/www/mysite/

# Dirs 755, files 644 (never chmod 777)
sudo chown -R www-data:www-data /var/www/mysite
sudo find /var/www/mysite -type d -exec chmod 755 {} \;
sudo find /var/www/mysite -type f -exec chmod 644 {} \;

sudo cp ./nginx/mysite.conf /etc/nginx/sites-available/mysite
sudo ln -sf /etc/nginx/sites-available/mysite /etc/nginx/sites-enabled/mysite
sudo rm -f /etc/nginx/sites-enabled/default

sudo nginx -t
sudo systemctl reload nginx
echo "Deployed and reloaded Nginx."
