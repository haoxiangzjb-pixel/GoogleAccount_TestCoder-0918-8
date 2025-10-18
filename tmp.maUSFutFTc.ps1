# PowerShell script to get current user information
Write-Host "Current User Information:"
Write-Host "=========================="

# Get current user details
$currentUserInfo = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userName = $currentUserInfo.Name
$displayName = $currentUserInfo.Name
$userType = $currentUserInfo.User

Write-Host "Username: $userName"
Write-Host "Display Name: $displayName"
Write-Host "Authentication Type: $($currentUserInfo.AuthenticationType)"

# Alternative method using environment variables
Write-Host ""
Write-Host "Environment Variables:"
Write-Host "Username: $env:USERNAME"
Write-Host "User Domain: $env:USERDOMAIN"
Write-Host "Computer Name: $env:COMPUTERNAME"

# Get user principal information
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
Write-Host "Full User Identity: $currentUser"