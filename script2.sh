#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Deepali Kumari

# Package name
PACKAGE="git"

# Check if package is installed
if command -v $PACKAGE >/dev/null 2>&1
then
    echo "$PACKAGE is installed."

    # Show version
    $PACKAGE --version
else
    echo "$PACKAGE is NOT installed."
fi

# Case statement for description
case $PACKAGE in
    git)
        echo "Git: a powerful open source version control system used worldwide"
        ;;
    apache)
        echo "Apache: open source web server used to host websites"
        ;;
    mysql)
        echo "MySQL: open source database system"
        ;;
    vlc)
        echo "VLC: open source media player that supports all formats"
        ;;
    *)
        echo "No description available"
        ;;
esac
