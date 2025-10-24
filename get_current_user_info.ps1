# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    HomeDirectory = $env:HOMEDRIVE + $env:HOMEPATH
    UserProfile = $env:USERPROFILE
    LogonServer = $env:LOGONSERVER
    CurrentDirectory = Get-Location
    Date = Get-Date
}

# Convert the user information to a string
$userInfoString = @"
# Current User Information
UserName = '$($currentUserInfo.UserName)'
UserDomain = '$($currentUserInfo.UserDomain)'
ComputerName = '$($currentUserInfo.ComputerName)'
HomeDirectory = '$($currentUserInfo.HomeDirectory)'
UserProfile = '$($currentUserInfo.UserProfile)'
LogonServer = '$($currentUserInfo.LogonServer)'
CurrentDirectory = '$($currentUserInfo.CurrentDirectory)'
Date = '$($currentUserInfo.Date)'
"@

# Generate a random file name with .ps1 extension
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".ps1"

# Save the user information to the randomly named .ps1 file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Output "Current user information saved to $randomFileName"