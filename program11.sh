#!/bin/bash
read -p "Enter a number: " num
original=$num
reverse=0

while [ $num -gt 0 ]; do
    remainder=$((num % 10))
    reverse=$((reverse * 10 + remainder))
    num=$((num / 10))
done

if [ $original -eq $reverse ]; then
    echo "$original is a Palindrome."
else
    echo "$original is not a Palindrome."
fi
