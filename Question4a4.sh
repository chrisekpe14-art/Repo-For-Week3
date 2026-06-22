#!/bin/bash
logfile="classwork.log"
while true
do
clear

grep "Failed password" "$logfile" #show failed attempts
sleep 5 
done

