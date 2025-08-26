#!/bin/bash

read -p "Enter number 1: " var1
read -p "Enter number 2: " var2
read -p "Enter number 3: " var3

if [[ $var1 -gt $var2 ]] && [[ $var1 -gt $var3 ]]
then
	echo  "$var1 is the largest among 3 numbers."
elif [[ $var2 -gt $var1 ]] && [[ $var2 -gt $var3 ]]
then
	echo "$var2 is the largest among 3 numbers."
elif [[ $var3 -gt $var1 ]] && [[ $var3 -gt $var2 ]]
then
	echo "$var3 is the largest among the 3 numbers."
else
	echo "None or two of them are largest"
fi
