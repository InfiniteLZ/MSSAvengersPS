#create variables for the path to the csv file and error log path
$csvPath = "C:\Users\macde\Downloads\NewEmployeesError.csv"
$errorLog = Join-Path (Split-Path $csvPath) "NewEmployeesErrorLog.log"

#verify the CSV file exists
if (-not (Test-Path $csvPath)) {
    Write-Host "CSV file not found: $csvPath" -ForegroundColor Red
    Add-Content -Path $errorLog -Value "$(Get-Date) CSV file not found: $csvPath"
}

$csvData = @(Import-Csv -Path $csvPath)
if ($csvData.Count -eq 0) {
    Write-Host "CSV file is empty" -ForegroundColor Red
    Add-Content -Path $errorLog -Value "$(Get-Date) CSV file is empty"
}

#confirm all required columns exist in the CSV file
$requiredColumns = 'FirstName', 'LastName', 'Department', 'JobTitle', 'Office', 'Manager', 'Username'
$actualColumns = $csvData[0].PSObject.Properties.Name
$missingColumns = $requiredColumns | Where-Object { $_ -notin $actualColumns }

if ($missingColumns) {
    Write-Host "Missing columns: $($missingColumns -join ', ')" -ForegroundColor Red
    Add-Content -Path $errorLog -Value "$(Get-Date) Missing columns: $($missingColumns -join ', ')"
}

#connect to Active Directory and get the temporary password
Import-Module ActiveDirectory -ErrorAction Stop
$domain = Get-ADDomain -ErrorAction Stop
$password = Read-Host "Temporary password for new accounts" -AsSecureString

#process each employee record
foreach ($employee in $csvData) {
    $username = $employee.Username

    #reject records with a missing first or last name
    if ([string]::IsNullOrWhiteSpace($employee.FirstName) -or
        [string]::IsNullOrWhiteSpace($employee.LastName)) {
        Write-Host "Rejected '$username': Missing first or last name" -ForegroundColor Red
        Add-Content -Path $errorLog -Value "$(Get-Date) Rejected '$username': Missing first or last name"
        continue
    }

    #reject records with a missing username
    if ([string]::IsNullOrWhiteSpace($username)) {
        Write-Host "Rejected $($employee.FirstName) $($employee.LastName): Missing username" -ForegroundColor Red
        Add-Content -Path $errorLog -Value "$(Get-Date) Rejected $($employee.FirstName) $($employee.LastName): Missing username"
        continue
    }

    #verify the username is not already in use
    if (Get-ADUser -Filter "SamAccountName -eq '$username'") {
        Write-Host "Rejected '$username': Username already in use" -ForegroundColor Red
        Add-Content -Path $errorLog -Value "$(Get-Date) Rejected '$username': Username already in use"
        continue
    }

    #Exercise D: use the department to choose the OU
    switch ($employee.Department) {
        'IT'      { $ou = 'OU=IT' }
        'Finance' { $ou = 'OU=Finance' }
        'Sales'   { $ou = 'OU=Sales' }
        default   { $ou = $null }
    }

    if (-not $ou) {
        Write-Host "Rejected '$username': Department '$($employee.Department)' not approved" -ForegroundColor Red
        Add-Content -Path $errorLog -Value "$(Get-Date) Rejected '$username': Department '$($employee.Department)' not approved"
        continue
    }

    #Exercise C: generate the display name and user principal name
    $displayName = "$($employee.FirstName) $($employee.LastName)"
    $upn = "$username@$($domain.DNSRoot)"

    #collect the account settings
    $newUser = @{
        Name                  = $displayName
        GivenName             = $employee.FirstName
        Surname               = $employee.LastName
        DisplayName           = $displayName
        SamAccountName        = $username
        UserPrincipalName     = $upn
        Department            = $employee.Department
        Title                 = $employee.JobTitle
        Office                = $employee.Office
        Path                  = $ouPath
        AccountPassword       = $password
        ChangePasswordAtLogon = $true
        Enabled               = $true
    }

    #create the account
    New-ADUser @newUser -ErrorAction Stop
    Write-Host "Created: $displayName ($username) in $ouPath" -ForegroundColor Green
}