#!/bin/bash
# Script 4: Log File Analyzer
# Author: Deepali Kumari

# Take filename from user
LOGFILE=$1
KEYWORD="error"
COUNT=0

# Check if file exists
if [ ! -f "$LOGFILE" ]
then
    echo "File not found!"
    exit 1
fi

# Read file line by line
while read LINE
do
    echo "$LINE" | grep -i "$KEYWORD" > /dev/null

    if [ $? -eq 0 ]
    then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

# Output result
echo "The word '$KEYWORD' appeared $COUNT times in $LOGFILE"
