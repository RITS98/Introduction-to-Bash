#!/bin/bash
echo "Bash version ${BASH_VERSION}..."
for i in {0..10..2}
do
  echo "Welcome $i times"
done

for i in {1..5}
do
   echo "Welcome $i times"
done

for i in 1 2 3 4 5
do
   echo "Welcome $i times"
done

for (( c=1; c<=5; c++ ))
do 
   echo "Welcome $c times"
done

for file in /etc/*
do
        # check if file exists in bash using the if #  
    if [ "${file}" == "/etc/resolv.conf" ]
    then
        countNameservers=$(grep -c nameserver /etc/resolv.conf)
        echo "Total dns ${countNameservers} nameservers defined in ${file}"
        break
    fi
done

FILES="$@"
for f in $FILES
do
        # if .bak backup file exists, read next file
    if [ -f ${f}.bak ]
    then
        echo "Skiping $f file..."
        continue  # read next file and skip the cp command
    fi
        # we are here means no backup file exists, just use cp command to copy file
    /bin/cp $f $f.bak
done

s="ABS XYZ Ritayan"
for p in $s
do
	echo "String values = $p"
done

while true
do
	clear
	echo "Choose an item: a,b or c"
	echo "a: Backup"
	echo "b: Display Calendar"
	echo "c: Exit"
	read -sn1 var
	echo $var
	read -n1 -p "Press any key to continue" x
	if [[ $x = "x" ]]
	then
		exit 0
	fi
done
