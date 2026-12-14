# Read-only Windows build prerequisite check
# Run from the repository root in PowerShell. No system changes are made.
$ErrorActionPreference = "SilentlyContinue"
Write-Host "=== Inveni Browser: Windows build host check ===" -ForegroundColor Cyan
$os = Get-CimInstance Win32_OperatingSystem
$computer = Get-CimInstance Win32_ComputerSystem
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
Write-Host ("OS: {0} (version {1}, build {2})" -f $os.Caption, $os.Version, $os.BuildNumber)
Write-Host ("Architecture: {0}" -f $os.OSArchitecture)
Write-Host ("CPU: {0}" -f $cpu.Name)
$ramGb = [math]::Round($computer.TotalPhysicalMemory / 1GB, 1)
Write-Host ("Installed RAM: {0} GB" -f $ramGb)
Write-Host "`n=== Fixed drives ===" -ForegroundColor Cyan
$drives = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"
foreach ($drive in $drives) {
  $freeGb = [math]::Round($drive.FreeSpace / 1GB, 1)
  $sizeGb = [math]::Round($drive.Size / 1GB, 1)
  Write-Host ("{0}  File system: {1}  Free: {2} GB / {3} GB" -f $drive.DeviceID, $drive.FileSystem, $freeGb, $sizeGb)
}
Write-Host "`n=== Visual Studio detection ===" -ForegroundColor Cyan
$vswhere = Join-Path ${env:ProgramFiles(x86)} "Microsoft Visual Studio\Installer\vswhere.exe"
if (Test-Path $vswhere) {
  & $vswhere -latest -products "*" -property installationVersion
  & $vswhere -latest -products "*" -property installationPath
} else { Write-Host "vswhere.exe not found; Visual Studio may not be installed." }
Write-Host "`n=== Preliminary notes ===" -ForegroundColor Cyan
if ($ramGb -lt 8) { Write-Warning "RAM is below Chromium current documented 8 GB minimum." }
elseif ($ramGb -le 16) { Write-Warning "More than 16 GB RAM is recommended for Chromium builds." }
else { Write-Host "RAM meets the currently documented recommendation threshold." -ForegroundColor Green }
Write-Host "Compare this report with docs/WINDOWS-DEV-SETUP.md; upstream requirements can change."