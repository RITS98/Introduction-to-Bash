#!/bin/bash

function show_system() {
	echo "The uptime is:"
	uptime
	echo
	echo "CPU Detail"
	lscpu
	echo
	echo "User list"
	who

	return 100
}

ans="$(show_system)"
echo "$ans"

greeting () {
  echo "Hello $1"
}

greeting "Joe"


my_function () {
  local func_result="some result"
  echo "$func_result"
}

func_result="$(my_function)"
echo $func_result

my_function () {
  echo "some result"
  return 55
}

my_function
echo $?
