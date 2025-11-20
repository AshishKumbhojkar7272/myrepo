#!/bin/bash
# Simple deploy script (can be used by Jenkins freestyle job)
set -e
echo "Starting deploy..."
if ! command -v apache2ctl >/dev/null 2>&1; then
  echo "Apache not found - installing..."
  sudo apt-get update
  sudo apt-get install -y apache2
  sudo systemctl enable apache2
  sudo systemctl start apache2
fi

sudo rm -rf /var/www/html/*
sudo cp -r ./* /var/www/html/
sudo chown -R www-data:www-data /var/www/html
echo "Deployment finished."
