#!/bin/bash
logfile="classwork.log"
for user in root admin ubuntu
do 
   count=$(grep "$user" "$logfile" | wc -l)
   echo "User $user  appears $count times"
done

