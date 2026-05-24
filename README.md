# Terraform S3 Provisioning (Enterprise Setup)

## Overview
This project provisions AWS S3 buckets using Terraform with CI/CD via GitHub Actions.

## Structure
- resources/terraform → Terraform code split by resource
- workflows → CI/CD pipeline

## Environments
- dev
- qa
- prod

## Deployment Flow
1. Push to branch
2. GitHub Actions triggers
3. Terraform runs:
   - init
   - validate
   - plan
   - apply

## Security
- Uses OIDC authentication
- No hardcoded credentials
- KMS encryption enabled