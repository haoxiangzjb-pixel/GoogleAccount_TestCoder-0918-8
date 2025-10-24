#!/bin/bash

# Script to simulate the PowerShell functionality in a Linux environment
# Get current user information
username=$(whoami)
user_id=$(id -u)
group_id=$(id -g)
home_dir=$(echo $HOME)
current_date=$(date)

# Generate a random filename
random_filename="user_info_$(shuf -i 1-10000 -n 1).ps1"

# Create content for the PowerShell file
{
    echo "# User Information Script"
    echo '`$userInfo = @{'
    echo "    Username = \"$username\""
    echo "    UserID = \"$user_id\""
    echo "    GroupID = \"$group_id\""
    echo "    HomeDirectory = \"$home_dir\""
    echo "    CurrentDate = \"$(date -Iseconds)\""
    echo "}"
    echo ""
    echo 'Write-Output "User Information:"'
    echo '`$userInfo'
} > "$random_filename"

echo "Current user information has been saved to: $random_filename"
echo "User Data:"
echo "Username: $username"
echo "UserID: $user_id"
echo "GroupID: $group_id"
echo "HomeDirectory: $home_dir"
echo "CurrentDate: $(date -Iseconds)"