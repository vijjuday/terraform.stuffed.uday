# Day 7: Amazon RDS

**Purpose:** Provision a private, managed MySQL database in AWS using Terraform, with secure credentials and access controls.

## What We Built
- VPC with 2 Subnets in 2 AZs (ap-south-1a, ap-south-1b)
- DB Subnet Group
- Security Group with No Inbound Access (Fully Private)
- RDS MySQL 8.0 - db.t3.micro, 20GB, Encrypted
- Secrets Manager for Master Password (No Hardcoded Password)

## Architecture
- publicly_accessible = false
- backup_retention_period = 1
- skip_final_snapshot = true

## Outputs
- db_endpoint - MySQL endpoint
- master_secret_arn - Secrets Manager ARN

## Commands
terraform init
terraform plan
terraform apply
terraform destroy