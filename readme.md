# Terraform Azure Infrastructure Platform

## Environments
- `dev`, `stage`, `prod`

## Module Overview
- `resource_group`
- `network`
- `vm` (optional)
- `nsg`
- `keyvault`

## Usage

```bash
terraform init -backend-config="env/dev.backend"
terraform plan -var-file="environments/dev.tfvars"
terraform apply -var-file="environments/dev.tfvars"
