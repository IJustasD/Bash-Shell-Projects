Creating various scripts using Bash from a Roadmap website at https://roadmap.sh/shell-bash/projects

hello.sh - greets the user and outputs the day

log-archive-tool.sh - Archives log files and stores it in a new directory. It's good to remove old logs and keep the system clean while maintaining logs in a compressed format for future uses.


serverstats.sh - script that outputs the Uptime, CPU usage, Memory usage (free and used), Disk usage and shows the top 5 memory consuming processes aswell as cpu consuming processes and the users operating system.

nginx-log-analyzer- given a nginx access log it sorts out the top 5 and prints out the top 5 ip adresses with most requests, most requested paths, response status codes as well as user agents

setup.sh - Shell script that installs Netdata
test_dashboard.sh - Script that puts a stress test to the system and to test the monitoring system on a browser "http://localhost:19999"
cleanup.sh - Shell script that deletes Netdata from the system. 

dummy.sh - script that runs forever and writes messages to a log file every 10 seconds. 
dummy.service - service file that starts the app automatically and lets it run in the background.

basic-dockefile - A Dockerfile that builds a Docker image
