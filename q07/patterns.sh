#!/bin/bash

# Check for exactly one argument
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <input_file>"
    exit 1
fi

FILE="$1"

# Check if file exists and is readable
if [ ! -f "$FILE" ] || [ ! -r "$FILE" ]; then
    echo "Error: File does not exist or is not readable."
    exit 1
fi

# Clear output files
> vowels.txt
> consonants.txt
> mixed.txt

# Convert text into one word per line, ignore case
tr -cs 'A-Za-z' '\n' < "$FILE" | tr 'A-Z' 'a-z' | while read -r word
do
    # Only vowels
    if echo "$word" | grep -Eq '^[aeiou]+$'; then
        echo "$word" >> vowels.txt

    # Only consonants
    elif echo "$word" | grep -Eq '^[bcdfghjklmnpqrstvwxyz]+$'; then
        echo "$word" >> consonants.txt

    # Mixed (vowels + consonants) AND starts with a consonant
    elif echo "$word" | grep -Eq '^[bcdfghjklmnpqrstvwxyz][a-z]*$' \
         && echo "$word" | grep -Eq '[aeiou]' \
         && echo "$word" | grep -Eq '[bcdfghjklmnpqrstvwxyz]'; then
        echo "$word" >> mixed.txt
    fi
done

echo "Processing complete."
echo "Output files generated:"
echo "  vowels.txt"
echo "  consonants.txt"
echo "  mixed.txt"