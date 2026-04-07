#!/bin/bash

source functions.sh

if [[ `whoami` != 'root' ]]
then
	echo "superuser privileges required"
	echo "exiting..."
	exit 1
fi

echo "Finding target host..."
nmap -Pn -n `python3 ip_range_for_nmap.py` >> hosts.nmap
echo "Generating web footprint log file..."
echo "Target found!" | tee -a web_footprint.log
echo "IP Address: `target`" | tee -a web_footprint.log
echo '---------------------------------------' >> web_footprint.log
curl -s http://`target`:80/ >> web_footprint.log
