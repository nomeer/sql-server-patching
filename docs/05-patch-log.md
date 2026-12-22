# 5. Patch log (SERVER, server time)

| Package | Start | End | Result | Exit code | PatchLevel |
|---|---|---|---|---|---|
| CU28 (KB5125472) | 20:20:35 | 20:35:28 | Success, restart required | 3010 | 16.0.4325.4 |
| Security update (KB5133578) | 20:42:50 | 20:50:48 | Success, restart required | 3010 | 16.0.4335.5 |

Machine: Windows Server 2019 Standard (10.0.17763), German, x64, 8 processors, not clustered. Instance MSSQLSERVER, Standard Edition. Rules with failures or warnings: none (both runs).

After the restart (20:53): all 13 databases ONLINE, compatibility levels unchanged (130 CRM and report databases, 100 for the older databases, 160 for model/msdb/tempdb).
