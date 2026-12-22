# SQL Server 2022 Patching (CU28 and security update)

Runbook and scripts for applying SQL Server 2022 cumulative and security updates on **SERVER** (Dynamics 365 CRM production SQL server).

The upgrade from SQL Server 2016 is a separate repository: `sql-server-2016-to-2022-upgrade`.

## Target and result

| Step | Package | Build |
|---|---|---|
| Start (after upgrade) | SQL Server 2022 RTM | 16.0.1000.6 |
| 1 | Cumulative Update 28 (KB5125472) | 16.0.4325.4 |
| 2 | Security update (KB5133578, CU28 + GDR, December 8, 2026) | 16.0.4335.5 |

Both installs finished with `Erfolgreich, aber Neustart erforderlich` (exit code 3010: success, restart required), with no rule failures or warnings.

## Contents

- [Patch procedure](docs/01-patch-procedure.md)
- [Verification](docs/02-verification.md)
- [Known issues](docs/03-known-issues.md)
- [Rollback](docs/04-rollback.md)
- [Patch log](docs/05-patch-log.md)

## Conventions

- Scripts are read-only unless marked `CAUTION`.
- Do not commit patch binaries, logs or credentials (see `.gitignore`).
- Re-verify build numbers on Microsoft's SQL Server 2022 updates page before each patch run (KB 321185).
