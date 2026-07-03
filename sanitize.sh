#!/bin/bash

# this script cleans the auth log file

if [ $# -lt 1 ]; then
    echo "Please provide input file"
    exit 1
fi

infile=$1
outfile="clean_log.csv"

# using sed to:
# 1. remove corrupt lines
# 2. replace root/admin with SYS_ADMIN
# 3. convert | to ,

sed '/\[CORRUPT-DATA\]/d' "$infile" | \
sed 's/user=root/user=SYS_ADMIN/g' | \
sed 's/user=admin/user=SYS_ADMIN/g' | \
sed 's/|/,/g' > "$outfile"

echo "Clean log file created"