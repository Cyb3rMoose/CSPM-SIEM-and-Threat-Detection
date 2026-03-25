SELECT sourceIPAddress, COUNT(*) as attempts
FROM cloudtrail_logs
GROUP BY sourceIPAddress
ORDER BY attempts DESC;
