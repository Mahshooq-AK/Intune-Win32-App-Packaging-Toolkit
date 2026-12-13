<#
.SYNOPSIS
    Wraps Microsoft's IntuneWinAppUtil.exe to build a .intunewin package for a Win32 app.
.DESCRIPTION
    Validates the inputs, then packages the source folder. It does not download anything and
    does not sign in to Intune or Microsoft Graph, so no credentials or tenant data are used.
    Download IntuneWinAppUtil.exe yourself from Microsoft's official GitHub repository
    (microsoft/Microsoft-Win32-Content-Prep-Tool) and pass its path with -ToolPath.
.EXAMPLE
    .\New-IntuneWinPackage.ps1 -SourceFolder .\source\7zip -SetupFile Install.ps1 -OutputFolder .\output -ToolPath C:\Tools\IntuneWinAppUtil.exe
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateScript({ Test-Path $_ -PathType Container })][string]$SourceFolder,
    [Parameter(Mandatory)][string]$SetupFile,
    [Parameter(Mandatory)][string]$OutputFolder,
    [Parameter(Mandatory)][ValidateScript({ Test-Path $_ -PathType Leaf })][string]$ToolPath
)

$ErrorActionPreference = 'Stop'
$setupFull = Join-Path $SourceFolder $SetupFile
if (-not (Test-Path $setupFull)) { throw "Setup file '$SetupFile' was not found in '$SourceFolder'." }
if (-not (Test-Path $OutputFolder)) { New-Item -ItemType Directory -Path $OutputFolder | Out-Null }

$sig = Get-AuthenticodeSignature -FilePath $ToolPath
if ($sig.Status -ne 'Valid') { Write-Warning "IntuneWinAppUtil.exe signature status is '$($sig.Status)'. Make sure you downloaded it from Microsoft." }

& $ToolPath -c $SourceFolder -s $SetupFile -o $OutputFolder -q
if ($LASTEXITCODE -ne 0) { throw "IntuneWinAppUtil.exe failed with exit code $LASTEXITCODE." }

$pkg = Get-ChildItem $OutputFolder -Filter '*.intunewin' | Sort-Object LastWriteTime -Descending | Select-Object -First 1
Write-Output "Package created: $($pkg.FullName) ($([math]::Round($pkg.Length / 1MB, 1)) MB)"
Write-Output 'Next: upload it in Intune admin center > Apps > Windows > Add > Windows app (Win32). See intune-steps.md.'
