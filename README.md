# Intune Win32 App Packaging Toolkit

> **New to this?** Read the [step-by-step PDF guide](Intune-Win32-App-Packaging-Toolkit-Guide.pdf). It is written for beginners.

Templates and a small helper for packaging and deploying Windows apps through Microsoft Intune.

## What is inside
| Path | Purpose |
| :--- | :--- |
| `New-IntuneWinPackage.ps1` | Validates inputs and runs Microsoft's IntuneWinAppUtil.exe to build the `.intunewin` file |
| `Install.ps1` | Silent install with logging and exit code handling |
| `Uninstall.ps1` | Uninstall by MSI product code or vendor command |
| `Detect.ps1` | Custom detection script (file and version check) |
| `intune-steps.md` | Step-by-step guide for the Intune admin center |

## Safe by design
- The toolkit never signs in to Intune or Microsoft Graph, so it holds no tenant IDs, secrets or tokens.
- IntuneWinAppUtil.exe is not bundled. Download it from Microsoft's official repository and pass its path.
- `.intunewin` files and source folders are git-ignored.

## Quick start
```powershell
.\New-IntuneWinPackage.ps1 -SourceFolder .\source\MyApp -SetupFile Install.ps1 `
    -OutputFolder .\output -ToolPath C:\Tools\IntuneWinAppUtil.exe
```
Then follow [intune-steps.md](intune-steps.md).

## License
MIT
