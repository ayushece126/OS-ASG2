#!/bin/bash
read -p "Enter the filename to search in: " filename
read -p "Enter the pattern/word to search for: " pattern

if [ -f "$filename" ]; then
    echo "Search results:"
    grep "$pattern" "$filename"
else
    echo "File does not exist."
fi
