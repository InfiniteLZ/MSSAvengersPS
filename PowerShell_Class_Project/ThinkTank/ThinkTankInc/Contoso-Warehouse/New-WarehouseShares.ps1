# Create the Inventory folder
$InventoryFolder = "C:\Shares\Inventory"
New-Item -Path $InventoryFolder -ItemType Directory

# Share it on the network
New-SmbShare -Name "Inventory" -Path $InventoryFolder -FullAccess "Administrators" -ChangeAccess "Inventory-Change" -ReadAccess "Inventory-View"

# Lock the Inventory folder
icacls $InventoryFolder /inheritance:r /grant "Administrators:(OI)(CI)F" "SYSTEM:(OI)(CI)F" "Inventory-Change:(OI)(CI)M" "Inventory-View:(OI)(CI)RX"

# Get the departments
$users = Import-Csv "$PSScriptRoot\WarehouseEmployees.csv"
$departments = $users | Select-Object -ExpandProperty Department -Unique

# Create, share, and lock one private folder for each department
foreach ($department in $departments) {
    $DepartmentFolder = "C:\Shares\$department"
    New-Item -Path $DepartmentFolder -ItemType Directory
    New-SmbShare -Name $department -Path $DepartmentFolder -FullAccess "Administrators" -ChangeAccess "GRP-$department"
    icacls $DepartmentFolder /inheritance:r /grant "Administrators:(OI)(CI)F" "SYSTEM:(OI)(CI)F" "GRP-${department}:(OI)(CI)M"
}
