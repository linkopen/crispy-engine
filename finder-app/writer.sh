#!/bin/bash
#echo "calling writer.sh"
if [ $# -ne 2 ]
then 
	echo "Usage $0 <filename> <writeword>"
	exit 1
fi

writefile=$1
writestr=$2

mkdir -p "$(dirname "$writefile")"
if [ $? -ne 0 ]
then
	echo "Error: Can't create new file"
	exit 1
fi 

echo "$writestr" > "$writefile" || {
	echo "Error: Can't write to file"
	exit 1
}

#echo "Write $2 to $1"





