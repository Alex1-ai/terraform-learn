#!/bin/bash
sudo yum update -y && sudo yum install -y docker
sudo systemctl start docker
sudo usermod -aG docker ec2-user
sudo docker run -d -p 8080:80 nginx
echo "Hello World from ${var.env_prefix} environment" | sudo tee /usr/share/nginx/html/index.html
