#!/bin/bash
read -p "Enter the value of n: " n
echo "Odd numbers up to $n are:"

for ((i=1; i<=n; i+=2)); do
    echo $i
done
