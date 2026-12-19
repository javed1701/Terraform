#!/bin/bash
set -e

yum update -y
amazon-linux-extras enable nginx1
yum clean metadata
yum install nginx -y
systemctl enable --now nginx
echo "hello from nginx!! provisioner" > /usr/share/nginx/html/index.html