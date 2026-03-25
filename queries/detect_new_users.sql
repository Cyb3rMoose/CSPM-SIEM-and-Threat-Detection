-- Detection Query: New IAM User Creation
-- Purpose: Identifies unauthorised or suspicious IAM user creation events
-- Severity: High
-- MITRE ATT&CK: T1136 - Create Account

SELECT
    eventtime,
    eventname,
    sourceipaddress,
    awsregion,
    eventsource,
    useragent,
    recipientaccountid
FROM cloudtrail_logs
WHERE eventname = 'CreateUser'
ORDER BY eventtime DESC;