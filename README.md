# MSSAvengersPS

PowerShell scripts written by our Microsoft Software & Systems Academy (MSSA) cohort to practice automating Windows administration.

## Scripts

| Script | What it does |
|---|---|
| `PowerShell_Class_Project/Project_Option_1/Project_Option_1.ps1` | Reports system inventory, disk health and key service status, then saves the reports as CSV files |
| `PowerShell_Class_Project/Project_Option_2/Project_Option_2.ps1` | Checks a new-employee CSV and shows any record with missing data in red |
| `Labs/Mod1_Lab1/Mod1_Lab1.ps1` | Lab setup: static IP, OpenSSH server, and joining a server to the domain |

## How to run

You need Windows with PowerShell 5.1 or later.

```powershell
git clone https://github.com/InfiniteLZ/MSSAvengersPS.git
cd MSSAvengersPS
.\PowerShell_Class_Project\Project_Option_1\Project_Option_1.ps1
.\PowerShell_Class_Project\Project_Option_2\Project_Option_2.ps1
```

If Windows blocks the scripts, allow them for the current window only:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned
```

> **Don't run `Mod1_Lab1.ps1` on your own PC.** It changes network settings, joins the `Contoso.com` lab domain and restarts the computer. It's only for the lab virtual machine.

## Adding a lab

Each lab gets its own folder in `Labs`, named after its module and lab number. The script inside has the same name:

```
Labs/
└── Mod1_Lab1/
    └── Mod1_Lab1.ps1
```

For example, Module 2, Lab 1 goes in `Labs/Mod2_Lab1/Mod2_Lab1.ps1`. Add a row for it to the Scripts table above.

## Example output

`Project_Option_1.ps1`, with example values:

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
| Option 1, Part A: system inventory | Austin Hawkins |
| Option 1, Part B: disk analysis | Ana Hernandez |
| Option 1, Part C: service monitoring | Derrik Haseltine |
| Option 1, Part D: report export | franckygaelo |
| Option 2: missing data check | Mac Chambers |
| Module 1 lab script | Austin Hawkins |

The employee names in the sample CSV are made up.
