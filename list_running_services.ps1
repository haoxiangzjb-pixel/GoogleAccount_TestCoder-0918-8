# PowerShell script to list running services and save to a file with random name
$randomName = [System.IO.Path]::GetRandomFileName()
$randomName = $randomName -replace "\..*", ""  # Remove file extension
$outputFile = "$randomName.txt"
Get-Service | Where-Object {$_.Status -eq "Running"} | Out-File -FilePath $outputFile
Write-Output "Running services have been saved to $outputFile"