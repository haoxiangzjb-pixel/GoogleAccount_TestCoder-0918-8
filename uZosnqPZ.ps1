$randomName = 'uZosnqPZ'; Get-Service | Where-Object {$_.Status -eq 'Running'} | Out-File -FilePath "./$randomName.txt"
