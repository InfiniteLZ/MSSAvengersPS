class Employee {
    Employee([string]$FirstName, [string]$LastName) {
        $this.FirstName = $FirstName
        $this.LastName = $LastName
        $this.Username = $this.FirstName[0] + $this.LastName
    }
    [string] $FirstName
    [string] $LastName
    [string] $Username

    [string] $Department
    [string] $JobTitle
    [string] $Office
    [string] $Manager
    
}

class Department {
    Department([string]$DepartmentName, $EmployeeCount, $JobTitle) {
        $this.DepartmentName = $DepartmentName
        $this.DepartmentAbbreviation = -join $DepartmentName[0, -2, -1] -replace '\s','' 
        $this.JobTitle = $JobTitle
        for ($i = 0; $i -lt $EmployeeCount; $i++) {
            $this.AddEmployee()
        }
    }
    $EmployeeList = [System.Collections.Generic.List[Employee]]::new()
    [string] $DepartmentName
    [string] $DepartmentAbbreviation
    [string] $Manager
    [string] $JobTitle
                                        
    [void] AddEmployee() {
        $NewEmployee = [Employee]::new((Get-Content "$PSScriptRoot\..\Names\FirstNames.txt" | Get-Random),
            (Get-Content "$PSScriptRoot\..\Names\LastNames.txt" | Get-Random))
        
        $Count = 0
        while ($this.EmployeeList.Username -contains$NewEmployee.Username) {
            $Count += 1
        }
        if ($Count -gt 0){
            $NewEmployee.Username += $Count
        }
        $NewEmployee.Username += '.' + $this.DepartmentAbbreviation
        $NewEmployee.JobTitle = $this.JobTitle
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