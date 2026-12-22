# 1. Patch procedure

## Before
- [ ] Snapshot or verified backups in place; change approved; window agreed.
- [ ] No pending restart (`scripts/powershell/check-pending-restart.ps1`).
- [ ] Current build recorded (`scripts/sql/check-build.sql`).
- [ ] Packages copied to a local folder on the server, from Microsoft: `SQLServer2022-KB5125472-x64.exe` (CU28) and the KB5133578 installer. Verify the signatures (`Get-AuthenticodeSignature`).
- [ ] CRM services stopped where agreed, so connections do not interrupt the install.

## Step 1: CU28 (KB5125472)
1. Run the package as administrator (GUI, or the quiet form below).
2. Accept the licence terms; keep all instance features selected (Database Engine, Full-Text, Analysis Services).
3. Close programs named on the *files in use* page.
4. Result expected: success with exit code 3010 (restart required). **Restart the server.**
5. Check the build: 16.0.4325.4 (`scripts/sql/check-build.sql`) and the SQL error log.

Quiet form (verify the switches with the package's `/?` first):
```
SQLServer2022-KB5125472-x64.exe /quiet /IAcceptSQLServerLicenseTerms /Action=Patch /AllInstances
```

## Step 2: Security update KB5133578
1. Only after the restart and the checks above.
2. Run the package the same way. Result expected: exit code 3010. **Restart the server.**
3. Check the build: **16.0.4335.5**.

## After
- [ ] Verification (see `02-verification.md`).
- [ ] Services as before: Database Engine, SQL Agent, Browser, Full-Text launcher running; Analysis Services in its original state.
- [ ] Record start and end times of each install and restart for the downtime record.

## Timing from the production run (server time)
- CU28: 20:20 to 20:35 (instance part 20:23 to 20:28).
- KB5133578: 20:42 to 20:50 (instance part 20:44 to 20:48).
- First start after the restart: 20:53. Recovery of each database took 2 to 4 seconds; `user_MSCRM` redo about 4 seconds.
