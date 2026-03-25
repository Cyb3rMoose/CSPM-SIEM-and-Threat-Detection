# Cleanup Script — Remove simulated attack artefacts
# Run this after completing detection and remediation phases

Write-Host "Cleaning up attack simulation..." -ForegroundColor Green

# Detach policy first (required before deleting user)
aws iam detach-user-policy `
    --user-name evil-user `
    --policy-arn arn:aws:iam::aws:policy/AdministratorAccess

aws iam detach-user-policy `
    --user-name evil-user2 `
    --policy-arn arn:aws:iam::aws:policy/AdministratorAccess

# Delete malicious users
aws iam delete-user --user-name evil-user
aws iam delete-user --user-name evil-user2

Write-Host "Cleanup complete" -ForegroundColor Green