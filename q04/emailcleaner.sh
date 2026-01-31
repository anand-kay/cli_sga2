#!/bin/bash

INPUT_FILE="emails.txt"

# Check if input file exists and is readable
if [ ! -f "$INPUT_FILE" ] || [ ! -r "$INPUT_FILE" ]; then
    echo "Error: emails.txt does not exist or is not readable."
    exit 1
fi

# Regular expression for valid email format
# <letters_and_digits>@<letters>.com
VALID_REGEX='^[a-zA-Z0-9]+@[a-zA-Z]+\.com$'

# Extract valid email addresses
grep -E "$VALID_REGEX" "$INPUT_FILE" > valid.txt

# Extract invalid email addresses
grep -Ev "$VALID_REGEX" "$INPUT_FILE" > invalid.txt

# Remove duplicate entries from valid.txt
sort valid.txt | uniq > temp_valid.txt
mv temp_valid.txt valid.txt

echo "Email processing complete."
echo "Valid emails saved to valid.txt"
echo "Invalid emails saved to invalid.txt"