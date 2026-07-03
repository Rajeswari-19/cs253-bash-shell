#!/bin/bash

# this script shows number of failed attempts per port

if [ $# -lt 1 ]; then
    echo "Provide input file"
    exit 1
fi

file=$1

echo "Target Port Analysis"
echo "--------------------"

# count failed attempts for each port
awk -F',' '
/Failed password/ {
    # loop goes through each column in the line
    # we check which column contains port info
    for(i=1;i<=NF;i++){
        if($i ~ /port/){
            split($i,a,"=");
            p=a[2]
            gsub(/ /,"",p)
            count[p]++
        }
    }
}
END{
    for(i in count){
        print i, count[i]
    }
}' "$file" | sort -n | while read p c
do
    echo "Port $p : $c attempts"
done