#!/bin/bash
set -e

# BACKEND_IP="${BACKEND_PRIVATE_IP}"

apt update -y
apt install -y nginx git curl

curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
apt install -y nodejs

cd /home/ubuntu
git clone https://github.com/pranay-gif/3-tier-architecture-project.git
cd 3-tier-architecture-project/frontend/3tier-practice-project

npm install
npm run build

rm -rf /var/www/html/*
cp -r dist/* /var/www/html/

chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html

cat <<EOF > /etc/nginx/sites-available/default
server {
    listen 80;
    server_name _;

    root /var/www/html;
    index index.html;

    location / {
        try_files \$uri /index.html;
    }

    location /api/ {
        proxy_pass http://localhost:5000/;
        proxy_http_version 1.1;

        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }
}
EOF

nginx -t
systemctl restart nginx
systemctl enable nginx
