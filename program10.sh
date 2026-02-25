#!/bin/bash
echo "Choose a series to sum up to N terms:"
echo "1. Sum of natural numbers (1 + 2 + ... + N)"
echo "2. Sum of squares (1^2 + 2^2 + ... + N^2)"
read -p "Enter your choice (1 or 2): " choice
read -p "Enter the value of N: " n

sum=0
case $choice in
    1)
        for ((i=1; i<=n; i++)); do
            sum=$((sum + i))
        done
        echo "Sum of natural numbers up to $n is: $sum"
        ;;
    2)
        for ((i=1; i<=n; i++)); do
            sum=$((sum + (i*i)))
        done
        echo "Sum of squares up to $n is: $sum"
        ;;
    *)
        echo "Invalid choice."
        ;;
esac
