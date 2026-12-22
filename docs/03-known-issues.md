# 3. Known issues

| Issue | Details | Action |
|---|---|---|
| CU28: access violation | Querying `sys.dm_exec_requests` while a database is recovering can cause an access violation (Microsoft-listed known issue for CU28; verify on the KB page) | Do not query it (or use Activity Monitor) until all databases are ONLINE. Search the error log for `dm_exec_requests` afterwards (no result is good) |
| Restart required | Both packages return exit code 3010 | Restart before the next package |
| Feature table shows the old build | The setup summary lists the build *before* the patch ran (for example 16.0.4325.4 in the KB5133578 log) | Confirm with `SERVERPROPERTY('ProductVersion')` after the restart |
| Services during patching | Jobs and CRM services that keep running during the install can fail or retry | Stop CRM/IIS and pause jobs in the window; check job history afterwards |
| Async login failure at restart | `user\async` failed to open `user_MSCRM` while the database started | Expected during the restart; it reconnects by itself |
| Logged error 2706 for msdb | `CommandLog` shows ErrorNumber 2706 with no message for the nightly msdb CHECKDB while SQL Server's log reports it finished without errors | Check with a manual `DBCC CHECKDB (msdb)`; treat as a logging quirk if clean (unverified) |
| Integrity checks | A maintenance job can report success without checking the intended databases | Verify what the job step and the log table show; run a clean full CHECKDB of all user databases as a separate change |
