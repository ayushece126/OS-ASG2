#!/bin/bash
read -p "Enter the total count of numbers (N): " n
sum=0

for ((i=1; i<=n; i++)); do
    read -p "Enter number $i: " num
    sum=$((sum + num))
done

echo "Sum: $sum"
# Using bc for floating-point arithmetic on Mac
avg=$(echo "scale=2; $sum / $n" | bc)
echo "Average: $avg"

