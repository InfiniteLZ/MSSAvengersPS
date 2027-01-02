# Ask who is leaving
$username = Read-Host "Type the username of the person leaving"

# Find the person in AD
$user = Get-ADUser -Identity $username -Properties Department, Title

# Show who was found
$user | Select-Object Name, Department, Title, Enabled | Out-Host

# Make sure it is the right person
$answer = Read-Host "Disable this account? Type yes or no"

if ($answer -eq "yes") {
    # Turn off the account
    Disable-ADAccount -Identity $user

    # Find every group the person is in
    $groups = Get-ADPrincipalGroupMembership -Identity $user | Where-Object Name -ne "Domain Users"

    # Remove them from each group
    foreach ($group in $groups) {
        Remove-ADGroupMember -Identity $group -Members $user -Confirm:$false
    }
}
