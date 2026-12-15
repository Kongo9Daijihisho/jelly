#!/bin/bash

# This script takes an archive or compressed file and a hash file as input.
# It decompresses/extracts the archive based on its extension. 
# It then hashes the extracted file and checks whether the result equals the hash file.

ARCHIVE=$1
FILE="${ARCHIVE%.*}"
HASH=$2

if [[ ! -f $ARCHIVE ]]; then
    echo "ERROR: archive does not exist: $ARCHIVE"
    exit 1
fi

if [[ ! -f $HASH ]]; then
    echo "ERROR: hash does not exist: $HASH"
    exit 1
fi

if [[ "$ARCHIVE" == *.gz ]]; then
    gunzip "$ARCHIVE"
    echo "decompressing with gzip"
elif [[ "$ARCHIVE" == *.xz ]]; then
    xz -d "$ARCHIVE"
    echo "decompressing with xz"
elif [[ "$ARCHIVE" == *.bz2 ]]; then
    bzip2 -d "$ARCHIVE"
    echo "decompressing with bzip2"
elif [[ "$ARCHIVE" == *.zip ]]; then
    unzip "$ARCHIVE"
    echo "decompressing with zip"
elif [[ "$ARCHIVE" == *.tar ]]; then
    # -x extracts the files in the archive; -f specifies that the following
    # argument is the archive file to read. Tar archives store files and directories.
    tar -xf "$ARCHIVE"
    echo "extracting with tar"
else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

if md5sum --check "$HASH" >/dev/null 2>&1; then
    echo "OK"
else
    echo "FAILED"
fi