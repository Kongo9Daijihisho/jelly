#!/bin/bash

# This script takes a file and a compression type as input.
# The compression type must be GZIP, XZ, BZIP2, ZIP, or TAR.
# It computes an MD5 hash of the file, then compresses the file using the requested
# compression type.

FILE=$1
ARCHIVE=$FILE.tar
ZIP=$FILE.zip
HASH=$FILE.md5
COMPRESSION=$2

if [[ ! -f $FILE ]]; then
    echo "ERROR: file does not exist: $FILE"
    exit 1
fi

# TODO: #1 COMPUTE THE MD5SUM HASH OF $FILE and store the output in $HASH
md5sum "$FILE" > "$HASH"


# The default modes create suffixed files and remove the original.
# -c would send compressed data to stdout; > could redirect it to a new file.
if [[ "$COMPRESSION" == GZIP ]]; then
    gzip "$FILE"
    echo "Compressed $FILE to $FILE.gz"
elif [[ "$COMPRESSION" == XZ ]]; then
    xz "$FILE"
    echo "Compressed $FILE to $FILE.xz"
elif [[ "$COMPRESSION" == BZIP2 ]]; then
    bzip2 "$FILE"
    echo "Compressed $FILE to $FILE.bz2"
elif [[ "$COMPRESSION" == ZIP ]]; then
    # ZIP takes the archive name first, then the file to include 
    zip "$ZIP" "$FILE"
    echo "Compressed $FILE to $FILE.zip"
elif [[ "$COMPRESSION" == TAR ]]; then
    # -c creates the archive; -f gives its name, followed by the file to include.
    tar -cf "$ARCHIVE" "$FILE"
    echo "Compressed $FILE to $FILE.tar"
else
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi