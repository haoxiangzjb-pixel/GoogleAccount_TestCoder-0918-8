function Get-SystemInfo {
    # Obtém informações do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OperatingSystem = (Get-WmiObject -Class Win32_OperatingSystem).Caption
        OSVersion = (Get-WmiObject -Class Win32_OperatingSystem).Version
        TotalPhysicalMemory = (Get-WmiObject -Class Win32_ComputerSystem).TotalPhysicalMemory
        FreePhysicalMemory = (Get-WmiObject -Class Win32_OperatingSystem).FreePhysicalMemory
        Processor = (Get-WmiObject -Class Win32_Processor).Name
        TotalVisibleMemorySize = (Get-WmiObject -Class Win32_OperatingSystem).TotalVisibleMemorySize
        FreeSpace = (Get-WmiObject -Class Win32_OperatingSystem).FreeSpace
        LastBootUpTime = (Get-WmiObject -Class Win32_OperatingSystem).LastBootUpTime
    }

    # Gera um nome de arquivo aleatório
    $randomFileName = "SystemInfo_" + (Get-Date -Format "yyyyMMdd_HHmmss") + "_" + (Get-Random -Maximum 10000) + ".txt"
    
    # Converte as informações para string e salva no arquivo
    $output = ""
    foreach ($key in $systemInfo.Keys) {
        $output += "$key`: $($systemInfo[$key])`n"
    }
    
    $output | Out-File -FilePath $randomFileName -Encoding UTF8
    
    Write-Host "Informações do sistema salvas em: $randomFileName"
    
    # Retorna o caminho do arquivo
    return $randomFileName
}

# Exemplo de uso da função
# Get-SystemInfo