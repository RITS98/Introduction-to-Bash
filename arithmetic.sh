#!/bin/bash

echo $(( 10 + 5 ))

read -p "Enter two numbers: " x y
ans=$(( x + y ))
echo "$x + $y = $ans"
echo "$y - $x = $(( y - x ))"
echo "$x * $y = $(( x * y ))"
echo "$y / $x = $(( y / x ))"
echo "$y % $x = $(( y % x ))"
echo "Exponent = $(( y ** x ))"


