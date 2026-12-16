#!/bin/bash



if ! command -v stress-ng > /dev/null; then
    sudo apt install -y stress-ng
fi

echo "Please open the link on your browser http://localhost:19999"

stress-ng --cpu 0 --timeout 120s --temp-path /tmp &
sleep 90

 if curl -s http://localhost:19999/api/v1/alarms | grep -q high_cpu; then
    echo "Alert was successful"
else
    echo "Alert wasn't successful"
fi

wait
