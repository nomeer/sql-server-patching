-- SAFE (read-only). run_status: 1 = succeeded, 0 = failed. Replace <yyyymmdd> with the patch day.
SELECT j.name, h.run_date, h.run_time, h.run_status, LEFT(h.message, 200) AS msg
FROM msdb.dbo.sysjobhistory h
JOIN msdb.dbo.sysjobs j ON j.job_id = h.job_id
WHERE h.step_id = 0 AND h.run_date >= <yyyymmdd>
ORDER BY h.instance_id DESC;
