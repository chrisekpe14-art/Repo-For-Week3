#!/bin/bash

# Log file
logfile=~/labs/week3/classwork_fuctions.log

# Question 1: Display Failed Login Attempts
show_failed_logins() {
    echo "=== FAILED LOGIN ATTEMPTS ==="
    grep "Failed password" "$logfile"
    echo
}

# Question 2: Count Failed Login Attempts
count_failed_logins() {
    failed_count=$(grep -c "Failed password" "$logfile")
    echo "Total Failed Login Attempts: $failed_count"
    echo
}

# Question 3: Display Successful Login Information
show_successful_logins() {
    echo "=== SUCCESSFUL LOGIN EVENTS ==="

    grep "Accepted password" "$logfile" | while read line
    do
        username=$(echo "$line" | awk '{print $9}')
        ip_address=$(echo "$line" | awk '{print $11}')

        echo "$username from $ip_address"
    done

    echo
}

# Call the functions
show_failed_logins
count_failed_logins
show_successful_logins
