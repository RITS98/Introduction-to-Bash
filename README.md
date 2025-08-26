# Bash Scripting

## Setting up NANO editor
- Run the below command to open the nano editor configuration file
```bash

nano $HOME/.nanorc
```

- Add the below line to the file
```bash

set autoindent
set tabsize 4
include "/usr/share/nano/syntax/bash.nanorc"
```
The last line is to include the bash syntax file which is used to highlight the bash code.

## First Program
```bash

#!/bin/bash
echo "Hello World"
exit 0
```
- To run the program
```bash

chmod +x test.sh
./test.sh
```
- `chmod` is used to give permissions to the file. The +x is used to give
execute permissions to the file.

```
total 8
-rw-r--r-- 1 root root 487 Aug 25 21:59 README.md
-rwxr-xr-x 1 root root  43 Aug 25 21:55 test.sh
```

- `#!/bin/bash`: Normally, this is always the first line of the script and is
known as the shebang. The shebang starts with a comment but the system
still uses this line. A comment in a shell script has the # symbol. The shebang
instructs the system to the interpreter to execute the script. We use bash for
shell scripts and we may use PHP or Perl for other scripts, as required. If we
do not add this line, then the commands will be run within the current shell;
it may cause issues if we run another shell.


- `echo "Hello World"`: The echo command will be picked up in a built-in
shell and can be used to write a standard output, STDOUT, this defaults to
the screen. The information to print is enclosed in double-quotes, there will
be more on quotes later.


- `exit 0`: The exit command is a built in shell and is used to leave or exit the
script. The exit code is supplied as an integer argument. A value of anything
other than 0 will indicate some type of error in the script's execution.

## Script Comments

```bash

#!/bin/bash
# Welcome script to display a message to users on login
# Author: @ritayanpatra
# Date: 2025/08/25
```

## To get help
```bash

man bash
info bash
help for
help {
help break
help continue
```

## Running a program with arguments

```bash

#!/bin/bash

echo "Hello World, Welcome to Bash Progromming 101 $1"
exit 0
```

- To run the program
```bash

./test_with_arg.sh Ritayan
```

- To know the return value or exit code of the program
```bash

echo $?
```

- **Various Arguments Format for Bash Script**

| Argument | Description                                                                                         |
|----------|-------------------------------------------------------------------------------------------------------------|
| $0       | The name of the script itself and is often used in usage statements.                              |
| $1       | Positional argument, the first argument passed to the script.                                    |
| ${10}    | Where two or more digits are needed to represent the argument position. Brace brackets are used to delimit the variable name from any other content. Single value digits are expected. |
| $#       | Argument count is especially useful when we need to set the amount of arguments needed for correct script execution. |
| $*       | Refers to all arguments.                                                                         |

- Display all the arguments
```bash

#!/bin/bash

echo "Hello $*"
echo "File Name: $0"

exit 0

```

```
root@6f23e3a03a95:/workspace/bash_program# ./test_with_multiple_arg.sh Ritayan Patra              
Hello Ritayan Patra
File Name: ./test_with_multiple_arg.sh
```

- As we have seen, using the double quotes echo `"Hello $1"` will result in **Hello fred
  or whatever the supplied value is**. Whereas, if we use single quotes echo `'Hello
  $1'` the printed output on the screen will be **Hello $1**, where we see the variable
  name and not its value.

## Coping a file
```bash

cp test.sh test_copy.sh
```

## Making a directory
```bash

mkdir test_dir
````

## Moving a file
```bash

mv test_with_multiple_arg.sh test_dir/test_with_mul_arg.sh
```

## Deleting a file
```bash

rm test_copy.sh
```

## Get current working directory
```bash

pwd
```

## To display the contents of a file
```bash

cat test.sh
```

## To display history of commands
```bash

history
```
- To display the last 20 commands and first 20 commands
```bash

history | tail -n 20 
history | head -n 20
```

## Debugging the script

- To run the script in verbose mode
```bash

bash -v test_with_multiple_arg.sh Ritayan Patra
```
- The `-v` option is used to enable verbose mode.
- The verbose mode will print the commands being executed.
- The verbose mode is useful for debugging.
- The verbose mode is also useful for learning how a script works.

```
root@6f23e3a03a95:/workspace/bash_program# bash -v test_with_multiple_arg.sh Ritayan Patra
#!/bin/bash

echo "Hello $*"
Hello Ritayan Patra
echo "File Name: $0"
File Name: test_with_multiple_arg.sh

exit 0
```

- More commonly used is the -x option, which displays the commands as they get
  executed. It's useful to know the decision branch that has been chosen by the script.
- The -x option is used to enable the xtrace mode.
- The xtrace mode is useful for debugging.
- The xtrace mode is also useful for learning how a script works.

```bash

bash -x test_with_multiple_arg.sh Ritayan Patra Hello
```
```
root@6f23e3a03a95:/workspace/bash_program# bash -x test_with_multiple_arg.sh Ritayan Patra Hello 
+ echo 'Hello Ritayan Patra Hello'
Hello Ritayan Patra Hello
+ echo 'File Name: test_with_multiple_arg.sh'
File Name: test_with_multiple_arg.sh
+ exit 0
```


## Interactive Shell

- `read` command is used to read input from the user.
- `-n` option is used to specify the number of characters to read.
- `-p` option is used to specify the prompt to display.
- `-s` option is used to hide the input from the screen.
- `-t` option is used to specify the timeout in seconds.
- `-r` option is used to disable backspace.
- `-e` option is used to enable the extended regex.
- `-i` option is used to specify the initial value.
- `-d` option is used to specify the delimiter.
- `-a` option is used to specify the array name.
- `-A` option is used to specify the associative array name.
- `-C` option is used to specify the character to use for the completion.
- `-c` option is used to specify the completion function.
- `-F` option is used to specify the file name.

```bash

#!/bin/bash

read -p "Give me you name: " name
echo "Hello $name"
read -s -p "Give a password: " password
echo
echo "Password Stored"
read -sn1 -p "Press any key to exit: "
echo
exit 0
```


## Conditionals

### If-Else

- Using nested if-else statements
```bash

#!/bin/bash
echo -n "Enter number 1: "
read VAR1
echo -n "Enter number 2: "
read VAR2
echo -n "Enter number 3: "
read VAR3

if [[ $VAR1 -ge $VAR2 ]]
then
        if [[ $VAR1 -ge $VAR3 ]]
        then
                echo "$VAR1 is the largest number"
        else
                echo "$VAR3 is the largest number"
        fi
else
        if [[ $VAR2 -ge $VAR3 ]]
        then
                echo "$VAR2 is the largest number"
        else
                echo "$VAR3 is the largest number"
        fi
fi 
```

- Using conditional operators
```bash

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
```

Below are some of the most commonly used operators:

- `-n VAR` - True if the length of VAR is greater than zero.
- `-z VAR` - True if the VAR is empty.
- `STRING1 = STRING2` - True if STRING1 and STRING2 are equal.
- `STRING1 != STRING2` - True if STRING1 and STRING2 are not equal.
- `INTEGER1 -eq INTEGER2` - True if INTEGER1 and INTEGER2 are equal.
- `INTEGER1 -gt INTEGER2` - True if INTEGER1 is greater than INTEGER2.
- `INTEGER1 -lt INTEGER2` - True if INTEGER1 is less than INTEGER2.
- `INTEGER1 -ge INTEGER2` - True if INTEGER1 is equal or greater than INTEGER2.
- `INTEGER1 -le INTEGER2` - True if INTEGER1 is equal or less than INTEGER2.
- `-h FILE` - True if the FILE exists and is a symbolic link.
- `-r FILE` - True if the FILE exists and is readable.
- `-w FILE` - True if the FILE exists and is writable.
- `-x FILE` - True if the FILE exists and is executable.
- `-d FILE` - True if the FILE exists and is a directory.
- `-e FILE` - True if the FILE exists and is a file, regardless of type (node, directory, socket, etc.).
- `-f FILE` - True if the FILE exists and is a regular file (not a directory or device).


## Case Statements

```bash

#!/bin/bash

read -p "Enter the country name: " country

echo -n "The official language of $country is "

case $country in 
        India)
                echo "Hindi"
                ;;
        Lithuania)
                echo "Lithuanian"
                ;;
        Romania | Moldova)
                echo "Romanian"
                ;;
        Italy | "San Marino" | Switzerland | "Vatican City")
                echo "Italian"
                ;;
        France)
                echo "French"
                ;;
        Spain | Argentina | Uruguay | Paraguay | Colombia | Peru | Chile | Venezuala)
                echo "Spanish"
                ;;
        Portugal | Brazil)
                echo "Portuguese"
                ;;
        "United States" | "United Kingdom" | Australia | "New Zealand")
                echo "English"
                ;;
        China | Mongolia)
                echo "Mandarin"
                ;;
        Russia)
                echo "Russian"
                ;;
        *)
                echo "unknown"
                ;;
esac
```

## Variables

```bash

name=fred
echo "The name is $name
```

## Write to a file

```bash

echo "This is an example" > file.txt
```

## Arithmetic Operations

```bash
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

x=5
echo $(( x++ ))
echo $(( x++ ))
echo $(( x-- ))

```


- **Order of Precedence**
  - id++ id-- variable post-increment and post-decrement
  - ++id --id variable pre-increment and pre-decrement
  - \- +    unary minus and plus
  - ! ~    logical and bitwise negation
  - **     exponentiation
  - \* / %  multiplication, division, remainder
  - \+ -    addition, subtraction
  - << >>  left and right bitwise shifts
  - <= >= < >
  
  - comparison
    - == !=  equality and inequality
    - &      bitwise AND
    - ^      bitwise exclusive OR
    - |      bitwise OR
    - &&     logical AND
    - ||     logical OR
    - expr?expr:expr
  - conditional operator
    - *= /= %= += -= <<= >>= &= ^= |=
    - assignment
    - expr1 , expr2


## Loops and Control Structures

```bash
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
```


```bash

for filename in "red dragon.dat" "purple unicorn.dat"
do
    head -n 100 "$filename" | tail -n 20
done
```

```bash

for datafile in NENE*[AB].txt
do
   echo $datafile
done
```

```

head: cannot open ‘red’ for reading: No such file or directory
head: cannot open ‘dragon.dat’ for reading: No such file or directory
head: cannot open ‘purple’ for reading: No such file or directory
CGGTACCGAA
AAGGGTCGCG
CAAGTGTTCC
```

```
NENE01729A.txt
NENE01729B.txt
NENE01736A.txt
...
NENE02043A.txt
NENE02043B.txt
```

- Nested Loops
```bash

for species in cubane ethane methane
do
   for temperature in 25 30 37 40
   do
       mkdir $species-$temperature
   done
done
```

-  **While Loop**
```bash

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
                echo
                echo "Exiting..."
                exit 0
        fi
done
```

## Functions

- Functions are a way to group a set of statements together to perform a specific task.
- Functions are useful when you need to perform the same set of statements multiple times.
- Functions are also useful when you need to pass parameters to a function.
- Functions are also useful when you need to return a value from a function.
- Functions are also useful when you need to use a function inside a function.


```bash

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
```

## Grep Command

- Syntax
```
grep "string" file name
```


root@6f23e3a03a95:/workspace/bash_program# grep "Linux" welcome.txt

Welcome to **Linux** !<br>
**Linux** is a free and opensource Operating system that is mostly used by
and database servers. **Linux** has also made a name for itself in PCs.
Beginners looking to experiment with **Linux** can get started with friendlier linux
root@6f23e3a03a95:/workspace/bash_program# 



root@6f23e3a03a95:/workspace/bash_program# grep --color "free and opensource" welcome.txt

Linux is a <strong>free and opensource</strong> Operating system that is mostly used by
root@6f23e3a03a95:/workspace/bash_program# 


[Grep Command Examples](https://www.digitalocean.com/community/tutorials/grep-command-in-linux-unix)

## Bash string manipulation cheatsheet

<table>
	<tr>
		<th align="left" colspan="2">Assignment</th>
	</tr>
	<tr>
		<td>Assign <code>value</code> to <code>variable</code> if <code>variable</code> is not already set, <code>value</code> is returned.<br /><br />Combine with a <code>:</code> no-op to discard/ignore return <code>value</code>.</td>
		<td><code>${variable="value"}</code><br /><code>: ${variable="value"}</code></td>
	</tr>
	<tr>
		<th align="left" colspan="2">Removal</th>
	</tr>
	<tr>
		<td>Delete shortest match of <code>needle</code> from front of <code>haystack</code>.</td>
		<td><code>${haystack#needle}</code></td>
	</tr>
	<tr>
		<td>Delete longest match of <code>needle</code> from front of <code>haystack</code>.</td>
		<td><code>${haystack##needle}</code></td>
	</tr>
	<tr>
		<td>Delete shortest match of <code>needle</code> from back of <code>haystack</code>.</td>
		<td><code>${haystack%needle}</code></td>
	</tr>
	<tr>
		<td>Delete longest match of <code>needle</code> from back of <code>haystack</code>.</td>
		<td><code>${haystack%%needle}</code></td>
	</tr>
	<tr>
		<th align="left" colspan="2">Replacement</th>
	</tr>
	<tr>
		<td>Replace first match of <code>needle</code> with <code>replacement</code> from <code>haystack</code>.</td>
		<td><code>${haystack/needle/replacement}</code></td>
	</tr>
	<tr>
		<td>Replace all matches of <code>needle</code> with <code>replacement</code> from <code>haystack</code>.</td>
		<td><code>${haystack//needle/replacement}</code></td>
	</tr>
	<tr>
		<td>If <code>needle</code> matches <strong>start</strong> of <code>haystack</code> replace with <code>replacement</code>.</td>
		<td><code>${haystack/#needle/replacement}</code></td>
	</tr>
	<tr>
		<td>If <code>needle</code> matches <strong>end</strong> of <code>haystack</code> replace with <code>replacement</code>.</td>
		<td><code>${haystack/%needle/replacement}</code></td>
	</tr>
	<tr>
		<th align="left" colspan="2">Substitution</th>
	</tr>
	<tr>
		<td>If <code>variable</code> not set, return <code>value</code>, else <code>variable</code>.</td>
		<td><code>${variable-value}</code></td>
	</tr>
	<tr>
		<td>If <code>variable</code> not set <em>or</em> empty, return <code>value</code>, else <code>variable</code>.</td>
		<td><code>${variable:-value}</code></td>
	</tr>
	<tr>
		<td>If <code>variable</code> set, return <code>value</code>, else null string.</td>
		<td><code>${variable+value}</code></td>
	</tr>
	<tr>
		<td>If <code>variable</code> set <em>and</em> not empty, return <code>value</code>, else null string.</td>
		<td><code>${variable:+value}</code></td>
	</tr>
	<tr>
		<th align="left" colspan="2">Extraction</th>
	</tr>
	<tr>
		<td>Extract <code>length</code> characters from <code>variable</code> starting at <code>position</code>.</td>
		<td><code>${variable:position:length}</code></td>
	</tr>
	<tr>
		<td>Return string length of <code>variable</code>.</td>
		<td><code>${#variable}</code></td>
	</tr>
	<tr>
		<th align="left" colspan="2">Escaping</th>
	</tr>
	<tr>
		<td>Single quotes inside a single quoted string.</td>
		<td><code>echo 'Don'\''t break my escape!'</code></td>
	</tr>
	<tr>
		<th align="left" colspan="2">Indirection</th>
	</tr>
	<tr>
		<td>Return value of variable name held in <code>indirect</code>, else <code>value</code>.</td>
		<td><code>indirect="apple"</code><br /><code>apple="fruit"</code><br /><code>${!indirect-value}</code></td>
	</tr>
    <tr>
		<td>String length.</td>
		<td><code>name="Codecademy"</code><br/><code>echo ${#name}</code></td>
	</tr>
</table>

[String Manipulation](https://www.codecademy.com/resources/docs/command-line/bash/string-manipulation)

## Word Count

- wc <file>: Displays the number of lines, words, and bytes for a given file.
- wc -l <file>: Counts and displays only the number of lines in a file.
- wc -w <file>: Counts and displays only the number of words in a file.
- wc -c <file>: Counts and displays only the number of bytes in a file.
- wc -m <file>: Counts and displays only the number of characters in a file.
- wc -L <file>: Displays the length of the longest line in a file (a GNU extension). 

## Pipe

- The pipe character (|) is used to send the output of one command to the input of another.
- The output of the first command is passed as the input to the second command.
- The output of the second command is passed as the input to the third command, and so on.

```bash

ls -l | grep "txt"
```

```
root@6f23e3a03a95:/workspace/bash_program# ls -l | grep "txt"
-rw-r--r-- 1 root root   381 Aug 26 01:13 welcome.txt
```


