$VMName = "Test2"

$VM = @{
    Name = $VMName
    MemoryStartupBytes = 2GB
    Generation = 2
    NewVHDPath = "C:\Virtual Machines\$VMName\$VMName.vhdx"
    NewVHDSizeBytes = 50GB
    BootDevice = "VHD"
    Path = "c:\Virtual Machines\$VMName"
    SwitchName = (Get-VMSwitch -Name "Default Switch").Name
}

New-VM @VM