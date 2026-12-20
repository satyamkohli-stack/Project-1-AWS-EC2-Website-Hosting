#!/bin/bash
set -e

sudo apt update -y
sudo apt install -y apache2
sudo systemctl start apache2
sudo systemctl enable apache2

sudo cp index.html /var/www/html/index.html
sudo systemctl restart apache2

echo "Website deployed successfully!"
