# Script made by Austin Hawkins

# Part A: System inventory
# Need to get the correct CIM objects for the report below:
$os = Get-CimInstance -ClassName CIM_OperatingSystem
$cs = Get-CimInstance -ClassName CIM_ComputerSystem
$proc = Get-CimInstance -ClassName CIM_Processor

# In the report, use what is above to write out what is needed.
$ComputerReport = [PSCustomObject]@{
    ComputerName = $os.CSName
    OSName = $os.Caption
    TotalMem = "$($cs.TotalPhysicalMemory / 1GB) GB"
    AvailMem = "$($os.FreePhysicalMemory / 1MB) GB"
    Uptime = "$(((Get-Date) - $os.LastBootUpTime).Days) Day(s)"
    ProcName = $proc.Name
    ProcCoreCount = "$($proc.NumberOfCores) Core(s)"
}
$ComputerReport

# Part B: Disk analysis
$drives = Get-Volume | Where-Object DriveType -eq 'Fixed' | 
    Select-Object DriveLetter, Size, SizeRemaining, 
    @{Name='PercentFree'; Expression={$_.SizeRemaining / $_.Size * 100}}
 
$drives | Select-Object *, @{Name='Status'; 
    Expression={ 
        if ($_.PercentFree -gt 25) {'Healthy'} 
        elseif ($_.PercentFree -ge 10) {'Warning'} 
        else {'Critical'} }}


# Part C: Service monitoring
Get-Service -Name 'wuauserv','eventLog','w32time','mpssvc' | 
    Select-Object Name, Status

# Part D: Process monitoring