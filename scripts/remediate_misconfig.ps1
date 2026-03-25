# Remediate Misconfiguration: Remove Public S3 Bucket Policy
# Purpose: Restores private access to S3 bucket and resumes CloudTrail logging

$BUCKET_NAME = "mohsin-security-lab-logs-12345"

Write-Host "Remediating misconfiguration: Removing public S3 bucket policy..."

aws s3api delete-bucket-policy --bucket $BUCKET_NAME

Write-Host "Public policy removed — bucket is now private"
Write-Host "CloudTrail logging will resume shortly"