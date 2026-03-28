#!/bin/bash
# Script 5: Simple Backup Script
# Author: Deepali Kumari

# Function to create backup
backup_folder() {
    SRC=$1
    DEST="backup_$(date +%Y%m%d_%H%M%S)"

    # Check if source exists
    if [ ! -d "$SRC" ]
    then
        echo "Source folder not found!"
        return
    fi

    # Create backup
    cp -r "$SRC" "$DEST"

    echo "Backup created successfully: $DEST"
}

# Take input from user
echo "Enter folder name to backup:"
read FOLDER

# Call function
backup_folder "$FOLDER"
