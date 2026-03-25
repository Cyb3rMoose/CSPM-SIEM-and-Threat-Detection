# Simulate Misconfiguration: Public S3 Bucket Policy
# Purpose: Demonstrates how a public S3 bucket policy exposes sensitive logs
#          and disrupts CloudTrail logging
# Risk: Critical — exposes audit logs and creates security monitoring blind spot

# Variables
$BUCKET_NAME = "mohsin-security-lab-logs-12345"
$ACCOUNT_ID = "684365645349"

Write-Host "Simulating misconfiguration: Making S3 bucket public..."

# Apply public bucket policy
aws s3api put-bucket-policy --bucket $BUCKET_NAME --policy @"
{
    "Version": "2012-10-17",
    "Statement": [{
        "Effect": "Allow",
        "Principal": "*",
        "Action": "s3:GetObject",
        "Resource": "arn:aws:s3:::$BUCKET_NAME/*"
    }]
}
"@

Write-Host "Misconfiguration applied — bucket is now public"
Write-Host "CloudTrail logging will be disrupted"
Write-Host "Run remediate_misconfig.ps1 to fix"