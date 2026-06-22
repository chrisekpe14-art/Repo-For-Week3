#!/bin/bash
logfile="classwork.log"
while true
do
clear
sleep 2
echo "Failed login Attempts"
echo "===================="
grep "Failed password" "$logfile"
sleep 2
done

