#!/bin/bash

# this script detects IPs with too many failed attempts

if [ $# -lt 3 ]; then
    echo "Usage: <logfile> <whitelist> <output>"
    exit 1
fi

logfile=$1
whitelist=$2
output=$3

> $output   # clear previous output

# using awk to count failed attempts per IP
awk -F',' '
/Failed password/ {
    for(i=1;i<=NF;i++){
        if($i ~ /ip/){
            split($i,a,"=");
            ip=a[2]
            gsub(/ /,"",ip)
            count[ip]++
        }
    }
}
END{
    for(i in count){
        if(count[i] > 10){
            print i, count[i]
        }
    }
}' "$logfile" | while read ip c
do
    found=0

    # reading each suspicious IP from awk output
    # this loop runs once for each IP having more than 10 failed attempts

    # checking each IP in whitelist file line by line
    # if IP matches, we mark it as found
    while read wip
    do
        if [ "$ip" = "$wip" ]; then
            found=1
	    break #stop once found
        fi
    done < "$whitelist"

    # if IP is not found in whitelist, we block it
    if [ $found -eq 0 ]; then
        echo "iptables -A INPUT -s $ip -j DROP # Blocked after $c failed attempts" >> "$output"
    fi
done

echo "Firewall rules saved"