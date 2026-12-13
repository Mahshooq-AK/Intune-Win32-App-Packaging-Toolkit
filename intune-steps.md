# Deploying a Win32 app with Intune: step by step

1. **Prepare the source folder.** Put the installer and a copy of `Install.ps1` and `Uninstall.ps1` from this repo in one folder. Edit the settings block in each script.
2. **Build the package.** Run `New-IntuneWinPackage.ps1` (see the README).
3. **Add the app.** Intune admin center, Apps, Windows, Add, choose Windows app (Win32), then select the `.intunewin` file.
4. **Program tab.**
   - Install command: `powershell.exe -ExecutionPolicy Bypass -File .\Install.ps1`
   - Uninstall command: `powershell.exe -ExecutionPolicy Bypass -File .\Uninstall.ps1`
   - Install behavior: System
   - Device restart behavior: set to match the installer (usually "No specific action")
5. **Requirements tab.** Choose the architecture and minimum Windows version.
6. **Detection rules.** Use a custom script with `Detect.ps1`, or a file or registry rule. The app counts as installed only when detection succeeds.
7. **Assignments.** Start with a pilot group as Required or Available, check the results, then widen the scope.
8. **Verify on a device.** Check `C:\ProgramData\IntuneAppLogs\` for the transcript and the Intune Management Extension log in `C:\ProgramData\Microsoft\IntuneManagementExtension\Logs\`.

## Tips
- Test the scripts locally as SYSTEM before uploading, for example with Sysinternals PsExec (`psexec -s -i powershell.exe`).
- Keep one app per package, and put the version in the app name.
- Never put passwords, license keys or tenant IDs in the scripts. Use Intune settings or a secure store instead.
