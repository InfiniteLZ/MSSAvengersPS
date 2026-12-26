# MSSAvengersPS

PowerShell labs and team projects from our Microsoft Software & Systems Academy (MSSA) cohort.

We're learning Windows Server and cloud administration, and this is where we practice automating it: setting up servers, managing Active Directory, checking system health and producing reports. We build in small teams, review each other's work through pull requests, and keep everything here so the whole cohort can learn from it.

## What's inside

| Folder | Contents |
|---|---|
| [`PowerShell_Class_Project`](PowerShell_Class_Project) | Team projects. Each team has its own folder, with one folder per project option |
| [`Labs`](Labs) | Course labs, grouped by module |

Browse the folders to see the current work. Teams often solve the same problem in different ways, so it's worth comparing them.

## Running a script

**Read a script before you run it.** Many of these are written for lab virtual machines. They can change network settings, create user accounts, join a domain or restart the computer, so don't run them on your own PC or a work network unless you know what they do.

You need Windows with PowerShell 5.1 or later. Some scripts also need administrator rights, the Active Directory module or the `Contoso.com` lab domain.

```powershell
git clone https://github.com/InfiniteLZ/MSSAvengersPS.git
cd MSSAvengersPS
```

Then go to the script's own folder before you run it, because some scripts look for their data files there:

```powershell
cd <folder>
.\<script>.ps1
```

If Windows blocks the script, allow scripts for the current window only:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned
```

## Contributing

1. Create a branch for your change.
2. Put your work in the right place:
   - Labs: `Labs/Mod<number>/Lab<number>.ps1`
   - Projects: `PowerShell_Class_Project/Team_<number>/<project name>/`
3. Start each script with a comment that says what it does, who wrote it and what it needs to run.
4. Open a pull request and ask a teammate to review it.

If a project needs more explanation, add a `README.md` to its own folder. Use made-up names and data, and never commit real passwords or personal information, because this repo is public.
