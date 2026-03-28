#!/bin/bash
# Script 1: System Identity Report
# Author: Deepali Kumari

# Variables
name="Deepali Kumari"
software="Git"

# System Info
kernel=$(uname -r)
user=$(whoami)
uptime=$(uptime -p)
date=$(date)
home=$HOME
os=$(uname -o)

# Output
echo "------ System Identity Report ------"
echo "Name: $name"
echo "Software: $software"
echo "Kernel: $kernel"
echo "User: $user"
echo "Home Directory: $home"
echo "Uptime: $uptime"
echo "Date: $date"
echo "OS: $os"

# License Info
echo "This system uses open source software under GNU GPL license."
