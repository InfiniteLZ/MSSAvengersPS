# Get the employees and departments
$users = Import-Csv "$PSScriptRoot\WarehouseEmployees.csv"
$departments = $users | Select-Object -ExpandProperty Department -Unique

# Create the main OU for the location
$domain = (Get-ADDomain).DistinguishedName
$office = $users | Select-Object -ExpandProperty Office -Unique
New-ADOrganizationalUnit -Name $office -Path $domain

# Create one OU and one group for each department
foreach ($department in $departments) {
    New-ADOrganizationalUnit -Name $department -Path "OU=$office,$domain"
    New-ADGroup -Name "GRP-$department" -GroupScope Global -GroupCategory Security -Path "OU=$department,OU=$office,$domain"
}

# Create the inventory access groups
New-ADGroup -Name "Inventory-Change" -GroupScope DomainLocal -GroupCategory Security -Path "OU=$office,$domain"
New-ADGroup -Name "Inventory-View" -GroupScope DomainLocal -GroupCategory Security -Path "OU=$office,$domain"
