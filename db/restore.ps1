# restore.ps1
param(
    [string]$BackupFile = "C:\backup\FashionShop.bak",
    [string]$DataPath = "C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\DATA"
)

Write-Host "Starting restore..."

Import-Module SqlServer

# Connect to local SQL Server
$server = New-Object Microsoft.SqlServer.Management.Smo.Server "(local)\MSSQLSERVER"

# Set database restore options
$restore = New-Object Microsoft.SqlServer.Management.Smo.Restore
$restore.Action = "Database"
$restore.Database = "FashionShop"
$restore.Devices.AddDevice($BackupFile, "File")
$restore.ReplaceDatabase = $true
$restore.RelocateFiles.Add((New-Object Microsoft.SqlServer.Management.Smo.RelocateFile("FashionShop_Data", "$DataPath\FashionShop.mdf")))
$restore.RelocateFiles.Add((New-Object Microsoft.SqlServer.Management.Smo.RelocateFile("FashionShop_Log", "$DataPath\FashionShop.ldf")))

# Execute restore
$restore.SqlRestore($server)

Write-Host "Restore completed."
