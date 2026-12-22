-- SAFE (read-only). Informational CHECKDB lines contain the word 'error' but are not errors.
EXEC xp_readerrorlog 0, 1, N'error';
EXEC xp_readerrorlog 0, 1, N'dm_exec_requests';   -- CU28 known issue; no rows is good
EXEC xp_readerrorlog 0, 1, N'Recovery completed'; -- expect one line per database
EXEC xp_readerrorlog 0, 1, N'Login failed';
