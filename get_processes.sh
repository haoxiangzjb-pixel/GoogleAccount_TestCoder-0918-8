#!/bin/bash

# Script to get list of processes and save to a file with random name

# Generate a random filename
randomName=$(openssl rand -hex 8)
fileName="${randomName}.txt"

# Get the list of processes and save to the file
ps aux > "$fileName"

echo "Process list saved to $fileName"