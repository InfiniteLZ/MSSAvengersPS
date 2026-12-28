$CsvPath = Join-Path -Path $PSScriptRoot -ChildPath "NewEmployees.csv"
$LogPath = Join-Path -Path $PSScriptRoot -ChildPath "ErrorLog.txt"

if ( -not ( Test-Path -Path $CsvPath) ) {
    Write-Host "ERROR: CSV file not found at $CsvPath"
    return
}

$Employees = Import-Csv -Path $CsvPath
$RequiredColumns = "FirstName", "LastName", "Department", "JobTitle", "Office", "Manager", "Username"

foreach ($Column in $RequiredColumns) {
    if (-not ($Employees | Get-Member -Name $Column)) {
        Write-Host "ERROR: Required column '$Column' is missing from the CSV file."
        return
    }
}

$OUNames = "IT", "Finance", "Sales"

foreach ($OUName in $OUNames) {
    if ( -not ( Get-ADOrganizationalUnit -Filter "Name -eq '$OUName'" ) ) {
        Write-Host "ERROR: $OUName OU is missing"
        Add-Content -Path $LogPath -Value "ERROR: $OUName OU is missing"
        return
    }
}

$TempPassword = Read-Host -Prompt "Enter a temporary password for new users" -AsSecureString

foreach ($Employee in $Employees) {
    if ( -not $Employee.FirstName -or -not $Employee.LastName ) {
        Write-Host "REJECTED: $($Employee.Username) is missing a first or last name"
        Add-Content -Path $LogPath -Value "REJECTED: $($Employee.Username) is missing a first or last name"
        continue
    }

    if ( Get-ADUser -Filter "SamAccountName -eq '$($Employee.Username)'" ) {
        Write-Host "REJECTED: $($Employee.Username) is already in use"
        Add-Content -Path $LogPath -Value "REJECTED: $($Employee.Username) is already in use"
        continue
    }

    switch ($Employee.Department) {
        "IT" { $OUPath = "OU=IT,DC=contoso,DC=local" }
        "Finance" { $OUPath = "OU=Finance,DC=contoso,DC=local" }
        "Sales" { $OUPath = "OU=Sales,DC=contoso,DC=local" }
        default { $OUPath = $null }
    }
  if ( -not $OUPath ) {
        Write-Host "REJECTED: $($Employee.Username) has an unapproved department"
        Add-Content -Path $LogPath -Value "REJECTED: $($Employee.UserName) has an unapproved department"
        continue
    }

    $DisplayName = "$($Employee.FirstName) $($Employee.LastName)"
    $UPN = "$($Employee.Username)@contoso.local"

    $UserDetails = @{
        Department            = $Employee.Department
        Title                 = $Employee.JobTitle
        Office                = $Employee.Office
        GivenName             = $Employee.FirstName
        Surname               = $Employee.LastName
        SamAccountName        = $Employee.Username
        Name                  = $DisplayName
        DisplayName           = $DisplayName
        UserPrincipalName     = $UPN
        AccountPassword       = $TempPassword
        ChangePasswordAtLogon = $true
        Enabled               = $true
        Path                  = $OUPath
    }

     try {
        New-ADUser @UserDetails -ErrorAction Stop
        Write-Host "CREATED: $($Employee.Username)"
    }
    catch {
        Write-Host "FAILED: $($Employee.Username) was not created"
        Add-Content -Path $LogPath -Value "FAILED: $($Employee.UserName) was not created"
    }
}
