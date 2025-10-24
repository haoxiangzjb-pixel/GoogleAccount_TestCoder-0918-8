# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$userInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, WindowsInstallationType
$currentPrincipal = [Security.Principal.WindowsIdentity]::GetCurrent()
$username = $currentPrincipal.Name
$userSID = $currentPrincipal.User

# Create a hashtable with user information
$userData = @{
    "Username" = $username
    "UserSID" = $userSID.Value
    "WindowsProductName" = $userInfo.WindowsProductName
    "WindowsVersion" = $userInfo.WindowsVersion
    "WindowsInstallationType" = $userInfo.WindowsInstallationType
    "CurrentDate" = Get-Date
}

# Generate a random filename
$randomFileName = "user_info_" + (Get-Random -Maximum 10000) + ".ps1"

# Convert the user data to PowerShell hashtable format and save to the randomly named file
$psContent = @"
# User Information Script
`$userInfo = @{
    Username = "$($userData.Username)"
    UserSID = "$($userData.UserSID)"
    WindowsProductName = "$($userData.WindowsProductName)"
    WindowsVersion = "$($userData.WindowsVersion)"
    WindowsInstallationType = "$($userData.WindowsInstallationType)"
    CurrentDate = "$($userData.CurrentDate)"
}

Write-Output "User Information:"
`$userInfo
"@

# Write the content to the randomly named file
$psContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Output "Current user information has been saved to: $randomFileName"
Write-Output "User Data:"
$userData