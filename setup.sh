#!/bin/bash
set -e
sudo -v

script_dir="$(dirname "$0")"

wget -O /tmp/netdata-kickstart.sh https://get.netdata.cloud/kickstart.sh 
 
sh /tmp/netdata-kickstart.sh --stable-channel --disable-telemetry --non-interactive


sudo cp "$script_dir/my-cpu.conf" /etc/netdata/health.d/

sudo systemctl restart netdata

sleep 5

systemctl is-active --quiet netdata && echo "Netdata is running" || echo "Failed to setup"
