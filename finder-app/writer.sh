#!/bin/bash

writefile="$1"
writestr="$2"

if [ -z "$writefile" ] || [ -z "$writestr" ]; then
	echo "ERROR: Arguments must be specified"
	exit 1
fi

path=$(dirname "$writefile")
if ! mkdir -p "$path" ; then
	echo "ERROR: path cannot be created"
	exit 1
fi

# This is another way to do it but it's redundant as mkdir already verifies if directory is valid
# path=$(dirname "$writefile")
# mkdir -p "$path"
# if [ ! -d "$path" ], then
#	echo "ERROR..."
#	exit 1
#fi

if ! echo "$writestr" > "$writefile"; then
	echo "ERROR: file cannot be created or overwritten"
	exit 1
fi

echo "It works!"
exit 0
