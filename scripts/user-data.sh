#!/bin/bash
# Runs at first boot: installs Nginx and shows the server name
apt update -y
apt install nginx -y
echo "<h1>Server $(hostname)</h1>" > /var/www/html/index.html
