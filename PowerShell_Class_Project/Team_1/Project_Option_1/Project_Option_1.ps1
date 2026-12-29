# Script made by Austin Hawkins / Derrik Haseltine / Ana Hernandez / Jazzriana Martin /Franck Djeumi
#
# Shows a system inventory, disk health and key service status,
# then saves the inventory, disk and full service list as CSV files in C:\Reports.

# Part A: System inventory
# CIM objects hold details about the operating system, the computer and its processor
$os = Get-CimInstance -ClassName CIM_OperatingSystem
$cs = Get-CimInstance -ClassName CIM_ComputerSystem
$proc = Get-CimInstance -ClassName CIM_Processor

# Pick out only the details the report needs
$ComputerReport = [PSCustomObject]@{
    ComputerName = $os.CSName
    OSName = $os.Caption
    OSVersion = $os.Version
    # TotalPhysicalMemory is in bytes, so divide by 1GB
    TotalMem = "$([math]::Round($cs.TotalPhysicalMemory / 1GB, 2)) GB"
    # FreePhysicalMemory is in kilobytes, so dividing by 1MB (1024 * 1024) gives GB
    AvailMem = "$([math]::Round($os.FreePhysicalMemory / 1MB, 2)) GB"
    Uptime = "$(((Get-Date) - $os.LastBootUpTime).Days) Day(s)"
    ProcName = $proc.Name
    ProcCoreCount = "$($proc.NumberOfCores) Core(s)"
}
$ComputerReport | Format-List

# Part B: Disk analysis
# Get the fixed drives only (no USB or DVD drives) and work out how much space is free
$drives = Get-Volume | Where-Object DriveType -eq 'Fixed' |
    Select-Object DriveLetter, Size, SizeRemaining,
    @{Name='PercentFree'; Expression={[math]::Round($_.SizeRemaining / $_.Size * 100, 2)}}

# Add a status: over 25% free is Healthy, 10-25% is Warning, under 10% is Critical
# Saving the result back to $drives puts the status in the CSV file as well
$drives = $drives | Select-Object *, @{Name='Status';
    Expression={
        if ($_.PercentFree -gt 25) {'Healthy'}
        elseif ($_.PercentFree -ge 10) {'Warning'}
        else {'Critical'} }}
$drives | Format-Table

# Part C: Service monitoring
# Windows Update, Event Log, Windows Time and Windows Firewall
Get-Service -Name 'wuauserv','eventLog','w32time','mpssvc' |
    Select-Object Name, Status |
    Format-Table

# Part D: Report export
# The date and time go in each file name so a new run never overwrites an old report
$Timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$ReportDir = "C:\Reports"

# Create the report folder if it doesn't exist yet
if (-not (Test-Path -Path $ReportDir -PathType Container)) {
    New-Item -Path $ReportDir -ItemType Directory | Out-Null
}

$ComputerReport |
    Export-Csv -Path "$ReportDir\SystemInventory_$Timestamp.csv" -NoTypeInformation -Encoding UTF8

$drives |
    Export-Csv -Path "$ReportDir\PhysicalDiskInventory_$Timestamp.csv" -NoTypeInformation -Encoding UTF8

# Every service on the computer, not just the four shown in Part C
Get-CimInstance -ClassName Win32_Service |
    Select-Object Name, DisplayName, State, StartMode, StartName, PathName, Description |
    Export-Csv -Path "$ReportDir\ServiceInformation_$Timestamp.csv" -NoTypeInformation -Encoding UTF8
