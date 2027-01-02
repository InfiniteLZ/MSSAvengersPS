# Get the domain
$domain = (Get-ADDomain).DistinguishedName

# Get every group in Warehouse 1
$groups = Get-ADGroup -Filter * -SearchBase "OU=Warehouse 1,$domain"

# Visit each group
$report = foreach ($group in $groups) {
    $members = Get-ADGroupMember -Identity $group -Recursive

    # Visit each person in that group
    foreach ($member in $members) {
        [PSCustomObject]@{
            Group    = $group.Name
            Person   = $member.Name
            Username = $member.SamAccountName
        }
    }
}

# Show the report
$report

# Save the report
$csvPath = "$PSScriptRoot\WarehouseAccess.csv"
$report | Export-Csv -Path $csvPath -NoTypeInformation
