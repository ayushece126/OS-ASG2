#!/bin/bash
read -p "Enter three numbers separated by spaces: " num1 num2 num3

# Find Largest
largest=$num1
if [ $num2 -gt $largest ]; then largest=$num2; fi
if [ $num3 -gt $largest ]; then largest=$num3; fi

# Find Smallest
smallest=$num1
if [ $num2 -lt $smallest ]; then smallest=$num2; fi
if [ $num3 -lt $smallest ]; then smallest=$num3; fi

echo "Largest: $largest"
echo "Smallest: $smallest"

