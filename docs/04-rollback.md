# 4. Rollback

- Preferred: revert the VM snapshot (SQL and CRM servers together).
- Uninstalling a patch is possible from Installed Updates but a snapshot revert is cleaner.
- Do not retry a failed patch blindly. Read the Summary log under `C:\Program Files\Microsoft SQL Server\160\Setup Bootstrap\Log\<timestamp>` and note the error.
- After a revert: check domain trust, build number and database state.
- Reverting loses data written after the snapshot; define a point of no return.
