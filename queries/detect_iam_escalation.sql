SELECT eventTime, eventName, userIdentity.userName
FROM cloudtrail_logs
WHERE eventName = 'AttachUserPolicy';
