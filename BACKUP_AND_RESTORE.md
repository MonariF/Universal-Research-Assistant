# URIA backup and restoration (Windows)

URIA's source code is stored in GitHub. Your working data is stored locally and is deliberately excluded from Git. This guide lets you move that data safely to another computer.

## What the backup contains

The backup script copies the complete local `data/` folder, which may contain:
- Research project and journal databases.
- Phase 2.3 downloaded/cache data.
- Phase 4 academic opportunity records, saved profile text and archived DOCX application documents.

The backup ZIP can contain personal and unpublished research information. Store it in a private, access-controlled location (for example, an encrypted external drive or a trusted private cloud folder). Do not commit it to GitHub or share it publicly.

## What it does not contain

The script intentionally does not back up `.env`, API keys, Gmail App Passwords, `.streamlit/secrets.toml`, or the Python virtual environment. Recreate secrets privately on the new computer. Never put credentials in the backup ZIP or GitHub.

## Create a backup on the current laptop

1. Close URIA first so its SQLite databases are not being written.
2. Open PowerShell in the URIA project folder.
3. Run:

   ```powershell
   .\scripts\backup_uria_data.ps1
   ```

4. The ZIP is saved by default under `Documents\URIA_Backups`. Copy it to a secure external drive or private cloud storage.

You can specify another backup folder:

```powershell
.\scripts\backup_uria_data.ps1 -BackupFolder "E:\URIA_Backups"
```

## Restore on a new laptop

1. Clone URIA from GitHub and install its Python requirements as described in the main README.
2. Close URIA if it is running.
3. Copy the backup ZIP to the new laptop.
4. Open PowerShell in the cloned URIA project folder and run (replace the path with the actual ZIP path):

   ```powershell
   .\scripts\restore_uria_data.ps1 -BackupZip "E:\URIA_Backups\URIA_data_backup_YYYYMMDD_HHMMSS.zip"
   ```

5. The restore script asks before replacing an existing `data/` folder. If approved, it first moves the existing folder to a timestamped `data_before_restore_*` safety copy.
6. Recreate any required private `.env` or Streamlit secrets on the new laptop, then launch URIA.

## Recommended routine

- Make a backup after substantial research or application work and before software updates.
- Keep at least two copies: one on the laptop and one on a separate secure drive or private cloud location.
- Occasionally test restoration using a separate copy of the project folder.
- Do not rely on GitHub as a backup for your private research data.

## Important

These scripts have been added to the repository but have not been run against your live local URIA data. Test with a copy of your project and a non-critical backup first. Keep the original data folder untouched until you have verified the restored records and documents.
