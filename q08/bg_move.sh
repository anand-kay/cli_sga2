#!/bin/bash

# Check for exactly one argument
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <directory_path>"
    exit 1
fi

DIR="$1"

# Validate directory
if [ ! -d "$DIR" ]; then
    echo "Error: $DIR is not a valid directory."
    exit 1
fi

BACKUP_DIR="$DIR/backup"

# Create backup directory if it doesn't exist
mkdir -p "$BACKUP_DIR"

echo "Main script PID: $$"
echo "Starting background move operations..."
echo

# Loop through files in directory (excluding backup directory)
for file in "$DIR"/*
do
    if [ -f "$file" ]; then
        mv "$file" "$BACKUP_DIR/" &
        pid=$!
        echo "Moving $(basename "$file") in background (PID: $pid)"
    fi
done

echo
echo "Waiting for all background processes to finish..."
wait

echo "All background move operations completed."