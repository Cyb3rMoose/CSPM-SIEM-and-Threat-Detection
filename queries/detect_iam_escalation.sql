-- Detection Query: IAM Privilege Escalation via Policy Attachment
-- Purpose: Identifies attempts to escalate privileges by attaching
--          high-powered policies directly to IAM users
-- Severity: Critical
-- MITRE ATT&CK: T1078.004 - Valid Accounts: Cloud Accounts

SELECT
    eventtime,
    eventname,
    sourceipaddress,
    awsregion,
    useragent,
    recipientaccountid
FROM cloudtrail_logs
WHERE eventname = 'AttachUserPolicy'
ORDER BY eventtime DESC;