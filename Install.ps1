<#
    Install template for an Intune Win32 app. Edit the three variables in the "App settings" block.
    Runs as SYSTEM when the Intune install behavior is set to "System".
#>
# ---- App settings (edit these) ----
$AppName   = 'ExampleApp'
$Installer = 'setup.exe'             # file shipped next to this script
$Arguments = '/S'                    # silent switch for your installer
# -----------------------------------

$logDir = Join-Path $env:ProgramData 'IntuneAppLogs'
if (-not (Test-Path $logDir)) { New-Item -ItemType Directory -Path $logDir -Force | Out-Null }
$log = Join-Path $logDir "$AppName-install.log"
Start-Transcript -Path $log -Append | Out-Null
try {
    $path = Join-Path $PSScriptRoot $Installer
    if (-not (Test-Path $path)) { throw "Installer not found: $path" }
    Write-Output "Installing $AppName"
    if ($path -like '*.msi') {
        $p = Start-Process msiexec.exe -ArgumentList "/i `"$path`" /qn /norestart $Arguments" -Wait -PassThru
    } else {
        $p = Start-Process -FilePath $path -ArgumentList $Arguments -Wait -PassThru
    }
    Write-Output "Exit code: $($p.ExitCode)"
    Stop-Transcript | Out-Null
    exit $p.ExitCode
} catch {
    Write-Error $_
    Stop-Transcript | Out-Null
    exit 1
}
