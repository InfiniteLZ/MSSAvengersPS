class Employee {
    Employee([string]$FirstName, [string]$LastName, [int]$Iterator){
        
        $this.FirstName = $FirstName
        $this.LastName = $LastName
        $this.Iterator = $Iterator
        
        if ($this.Iterator -eq 0){
            $this.Username = $this.FirstName[0] + $this.LastName
        }
        else{
            $this.Username = $this.FirstName[0] + $this.LastName + $iterator
        }

    }
    [string] $FirstName
    [string] $LastName
    [int] $Iterator
    [string] $Department
    [string] $JobTitle
    [string] $Office
    [string] $Manager
    
    [string] $Username
}

class Department{
    $Employees = [System.Collections.Generic.List[Employee]]::new()
}

class Warehouse{
    Warehouse([string]$Office){

    }
    $Employees = [System.Collections.Generic.List[Employee]]::new()
}

class Office{

}

class Business{
      
}