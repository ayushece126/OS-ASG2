#!/bin/bash
read -p "Enter the username to check: " target_user

# 'who' lists logged-in users, grep looks for the exact match
if who | grep -wq "^$target_user"; then
    echo "User '$target_user' is currently logged in."
else
    echo "User '$target_user' is NOT logged in."
fi

