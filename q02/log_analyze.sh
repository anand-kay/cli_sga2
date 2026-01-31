#!/bin/bash

# Check for exactly one argument
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <log_file>"
    exit 1
fi

LOG_FILE="$1"

# Validate file exists
if [ ! -e "$LOG_FILE" ]; then
    echo "Error: File does not exist."
    exit 1
fi

# Validate file is readable
if [ ! -r "$LOG_FILE" ]; then
    echo "Error: File is not readable."
    exit 1
fi

# Count total log entries (non-empty lines)
TOTAL_ENTRIES=$(grep -c . "$LOG_FILE")

# Count log levels
INFO_COUNT=$(grep -c " INFO " "$LOG_FILE")
WARNING_COUNT=$(grep -c " WARNING " "$LOG_FILE")
ERROR_COUNT=$(grep -c " ERROR " "$LOG_FILE")

# Get most recent ERROR message
MOST_RECENT_ERROR=$(grep " ERROR " "$LOG_FILE" | tail -n 1)

# Generate report filename
DATE=$(date +%Y-%m-%d)
REPORT_FILE="logsummary_${DATE}.txt"

# Write report
{
    echo "Log Summary Report - $DATE"
    echo "--------------------------------"
    echo "Log file: $LOG_FILE"
    echo
    echo "Total log entries: $TOTAL_ENTRIES"
    echo "INFO messages: $INFO_COUNT"
    echo "WARNING messages: $WARNING_COUNT"
    echo "ERROR messages: $ERROR_COUNT"
    echo
    echo "Most recent ERROR message:"
    if [ -n "$MOST_RECENT_ERROR" ]; then
        echo "$MOST_RECENT_ERROR"
    else
        echo "No ERROR messages found."
    fi
} > "$REPORT_FILE"

# Display results to user
echo "Log analysis complete."
echo "Report generated: $REPORT_FILE"