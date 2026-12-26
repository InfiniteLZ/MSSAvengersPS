# Project Option 1: System health report

Shows a system inventory, disk health and key service status, then saves the reports as CSV files.

## Example output

The values here are examples.

```
ComputerName  : EXAMPLE-PC
OSName        : Microsoft Windows 11 Pro
TotalMem      : 15.87 GB
AvailMem      : 8.7 GB
Uptime        : 3 Day(s)
ProcName      : Example CPU
ProcCoreCount : 8 Core(s)
```

Each run saves three files in `C:\Reports`, with the date and time in the name so older reports are kept:

- `SystemInventory_<date>_<time>.csv`
- `PhysicalDiskInventory_<date>_<time>.csv`
- `ServiceInformation_<date>_<time>.csv`

Disk status: more than 25% free is **Healthy**, 10-25% is **Warning**, and less than 10% is **Critical**.

## Who did what

| Part | Original author |
|---|---|
| Part A: system inventory | Austin Hawkins |
| Part B: disk analysis | Ana Hernandez |
| Part C: service monitoring | Derrik Haseltine |
| Part D: report export | franckygaelo |
