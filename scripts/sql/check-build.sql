-- SAFE (read-only): current build and patch level
SELECT SERVERPROPERTY('ProductVersion')     AS build,
       SERVERPROPERTY('ProductLevel')       AS level,
       SERVERPROPERTY('ProductUpdateLevel') AS update_level,
       SERVERPROPERTY('Edition')            AS edition;
-- Expected: 16.0.4325.4 after CU28; 16.0.4335.5 after KB5133578.
