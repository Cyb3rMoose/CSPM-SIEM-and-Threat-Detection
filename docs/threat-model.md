# Threat Model

## Assets
- S3 bucket (CloudTrail logs)
- IAM users and policies
- CloudTrail trail configuration
- Athena query environment
- AWS root account

## Threats
- Public S3 bucket exposure
- IAM privilege escalation
- API misuse and resource enumeration
- Security monitoring disruption (logging gaps)
- Misconfigured SIEM coverage (incomplete log ingestion)

## Attack Scenarios

### 1. IAM Privilege Escalation
- Attacker creates a new IAM user (evil-user)
- Attacker attaches AdministratorAccess policy directly to the user
- Attacker gains full control of the AWS account
- Detected via: Athena query on CreateUser and AttachUserPolicy events

### 2. Public S3 Bucket Misconfiguration
- Attacker or misconfiguration exposes S3 bucket publicly
- CloudTrail logs become accessible to anyone
- Side effect: CloudTrail loses write permissions, creating a logging blind spot
- Detected via: Manual S3 bucket inspection and absence of logs
- Remediated via: Terraform — removed public bucket policy

### 3. Resource Enumeration
- Attacker runs AWS CLI commands to enumerate EC2, S3, and IAM resources
- Provides attacker with reconnaissance data for further exploitation
- Detected via: Athena query on DescribeInstances, ListBuckets, ListUsers events

### 4. Security Monitoring Blind Spot
- Public S3 policy blocked CloudTrail log delivery
- Attack activity during this window would go undetected
- Highlights importance of monitoring the monitoring system itself

## Assumptions
- Attacker has obtained valid AWS credentials
- Attack is performed from an external IP address
- Root account is used for administration (not best practice)

## Mitigations
- Enforce least privilege IAM policies
- Block all public S3 access by default
- Monitor CloudTrail for write events on IAM and S3
- Alert on absence of logs (logging gap detection)
- Avoid using root account for day-to-day operations