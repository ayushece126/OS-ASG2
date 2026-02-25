#!/bin/bash
read -p "Enter two numbers: " a b
echo "Select operation: +, -, *, /"
read -p "Operator: " op

case $op in
    "+") echo "Result: $((a + b))" ;;
    "-") echo "Result: $((a - b))" ;;
    "*") echo "Result: $((a * b))" ;;
    "/") 
        if [ $b -ne 0 ]; then
            echo "Result: $((a / b))"
        else
            echo "Error: Division by zero!"
        fi
        ;;
    *) echo "Invalid operator selected." ;;
esac

