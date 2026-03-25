# Cloud Security Detection Lab
### CSPM · SIEM · Threat Detection · Infrastructure as Code

A hands-on cloud security project demonstrating real-world attack simulation, threat detection, and remediation using AWS and Terraform. Built to replicate the workflows used by cloud security engineers and SOC analysts.

---

## Overview

This project deploys a cloud-native security monitoring solution on AWS, simulates real attack scenarios, detects them using an Athena-based SIEM, and remediates misconfigurations using Infrastructure as Code.

**Key skills demonstrated:**
- Cloud security engineering (AWS)
- Infrastructure as Code (Terraform)
- SIEM implementation (Amazon Athena)
- Attack simulation and threat detection
- CSPM — Cloud Security Posture Management
- Security documentation and threat modelling

---

## Architecture

```
[Attacker]
    │
    │  CreateUser / AttachUserPolicy
    ▼
  [IAM]
    │
    │  API calls logged
    ▼
[CloudTrail] ──── delivers logs ────► [S3 Bucket]
                                           │
                                           │  queried by
                                           ▼
                                       [Athena SIEM]
                                           │
                                           │  detection queries
                                           ▼
                                       [Detection]
                                           │
                                           │  triggers
                                           ▼
                                      [Remediation]
                                    (Terraform apply)
```

---

## Project Structure

```
cloud-security-lab/
├── terraform/
│   ├── provider.tf
│   ├── variables.tf
│   ├── versions.tf
│   ├── main.tf
│   ├── outputs.tf
│   └── terraform.tfvars
├── scripts/
│   ├── simulate_attacks.ps1
│   ├── cleanup_attacks.ps1
│   ├── simulate_misconfig.ps1
│   └── remediate_misconfig.ps1
├── queries/
│   ├── detect_iam_escalation.sql
│   ├── detect_new_users.sql
│   └── detect_suspicious_activity.sql
├── docs/
│   ├── threat-model.md
│   ├── findings.md
│   └── remediation.md
├── architecture/
│   └── architecture-diagram.png
├── screenshots/
│   ├── athena-query-results.png
│   ├── cloudtrail-logs-s3.png
│   ├── iam-evil-user.png
│   ├── terraform-apply.png
│   └── public-s3-misconfig.png
└── README.md
```

---

## Technologies Used

| Tool | Purpose |
|---|---|
| AWS CloudTrail | API activity logging across all regions |
| Amazon S3 | Log storage and retention |
| Amazon Athena | SIEM — SQL-based log analysis |
| AWS IAM | Identity and access management |
| Terraform | Infrastructure as Code — provisioning and remediation |
| PowerShell | Attack simulation scripts (Windows) |

---

## Phase Walkthrough

### Phase 1–2: Infrastructure Deployment
Terraform provisions all core infrastructure including the S3 log bucket, CloudTrail trail (multi-region), and access controls.

```bash
cd terraform
terraform init
terraform plan
terraform apply
```

Key resources created:
- S3 bucket with public access blocked
- CloudTrail trail logging to S3 across all regions
- IAM policies enforcing least privilege

---

### Phase 3–5: Log Generation and SIEM Setup
AWS CLI commands generate initial CloudTrail events. Amazon Athena is configured as the SIEM with an external table pointing to the S3 log location.

**Athena table covers all regions** (IAM events log to us-east-1 regardless of trail region):
```sql
LOCATION 's3://your-bucket/AWSLogs/account-id/CloudTrail/'
```

---

### Phase 6: Attack Simulation
Simulates a real-world IAM privilege escalation attack.

```powershell
# Run on Windows
.\scripts\simulate_attacks.ps1
```

**MITRE ATT&CK techniques simulated:**
- T1136 — Create Account
- T1078.004 — Valid Accounts: Cloud Accounts

Attack steps:
1. Creates a malicious IAM user (`evil-user`)
2. Attaches `AdministratorAccess` policy directly
3. Enumerates EC2, S3, and IAM resources

---

### Phase 7: Misconfiguration Introduction
A public S3 bucket policy is applied via Terraform to simulate a real-world CSPM finding.

```powershell
.\scripts\simulate_misconfig.ps1
```

**Side effect discovered:** The public bucket policy blocked CloudTrail from delivering logs — creating a security monitoring blind spot. This was an unplanned but realistic finding documented in `docs/findings.md`.

---

### Phase 8: Detection
Athena queries detect the simulated attack events.

```sql
-- Detect IAM privilege escalation
SELECT eventtime, eventname, sourceipaddress, awsregion
FROM cloudtrail_logs
WHERE eventname = 'AttachUserPolicy'
ORDER BY eventtime DESC;

-- Detect new user creation
SELECT eventtime, eventname, sourceipaddress, awsregion
FROM cloudtrail_logs
WHERE eventname = 'CreateUser'
ORDER BY eventtime DESC;
```

Both `CreateUser` and `AttachUserPolicy` events were successfully detected in Athena query results.

---

### Phase 9: Remediation
Misconfigurations remediated using Terraform and PowerShell cleanup scripts.

```bash
# Remove public S3 policy via Terraform
terraform apply

# Delete malicious IAM users
.\scripts\cleanup_attacks.ps1
```

All infrastructure changes are version controlled and auditable via Terraform.

---

## Key Findings

| # | Finding | Severity | Status |
|---|---|---|---|
| 1 | Public S3 bucket exposing CloudTrail logs | High | Remediated |
| 2 | IAM privilege escalation via AttachUserPolicy | Critical | Detected & Remediated |
| 3 | CloudTrail logging disruption due to S3 policy conflict | High | Remediated |
| 4 | SIEM coverage gap — IAM events logging to us-east-1 | Medium | Remediated |

Full details in [docs/findings.md](docs/findings.md)

---

## Detection Queries

| Query | Purpose | MITRE ATT&CK |
|---|---|---|
| `detect_new_users.sql` | Identifies new IAM user creation | T1136 |
| `detect_iam_escalation.sql` | Detects policy attachment to users | T1078.004 |
| `detect_suspicious_activity.sql` | Finds high-frequency API calls by IP | T1580 |

---

## Lessons Learned

- IAM events are global and always log to **us-east-1** — Athena tables must point to the parent CloudTrail folder, not a region-specific subfolder
- A misconfigured S3 bucket policy can silently break CloudTrail log delivery, creating an undetected gap in audit logging
- Infrastructure as Code makes remediation repeatable, auditable, and version controlled
- CloudTrail Event History and S3 log delivery have different latencies — always check both when debugging

---

## Author

**Mohsin**  
Cloud Security Lab — 2026