#!/bin/bash

if [ $# -ne 2 ]
then
	echo "Usage: $0 <filename> <searchword>"
        exit 1
fi

filesdir=$1
searchstr=$2

if [ ! -d "$filesdir" ]
then
	echo "Directory or the file does not exist" 
	exit 1
fi 

numOffiles=$(find "$filesdir" -type f | wc -l)
numOfMatches=$(grep -ri "$searchstr" "$filesdir" 2>/dev/null | wc -l)


echo "The number of files are ${numOffiles} and the number of matching lines are ${numOfMatches}"
