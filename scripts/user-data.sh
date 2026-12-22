#!/bin/bash
apt update -y
apt install nginx -y
echo "<h1>Server $(hostname)</h1>" > /var/www/html/index.html
