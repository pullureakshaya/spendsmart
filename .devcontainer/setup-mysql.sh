
#!/usr/bin/env bash
set -e

sudo apt-get update
sudo apt-get install -y mysql-server

sudo mkdir -p /run/mysqld
sudo chown mysql:mysql /run/mysqld

if ! sudo mysqladmin ping >/dev/null 2>&1; then
    sudo mysqld_safe --datadir=/var/lib/mysql &
fi

for i in {1..30}; do
    if sudo mysqladmin ping >/dev/null 2>&1; then
        break
    fi
    sleep 2
done

sudo mysqladmin ping

sudo mysql -e "
CREATE DATABASE IF NOT EXISTS spendsmart;
CREATE USER IF NOT EXISTS 'spendsmart_user'@'localhost' IDENTIFIED BY '';
GRANT ALL PRIVILEGES ON spendsmart.* TO 'spendsmart_user'@'localhost';
FLUSH PRIVILEGES;
"
