<#
    Custom detection script for Intune. Intune treats the app as installed when this script
    writes something to standard output AND exits with code 0.
    Edit the file path and the minimum version.
#>
$FilePath   = "$env:ProgramFiles\ExampleApp\example.exe"
$MinVersion = [version]'1.0.0'

if (Test-Path $FilePath) {
    $v = [version](Get-Item $FilePath).VersionInfo.FileVersion
    if ($v -ge $MinVersion) {
        Write-Output "Detected version $v"
        exit 0
    }
}
exit 1
