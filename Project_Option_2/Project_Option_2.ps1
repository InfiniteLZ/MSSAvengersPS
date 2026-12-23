#create a variable for the path to the csv file
$csvPath = "C:\Users\macde\OneDrive\Desktop\MSSA Background\MSSAvengersPS\Project_Option_2\NewEmployeesError.csv"
$csvData = Import-Csv -Path $csvPath
#confirm the all required columns are present in the CSV file
$csvdata | Where-Object {$_.PSObject.Properties.Value -contains ''} | Format-Table | Out-String | Write-Host -ForegroundColor Red 