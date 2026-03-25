# Remediation

## 1. Public S3 Bucket — Removed via Terraform
- Identified public bucket policy introduced in Phase 7 (misconfiguration simulation)
- Removed `aws_s3_bucket_policy` resource from `main.tf`
- Ran `terraform apply` to enforce private access
- Verified `block_public_acls`, `block_public_policy`, `ignore_public_acls` and 
  `restrict_public_buckets` were all set to `true`

## 2. IAM Privilege Escalation — User Removed
- Deleted malicious IAM users (evil-user, evil-user2, evil-user3)
- Revoked AdministratorAccess policy
- Principle of least privilege enforced — IAM users should only have 
  permissions required for their specific role

## 3. CloudTrail Logging Disruption — Permissions Restored
- Public S3 bucket policy was blocking CloudTrail from delivering logs
- Fixed by removing the public policy and restoring correct bucket permissions
- Verified log delivery resumed by checking S3 bucket for new log files
- Lesson learned: monitor the monitoring system itself for gaps in log delivery

## 4. Athena SIEM Coverage — Fixed Log Ingestion
- Athena table was initially pointing to eu-west-2 region folder only
- IAM events are global and logged to us-east-1 by AWS
- Updated Athena table LOCATION to point to parent CloudTrail folder
  to capture logs across all regions
- Ran MSCK REPAIR TABLE to refresh partition metadata

## Summary
All infrastructure changes were applied via Terraform (Infrastructure as Code),
ensuring remediations are version controlled, repeatable, and auditable.
Manual remediations (IAM user deletion, Athena table update) were documented
and validated through re-running detection queries in Athena.