---
name: windows-local-ops
description: "Use to change a setting, shortcut, script or service on the user's Windows computer."
---

# Local operations on Windows

1. Read first: the current state of the file, process or service.
2. Describe what changes and why. Wait for a yes before changing the system or starting or ending a process. Never touch what the user did not name.
3. Protected folder or blocked command: do not work around it. Hand over a PowerShell script for the user to run.
4. Script: dated backup first, safe to run more than once, deletes nothing, clear error message.
5. JSON: validate with ConvertFrom-Json after writing. If it fails, restore the backup.
6. Test the real effect: process running, shortcut firing, app reading the new setting. A saved file does not prove that it works.
7. Large download (installer, model, repository): confirm first.
8. Failure: show the real error and stop. Without a test, say "not verified".
9. A global AutoHotkey shortcut can break native functions (F2 stops renaming in Explorer and editing cells in Excel). Limit it to a window, for example `#HotIf WinActive("ahk_exe chrome.exe")`, warn about the side effect and test inside and outside that window.

## Script template with backup and rollback
```powershell
param([Parameter(Mandatory)][string]$Path)
$ErrorActionPreference = 'Stop'

$backup = "$Path.bak-$(Get-Date -Format yyyy-MM-dd-HHmmss)"
Copy-Item -LiteralPath $Path -Destination $backup

try {
    $cfg = Get-Content -LiteralPath $Path -Raw -Encoding UTF8 | ConvertFrom-Json

    # Change $cfg here

    $json = $cfg | ConvertTo-Json -Depth 20
    [IO.File]::WriteAllText((Resolve-Path -LiteralPath $Path).ProviderPath, $json, (New-Object Text.UTF8Encoding $false))
    Get-Content -LiteralPath $Path -Raw -Encoding UTF8 | ConvertFrom-Json | Out-Null
    Write-Host "Done. Backup: $backup"
} catch {
    Copy-Item -LiteralPath $backup -Destination $Path -Force
    Write-Host "Error: $($_.Exception.Message). Original file restored."
    exit 1
}
```
