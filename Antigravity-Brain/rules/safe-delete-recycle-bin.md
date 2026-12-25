---
trigger: always_on
---

# Safe Delete (Send to Recycle Bin)

- When asked to delete files or folders on Windows, **NEVER permanently delete** using `Remove-Item -Force`, `rm`, or `del` (unless explicitly instructed to "permanently delete / bypass Recycle Bin").
- **Always move files or folders to the Recycle Bin** using PowerShell with `Microsoft.VisualBasic`:
  - File:
    ```powershell
    Add-Type -AssemblyName Microsoft.VisualBasic
    [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteFile($path, 'OnlyErrorDialogs', 'SendToRecycleBin')
    ```
  - Folder:
    ```powershell
    Add-Type -AssemblyName Microsoft.VisualBasic
    [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteDirectory($path, 'OnlyErrorDialogs', 'SendToRecycleBin')
    ```
