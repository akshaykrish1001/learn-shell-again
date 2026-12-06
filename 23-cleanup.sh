#!/bin/bash

source_dir=$1
days=${2:-14}

if [ -z "$source_dir" ]; then
    echo "Please provide the source directory"
    exit 1
fi

if [ ! -d "$source_dir" ]; then
    echo "Source directory does not exist"
    exit 1
fi

echo "Scanning log files older than $days days"

files_to_delete=$(find "$source_dir" -name "*.log" -type f -mtime +"$days")

if [ $? -ne 0 ]; then
    echo "File search failed"
    exit 1
fi

if [ -z "$files_to_delete" ]; then
    echo "No log files found older than $days days"
    exit 0
fi

while IFS= read -r line
do
    echo "File is going to be deleted: $line"

    if rm -f -- "$line"; then
        echo "File deleted: $line"
    else
        echo "Failed to delete: $line"
        exit 1
    fi

done <<< "$files_to_delete"