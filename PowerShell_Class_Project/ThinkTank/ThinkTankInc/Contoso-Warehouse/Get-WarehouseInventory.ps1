<#
.SYNOPSIS
    Retrieves hardware and Windows information from the specified warehouse PC's.
.DESCRIPTION
    This script collects the computer name, model, processor, memory, disk space,
    Windows version, and TPM status from a PC. The results show which
    PCs can run Windows 11 and which may need to be replaced before
    the client is quoted.
.EXAMPLE
    .\Get-WarehouseInventory.ps1
.NOTES
    Author: Ana Hernandez Arias, IT Analyst
    Date: 2026-12-31
    Version: 1.0
#>
$computer = Get-CimInstance -ClassName Win32_ComputerSystem
$memoryGB = [math]::Round($computer.TotalPhysicalMemory / 1GB)
# Get the Windows version
$os = Get-CimInstance -ClassName Win32_OperatingSystem
$windowsVersion = $os.Caption
# Get the free space on the C: drive
$disk = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DeviceID='C:'"
$freeGB = [math]::Round($disk.FreeSpace /1GB, 2)
$diskSizeGB = [math]::Round($disk.Size / 1GB, 2)
# Get the TPM version
$tpm = Get-CimInstance -Namespace root/cimv2/Security/MicrosoftTpm -ClassName Win32_Tpm
$tpmVersion = $tpm.SpecVersion
# Get the processor name
$cpu = Get-CimInstance -ClassName Win32_Processor
$cpuName = $cpu.Name
# Build the report
$report = [PSCustomObject]@{
    ComputerName   = $computer.Name
    Model          = $computer.Model
    Processor      = $cpuName
    MemoryGB       = $memoryGB
    WindowsVersion = $windowsVersion
    DiskSizeGB     = $diskSizeGB
    FreeSpaceGB    = $freeGB
    TPMVersion     = $tpmVersion
}
$report
# Save the report to a CSV file
$csvPath = "$PSScriptRoot\WarehouseInventory.csv"
$report | Export-Csv -Path $csvPath -Append -NoTypeInformation




