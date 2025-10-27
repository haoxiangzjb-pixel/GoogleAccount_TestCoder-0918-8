# PowerShell Script for Getting Process List

The file `get_processes.ps1` contains a PowerShell script that:

1. Gets a list of all running processes
2. Generates a random filename
3. Saves the process list to a CSV file with the random name

## How to Use

To run this script, open PowerShell and execute:

```powershell
.\get_processes.ps1
```

This will create a CSV file with a random name in the current directory containing information about all running processes.

## Script Details

The script uses:
- `Get-Process` to retrieve all running processes
- `[System.IO.Path]::GetRandomFileName()` to generate a random filename
- `Export-Csv` to save the process data in CSV format