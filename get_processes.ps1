# Получаем список процессов и сохраняем в файл со случайным именем
$processes = Get-Process
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".txt"
$processes | Out-File -FilePath $randomFileName -Encoding UTF8
Write-Host "Список процессов сохранен в файл: $randomFileName"
