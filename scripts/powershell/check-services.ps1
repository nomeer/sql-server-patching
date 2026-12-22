# SAFE (read-only): SQL services after patching.
Get-Service MSSQLSERVER, SQLSERVERAGENT, SQLBrowser, MSSQLFDLauncher, MSSQLServerOLAPService, SQLWriter, SQLServerReportingServices -ErrorAction SilentlyContinue |
  Select-Object Name, Status, StartType

# CAUTION: stops a service and changes its startup type. Only to restore Analysis Services to its original state.
# Stop-Service MSSQLServerOLAPService
# Set-Service MSSQLServerOLAPService -StartupType Manual
