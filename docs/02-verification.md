# 2. Verification

Run after each patch and restart.

1. **Build:** `scripts/sql/check-build.sql`. Expect 16.0.4325.4 after CU28 and 16.0.4335.5 after the security update.
2. **Databases:** all ONLINE; compatibility levels unchanged (`scripts/sql/check-databases.sql`).
3. **Error log:** `scripts/sql/error-log-review.sql`. Look for real errors; the informational CHECKDB lines contain the word "error" but are not errors. Look for "Recovery completed" lines for every database.
4. **Services:** `scripts/powershell/check-services.ps1`.
5. **Jobs:** `scripts/sql/job-history-check.sql`. Check for failures or runs interrupted by the restart.
6. **Application:** CRM async login (`user\async`) connects; smoke test; a report through CRM.

If a database stays in RECOVERING, wait and watch the error log. Do not query `sys.dm_exec_requests` or open Activity Monitor during recovery (see known issues).
