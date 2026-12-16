#!/bin/bash
set -e
sudo -v


sudo systemctl stop netdata || true

sudo apt purge -y $(dpkg -l | awk '$2 ~ /^netdata/ {print $2}')
sudo apt autoremove -y

sudo rm -rf /etc/netdata /var/lib/netdata /var/cache/netdata /var/log/netdata

if dpkg -l | grep -q netdata; then
    echo "Netdata still present"
else
    echo "Netdata removed"
fi