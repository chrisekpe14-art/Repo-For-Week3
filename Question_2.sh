#!/bin/bash

logfile="classwork.log"
read -p "Enter an IP address to search: " ip
if grep -q "$ip" "$logfile"
then
   echo "IP found in logs"
else
   echo "IP not found in logs"
fi

