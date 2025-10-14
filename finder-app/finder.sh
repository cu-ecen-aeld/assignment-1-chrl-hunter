#!/bin/bash

filesdir="$1"
searchst="&2"

if [ $# -ne 2 ]; then
    echo "ERROR: Two arguments are required"
    exit 1
fi

if [ ! -d "$filesdir" ]; then
    echo "ERROR: '$filesdir' is not a directory"
    exit 1
fi

num_files=$(find "$filesdir" -type f | wc -l)

num_lines=$(grep -r "$searchstr" "$filesdir" 2>/dev/null | wc -l)

echo "The number of files are $num_files and the number of matching lines are $num_lines"

exit 0
