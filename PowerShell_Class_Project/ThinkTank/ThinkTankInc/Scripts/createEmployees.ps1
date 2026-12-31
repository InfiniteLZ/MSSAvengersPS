class Employee {
    # Constructor
    Employee([string]$FirstName, [string]$LastName) {
        $this.FirstName = $FirstName
        $this.LastName = $LastName
        $this.Username = $this.FirstName[0] + $this.LastName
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
        $this.DepartmentAbbreviation = -join $DepartmentName[0, -2, -1] -replace '\s', '' 
        $this.JobTitle = $JobTitle
        for ($i = 0; $i -lt $EmployeeCount; $i++) {
            $this.AddEmployee()
        }
    }
    
    # Member Variables
    $EmployeeList = [System.Collections.Generic.List[Employee]]::new()
    [string] $DepartmentName
    [string] $DepartmentAbbreviation
    [string] $Manager
    [string] $JobTitle
                                        
    # Member Methods

    # To make a new employee, We need to have a manager. The first employee made is the manager. Add appropriate tags to the employees
    [void] AddEmployee() {
        $NewEmployee = [Employee]::new((Get-Content "$PSScriptRoot\..\Names\FirstNames.txt" | Get-Random),
            (Get-Content "$PSScriptRoot\..\Names\LastNames.txt" | Get-Random))
        
        $Count = 0
        
        # Ensure there are no duplicates
        while ($this.EmployeeList.Username -contains $NewEmployee.Username) {
            $Count += 1
        }
        if ($Count -gt 0) {
            $NewEmployee.Username += $Count
        }
        $NewEmployee.Username += '.' + $this.DepartmentAbbreviation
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