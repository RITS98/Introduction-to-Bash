#!/bin/bash

read -p "Give me you name: " name
echo "Hello $name"
read -s -p "Give a password: " password
echo
echo "Password Stored"
read -sn1 -p "Press any key to exit: "
echo
exit 0

