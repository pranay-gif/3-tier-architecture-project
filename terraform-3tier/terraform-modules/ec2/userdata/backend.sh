#!/bin/bash
set -e


DB_HOST="${DB_HOST}"
DB_USER="${DB_USER}"
DB_PASSWORD="${DB_PASSWORD}"
DB_NAME="${DB_NAME}"
DB_PORT=3306

# ---------- SYSTEM UPDATE ----------
apt update -y
apt install -y git curl mysql-client

# ---------- INSTALL NODE ----------
curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
apt install -y nodejs

# ---------- CLONE BACKEND ----------
cd /home/ubuntu
git clone https://github.com/pranay-gif/3-tier-architecture-project.git
cd 3-tier-architecture-project/backend

# ---------- INSTALL DEPENDENCIES ----------
npm install
npm install -g pm2

# ---------- WAIT FOR RDS ----------
echo "⏳ Waiting for RDS to be reachable..."
until mysql -h "$DB_HOST" -u "$DB_USER" -p"$DB_PASSWORD" -P "$DB_PORT" -e "SELECT 1;" >/dev/null 2>&1; do
  sleep 10
done
echo "✅ RDS is reachable"

# ---------- CREATE DATABASE ----------
mysql -h "$DB_HOST" -u "$DB_USER" -p"$DB_PASSWORD" <<EOF
CREATE DATABASE IF NOT EXISTS $DB_NAME;
USE $DB_NAME;

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
EOF

echo "✅ Database and table ensured"

# ---------- START BACKEND ----------
pm2 start server.js --name backend
pm2 save
pm2 startup systemd -u ubuntu --hp /home/ubuntu
