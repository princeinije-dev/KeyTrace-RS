# uninstall.ps1
# Removes the keydemo keylogger:
#   1. Deletes the HKCU Run key entry (autostart)
#   2. Stops the running keydemo process
#   3. Deletes %APPDATA%\keydemo\ (installed exe + logs)
#
# Run from the project root:
#   powershell -ExecutionPolicy Bypass -File .\uninstall.ps1

$ErrorActionPreference = "SilentlyContinue"

Write-Host "Stopping keydemo process..."
Get-Process keydemo | Stop-Process -Force

Write-Host "Removing autostart entry..."
$runKey = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run"
Remove-ItemProperty -Path $runKey -Name "keydemo"

Write-Host "Deleting installed copy and logs..."
$destDir = Join-Path $env:APPDATA "keydemo"
if (Test-Path $destDir) {
    Remove-Item $destDir -Recurse -Force
    Write-Host "  Deleted $destDir"
} else {
    Write-Host "  $destDir not found (already removed)"
}

Write-Host ""
Write-Host "Verification:"
$proc = Get-Process keydemo -ErrorAction SilentlyContinue
if ($proc) {
    Write-Host "  [WARN] keydemo process still running (PID $($proc.Id))"
} else {
    Write-Host "  [OK] keydemo process not running"
}

$runVal = Get-ItemProperty -Path $runKey -Name "keydemo" -ErrorAction SilentlyContinue
if ($runVal) {
    Write-Host "  [WARN] Run key entry still present"
} else {
    Write-Host "  [OK] Run key entry removed"
}

if (Test-Path $destDir) {
    Write-Host "  [WARN] $destDir still exists"
} else {
    Write-Host "  [OK] $destDir deleted"
}

Write-Host ""
Write-Host "Uninstall complete. Reboot to confirm keydemo does not return."
Write-Host "Build artifact (target\release\keydemo.exe) is NOT removed — delete manually if desired:"
Write-Host "  Remove-Item .\target\release\keydemo.exe"