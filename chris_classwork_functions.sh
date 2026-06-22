#!/bin/bash

# Correct log file (your real filename)
logfile="classwork_fuctions.log"

# Safety check (prevents errors if file is missing)
if [ ! -f "$logfile" ]; then
    echo "ERROR: Log file '$logfile' not found in current directory."
    echo "Make sure the file exists in ~/labs/week3/"
    exit 1
fi

# Question 1: Failed Login Attempts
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

# Question 3: Successful Logins
show_successful_logins() {
    echo "=== SUCCESSFUL LOGIN EVENTS ==="

    grep "Accepted password" "$logfile" | while read line
    do
        username=$(echo "$line" | awk '{print $9}')
        ip=$(echo "$line" | awk '{print $11}')
        echo "$username from $ip"
    done

    echo
}

# Question 4: Security Status Check
security_status() {
    failed_count=$(grep -c "Failed password" "$logfile")

    if [ "$failed_count" -gt 10 ]; then
        echo "WARNING: Possible Brute Force Attack Detected"
    else
        echo "System Status: Normal"
    fi
    echo
}

# Question 5: Sudo Activity
show_sudo_activity() {
    echo "=== SUDO ACTIVITY ==="

    sudo_logs=$(grep "sudo" "$logfile")

    if [ -z "$sudo_logs" ]; then
        echo "No sudo activity found"
    else
        echo "$sudo_logs"
    fi

    echo
}

# Run all functions
show_failed_logins
count_failed_logins
show_successful_logins
security_status
show_sudo_activity
