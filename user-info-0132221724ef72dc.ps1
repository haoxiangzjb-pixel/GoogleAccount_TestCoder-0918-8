# PowerShell script to get current user information
Write-Host "Getting current user information..."

# Get the current user
$currentUserName = $env:USERNAME
$currentUserDomain = $env:USERDOMAIN
$currentUserSID = (New-Object System.Security.Principal.WindowsPrincipal([System.Security.Principal.WindowsIdentity]::GetCurrent())).Identity.User.Value

# Get user's home directory
$userHomeDirectory = $env:USERPROFILE

# Get user's full name (if available)
$fullName = (Get-WmiObject -Class Win32_UserAccount | Where-Object {$_.Name -eq $currentUserName}).FullName

# Get user's groups
$userGroups = (Get-LocalGroup | Where-Object {Get-LocalGroupMember $_.Name | Where-Object {$_.Name -like "*$currentUserName*"}}).Name

# Display user information
Write-Host "User Information:" -ForegroundColor Green
Write-Host "-----------------"
Write-Host "Username: $currentUserName"
Write-Host "Domain: $currentUserDomain"
Write-Host "User SID: $currentUserSID"
Write-Host "Home Directory: $userHomeDirectory"
Write-Host "Full Name: $fullName"

Write-Host "`nGroup Memberships:"
foreach ($group in $userGroups) {
    Write-Host "  - $group"
}

# Create a custom object with the user information
$userInfo = New-Object PSObject -Property @{
    Username = $currentUserName
    Domain = $currentUserDomain
    SID = $currentUserSID
    HomeDirectory = $userHomeDirectory
    FullName = $fullName
    Groups = $userGroups
}

# Output the user information as an object
$userInfo
