
#!/usr/bin/env bash
set -e

sudo mkdir -p /run/mysqld
sudo chown mysql:mysql /run/mysqld

if ! sudo mysqladmin ping >/dev/null 2>&1; then
    sudo mysqld_safe --datadir=/var/lib/mysql &
fi

for i in {1..30}; do
    if sudo mysqladmin ping >/dev/null 2>&1; then
        echo "MySQL is running."
        exit 0
    fi
    sleep 2
done

echo "MySQL failed to start."
exit 1
