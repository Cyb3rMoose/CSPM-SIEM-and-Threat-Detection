# Findings

## 1. Public S3 Bucket
Risk: Data exposure  
Impact: Logs accessible publicly  
Detection: Athena query on CloudTrail logs showing PutBucketPolicy event  
Remediation: Removed public bucket policy via Terraform and enforced block public access  

## 2. IAM Privilege Escalation
Risk: Full account compromise  
Impact: Administrative control gained by attacker  
Detection: Athena query detected CreateUser and AttachUserPolicy events for evil-user  
Remediation: Deleted malicious IAM user and revoked AdministratorAccess policy  

## 3. CloudTrail Logging Disruption
Risk: Security monitoring blind spot  
Impact: Public S3 bucket policy blocked CloudTrail from delivering logs, creating a gap in audit trail  
Detection: Noticed absence of log files in S3 bucket during investigation  
Remediation: Fixed S3 bucket permissions to restore CloudTrail log delivery  

## 4. Global Service Events Logging to us-east-1
Risk: Misconfigured SIEM coverage  
Impact: IAM events (CreateUser, AttachUserPolicy) were logged to us-east-1 instead of eu-west-2, causing Athena queries to return no results  
Detection: Manually inspected S3 bucket structure and found logs in us-east-1 subfolder  
Remediation: Updated Athena table LOCATION to scan all regions by pointing to the parent CloudTrail folder