<#
    Uninstall template for an Intune Win32 app. Use the product code (MSI) or the vendor's silent uninstall command.
#>
# ---- App settings (edit these) ----
$AppName          = 'ExampleApp'
$MsiProductCode   = ''                         # for example '{00000000-0000-0000-0000-000000000000}', or leave empty
$UninstallCommand = ''                         # for example 'C:\Program Files\Example\uninstall.exe'
$UninstallArgs    = '/S'
# -----------------------------------

$logDir = Join-Path $env:ProgramData 'IntuneAppLogs'
if (-not (Test-Path $logDir)) { New-Item -ItemType Directory -Path $logDir -Force | Out-Null }
Start-Transcript -Path (Join-Path $logDir "$AppName-uninstall.log") -Append | Out-Null
try {
    if ($MsiProductCode) {
        $p = Start-Process msiexec.exe -ArgumentList "/x $MsiProductCode /qn /norestart" -Wait -PassThru
    } elseif ($UninstallCommand -and (Test-Path $UninstallCommand)) {
        $p = Start-Process -FilePath $UninstallCommand -ArgumentList $UninstallArgs -Wait -PassThru
    } else { throw 'Set $MsiProductCode or $UninstallCommand first.' }
    Stop-Transcript | Out-Null
    exit $p.ExitCode
} catch { Write-Error $_; Stop-Transcript | Out-Null; exit 1 }
