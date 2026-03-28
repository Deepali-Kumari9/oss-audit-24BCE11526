#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Deepali Kumari

echo "------ Directory Audit Report ------"

# Small directories only
DIRS=("/etc" "/usr/bin" "/tmp")

for DIR in "${DIRS[@]}"
do
    if [ -d "$DIR" ]
    then
        # Get permissions and owner
        PERM=$(ls -ld $DIR | awk '{print $1, $3}')

        # Skip size (to avoid hanging)
        echo "$DIR => Permissions: $PERM"
    else
        echo "$DIR does not exist"
    fi
done

echo ""
echo "Checking Git configuration file..."

if [ -f "$HOME/.gitconfig" ]
then
    echo "Git config file found"
else
    echo "Git config file not found"
fi


