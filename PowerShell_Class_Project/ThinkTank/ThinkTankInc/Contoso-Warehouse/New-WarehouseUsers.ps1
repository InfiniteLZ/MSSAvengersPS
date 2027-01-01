# Get the employees
$users = Import-Csv "$PSScriptRoot\WarehouseEmployees.csv"

# Get the domain and a temporary password
$domain = (Get-ADDomain).DistinguishedName
$password = Read-Host "Type a temporary password" -AsSecureString

# Create an account for each employee
foreach ($user in $users) {
    $fullName = "$($user.FirstName) $($user.LastName)"
    $path = "OU=$($user.Department),OU=$($user.Office),$domain"
    New-ADUser -Name $fullName -GivenName $user.FirstName -Surname $user.LastName -SamAccountName $user.Username -Department $user.Department -Title $user.JobTitle -Path $path -AccountPassword $password -ChangePasswordAtLogon $true -Enabled $true
    Add-ADGroupMember -Identity "GRP-$($user.Department)" -Members $user.Username 
}
# Give out the inventory access
Add-ADGroupMember -Identity "Inventory-Change" -Members "GRP-Inventory Control"
Add-ADGroupMember -Identity "Inventory-View" -Members "GRP-Owner", "GRP-Office Manager", "GRP-Billing", "ecarter", "obennett"
