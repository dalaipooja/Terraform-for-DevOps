#!/bin/bash

sudo apt-get update && apt-get install -y nginx
sudo systemctl start nginx
sudo systemctl enable nginx

echo "<h1> Install Nginx in EC2 Instance</h1>"| sudo tee /var/www/html/index.html