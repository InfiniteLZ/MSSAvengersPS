#create a variable for the path to the csv file and error log path
$csvPath = "C:\Users\macde\OneDrive\Desktop\MSSA Background\MSSAvengersPS\PowerShell_Class_Project\Team_2\Project\Automated_User_Account Provisioning_Project\NewEmployees.csv"
$errorLog = Join-Path (Split-Path $csvPath) "NewEmployeesErrorLog.log"

#verify if the CSV file exist
if (-not (Test-Path $csvPath)) {
    Write-Host "CSV file not found: $csvPath" -ForegroundColor Red
    Add-Content -Path $errorLog -Value "$(Get-Date) CSV file not found: $csvPath"
}

$csvData = Import-Csv -Path $csvPath
if ($csvData.Count -eq 0) {
    Write-Host "CSV file is empty" -ForegroundColor Red
    Add-Content -Path $errorLog -Value "$(Get-Date) CSV file is empty"
}

#confirm all required columns exist in the CSV file
$requiredColumns = 'FirstName', 'Lastname', 'Department', 'Jobtitle', 'Office', 'Manager', 'Username'
$acutualColumns = $csvData[0].PsObject.Properties.Name
$missingColumns = $requiredColumns | Where-Object { $_ -notin $acutualColumns }

if ($missingColumns) {
    Write-Host "Missing columns: $($missingColumns -join ', ')" -ForegroundColor Red
    Add-Content -Path $errorLog -Value "$(Get-Date) Missing columns: $($missingColumns -join ', ')"
}

#check each employee record for missing required fields and log errors
foreach ($employee in $csvData) {
    if ([string]::IsNullOrWhiteSpace($employee.FirstName) -or
        [string]::IsNullOrWhiteSpace($employee.Lastname)) {
        Write-Host "Rejected '$($employee.Username)': Missing first or last name" -ForegroundColor Red
        Add-Content -Path $errorLog -Value "$(Get-Date) Rejected '$($employee.Username)' : Missing first or last name"
        continue
        }

        #show the approved employee record in green text
        Write-Host "Approved: $($employee.FirstName) $($employee.Lastname)" -ForegroundColor Green
    }
