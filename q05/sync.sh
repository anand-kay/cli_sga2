#!/bin/bash

# Check arguments
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <dirA> <dirB>"
    exit 1
fi

DIR_A="$1"
DIR_B="$2"

# Validate directories
if [ ! -d "$DIR_A" ]; then
    echo "Error: $DIR_A is not a valid directory."
    exit 1
fi

if [ ! -d "$DIR_B" ]; then
    echo "Error: $DIR_B is not a valid directory."
    exit 1
fi

echo "Files only in $DIR_A:"
echo "---------------------"
ls "$DIR_A" | while read -r file
do
    if [ ! -e "$DIR_B/$file" ]; then
        echo "$file"
    fi
done

echo
echo "Files only in $DIR_B:"
echo "---------------------"
ls "$DIR_B" | while read -r file
do
    if [ ! -e "$DIR_A/$file" ]; then
        echo "$file"
    fi
done

echo
echo "Files present in both directories (content check):"
echo "--------------------------------------------------"

ls "$DIR_A" | while read -r file
do
    if [ -f "$DIR_A/$file" ] && [ -f "$DIR_B/$file" ]; then
        cmp -s "$DIR_A/$file" "$DIR_B/$file"
        if [ $? -eq 0 ]; then
            echo "$file : IDENTICAL"
        else
            echo "$file : DIFFERENT"
        fi
    fi
done