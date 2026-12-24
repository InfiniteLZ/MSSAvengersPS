# Finds employee records with missing data and shows them in red

# $PSScriptRoot is the folder this script is in, so it works on any computer
$csvPath = Join-Path $PSScriptRoot 'NewEmployeesError.csv'
$csvData = Import-Csv -Path $csvPath

# Keep only the rows where at least one column is empty, then print them in red
# Out-String turns the table into text, because Write-Host can't color a table directly
$csvData |
    Where-Object { $_.PSObject.Properties.Value -contains '' } |
    Format-Table |
    Out-String |
    Write-Host -ForegroundColor Red
