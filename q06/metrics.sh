#!/bin/bash

FILE="input.txt"

# Check if file exists and is readable
if [ ! -f "$FILE" ] || [ ! -r "$FILE" ]; then
    echo "Error: input.txt does not exist or is not readable."
    exit 1
fi

# Convert text to one word per line (remove punctuation, normalize spaces)
WORDS=$(tr -cs 'A-Za-z0-9' '\n' < "$FILE")

# Longest word
LONGEST=$(echo "$WORDS" | awk '{ print length, $0 }' | sort -nr | head -n 1 | cut -d' ' -f2)

# Shortest word
SHORTEST=$(echo "$WORDS" | awk '{ print length, $0 }' | sort -n | head -n 1 | cut -d' ' -f2)

# Average word length
AVG_LENGTH=$(echo "$WORDS" | awk '{ total += length; count++ } END { if (count>0) print total/count; else print 0 }')

# Total number of unique words (case-insensitive)
UNIQUE_COUNT=$(echo "$WORDS" | tr 'A-Z' 'a-z' | sort | uniq | wc -l)

# Display results
echo "Text File Metrics"
echo "-----------------"
echo "Longest word           : $LONGEST"
echo "Shortest word          : $SHORTEST"
echo "Average word length    : $AVG_LENGTH"
echo "Total unique words     : $UNIQUE_COUNT"