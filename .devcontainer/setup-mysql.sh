
#!/usr/bin/env bash
set -e

sudo apt-get update
sudo apt-get install -y mysql-server

sudo service mysql start

sudo mysql <<'SQL'
CREATE DATABASE IF NOT EXISTS spendsmart;
CREATE USER IF NOT EXISTS 'spendsmart_user'@'localhost' IDENTIFIED BY '';
GRANT ALL PRIVILEGES ON spendsmart.* TO 'spendsmart_user'@'localhost';
FLUSH PRIVILEGES;
SQL
