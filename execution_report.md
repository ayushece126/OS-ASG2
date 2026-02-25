# Shell Scripts Execution Report

## Question 1
**Write a script to check if a number is positive, negative, or zero.**

### Code (`program1.sh`)
```bash
#!/bin/bash
read -p "Enter a number: " num
if [ $num -gt 0 ]; then
    echo "$num is a positive number."
elif [ $num -lt 0 ]; then
    echo "$num is a negative number."
else
    echo "The number is zero."
fi
```

### Test Output (with random inputs)
```text
5 is a positive number.
```

## Question 2
**Write a script to find the largest and smallest of three numbers.**

### Code (`program2.sh`)
```bash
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
```

### Test Output (with random inputs)
```text
Largest: 25
Smallest: 5
```

## Question 3
**Write a script to find the sum and average of N numbers.**

### Code (`program3.sh`)
```bash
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
```

### Test Output (with random inputs)
```text
Sum: 60
Average: 20.00
```

## Question 4
**Write a script to calculate the factorial of a number.**

### Code (`program4.sh`)
```bash
#!/bin/bash
read -p "Enter a number: " n
fact=1

for ((i=1; i<=n; i++)); do
    fact=$((fact * i))
done

echo "The factorial of $n is $fact"
```

### Test Output (with random inputs)
```text
The factorial of 5 is 120
```

## Question 5
**Write a script to print odd numbers up to n.**

### Code (`program5.sh`)
```bash
#!/bin/bash
read -p "Enter the value of n: " n
echo "Odd numbers up to $n are:"

for ((i=1; i<=n; i+=2)); do
    echo $i
done
```

### Test Output (with random inputs)
```text
Odd numbers up to 10 are:
1
3
5
7
9
```

## Question 6
**Write a script to calculate the sum of squares up to n.**

### Code (`program6.sh`)
```bash
#!/bin/bash
read -p "Enter the value of n: " n
sum=0

for ((i=1; i<=n; i++)); do
    square=$((i * i))
    sum=$((sum + square))
done

echo "Sum of the series is: $sum"
```

### Test Output (with random inputs)
```text
Sum of the series is: 30
```

## Question 7
**Write a script to create a basic calculator (+, -, *, /) using case statement.**

### Code (`program7.sh`)
```bash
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
```

### Test Output (with random inputs)
```text
Select operation: +, -, *, /
Result: 50
```

## Question 8
**Write a script to find the length of a given string.**

### Code (`program8.sh`)
```bash
#!/bin/bash
read -p "Enter a string: " str
echo "The length of the string is: ${#str}"
```

### Test Output (with random inputs)
```text
The length of the string is: 10
```

## Question 9
**Write a script to search for a pattern/word in a given file.**

### Code (`program9.sh`)
```bash
#!/bin/bash
read -p "Enter the filename to search in: " filename
read -p "Enter the pattern/word to search for: " pattern

if [ -f "$filename" ]; then
    echo "Search results:"
    grep "$pattern" "$filename"
else
    echo "File does not exist."
fi
```

### Test Output (with random inputs)
```text
Search results:
```bash
#!/bin/bash
Process 'bash' is not running.
```bash
#!/bin/bash
```bash
#!/bin/bash
```bash
#!/bin/bash
```bash
#!/bin/bash
```bash
#!/bin/bash
```bash
#!/bin/bash
```bash
#!/bin/bash
```bash
#!/bin/bash
```bash
#!/bin/bash
```

## Question 10
**Write a menu-driven script to calculate the sum of natural numbers or sum of squares up to N terms.**

### Code (`program10.sh`)
```bash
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
```

### Test Output (with random inputs)
```text
Choose a series to sum up to N terms:
1. Sum of natural numbers (1 + 2 + ... + N)
2. Sum of squares (1^2 + 2^2 + ... + N^2)
Sum of squares up to 5 is: 55
```

## Question 11
**Write a script to check if a number is a palindrome.**

### Code (`program11.sh`)
```bash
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
```

### Test Output (with random inputs)
```text
12321 is a Palindrome.
```

## Question 12
**Write a script to check if a specific user is currently logged in.**

### Code (`program12.sh`)
```bash
#!/bin/bash
read -p "Enter the username to check: " target_user

# 'who' lists logged-in users, grep looks for the exact match
if who | grep -wq "^$target_user"; then
    echo "User '$target_user' is currently logged in."
else
    echo "User '$target_user' is NOT logged in."
fi
```

### Test Output (with random inputs)
```text
User 'ayushmehta' is currently logged in.
```

