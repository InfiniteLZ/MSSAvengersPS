class Employee {
    # Constructor
    Employee([string]$FirstName, [string]$LastName) {
        $this.FirstName = $FirstName
        $this.LastName = $LastName
        $this.Username = $this.FirstName[0] + $this.LastName.Substring(0, 4)
    }
    
    #Member Variables
    [string] $FirstName
    [string] $LastName
    [string] $Username

    [string] $Department
    [string] $JobTitle
    [string] $Office
    [string] $Manager
    
}

class Department {
    # Constructor - Adding appropriate tags and creating new employees 
    Department([string]$DepartmentName, $EmployeeCount, $JobTitle) {
        $this.DepartmentName = $DepartmentName
        $this.JobTitle = $JobTitle
        for ($i = 0; $i -lt $EmployeeCount; $i++) {
            $this.AddEmployee()
        }
    }
    
    # Member Variables
    $EmployeeList = [System.Collections.Generic.List[Employee]]::new()
    [string] $DepartmentName
    [string] $Manager
    [string] $JobTitle
                                        
    # Member Methods

    # To make a new employee, We need to have a manager. The first employee made is the manager. Add appropriate tags to the employees
    [void] AddEmployee() {
        [Employee] $NewEmployee = [Employee]::new((Get-Content "$PSScriptRoot\..\Names\FirstNames.txt" | Get-Random),
            (Get-Content "$PSScriptRoot\..\Names\LastNames.txt" | Get-Random))
        
        # Ensure there are no duplicates
        [int] $Count = 0
        $NewEmployee.Username = (-join $this.DepartmentName[0, -1] -replace "\s", "") + '.' + $NewEmployee.Username
        if ($this.EmployeeList.Username -contains $NewEmployee.Username ) {
            [string] $TempUsername = $NewEmployee.Username
            while ($this.EmployeeList.Username -contains $TempUsername) {
                $TempUsername = $NewEmployee.Username
                $Count += 1
                $TempUsername += $Count
            }
            $NewEmployee.Username = $TempUsername
        }
        
        $NewEmployee.JobTitle = $this.JobTitle
        
        # Make sure the first employee created is the manager
        if ($this.EmployeeList.Count -eq 0) {
            $NewEmployee.JobTitle += " Manager"
            $this.Manager = $NewEmployee.Username
        }
        else {
            $NewEmployee.Manager = $this.Manager
        }
        
        $NewEmployee.Department = $this.DepartmentName
        $this.EmployeeList.add($NewEmployee)
    }
}