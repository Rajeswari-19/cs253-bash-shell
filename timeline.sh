#!/bin/bash

# this script shows failed attempts per hour

if [ $# -lt 1 ]; then
    echo "Provide input file"
    exit 1
fi

file=$1

awk -F',' '
/Failed password/ {
    # extracting hour from timestamp (first column)
    split($1, t, " ")
    split(t[2], x, ":")
    hr = x[1]

    # counting failed attempts for each hour
    arr[hr]++
}
END{
    # loop runs from 00 to 23 to print hours in order
    for(i=0;i<24;i++){
        h = sprintf("%02d", i)
        if(arr[h] > 0){
            print "Hour", h ":", arr[h], "failed attempts"
        }
    }
}' "$file"