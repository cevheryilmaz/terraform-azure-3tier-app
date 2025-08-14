# terraform-azure-3tier-app

Deploy a simple 3‑tier reference on Azure using Terraform:

- VNet with 3 subnets (web/app/db) + NSGs
- Ubuntu VM with Nginx demo site
- Azure Database for PostgreSQL Flexible Server
- Remote Terraform state on Azure Storage
- GitHub Actions CI for fmt/validate/plan/apply

## Prerequisites
- Azure subscription & service principal with contributor on the target RG
- Terraform ≥ 1.6, AzureRM provider ≥ 3.100
- An Azure Storage account + container for backend
- SSH public key for the VM

## Quickstart (dev)
```bash
az login
az account set --subscription <SUB_ID>

cd envs/dev
# Copy example vars and edit
cp terraform.tfvars.example terraform.tfvars

# Initialize with remote backend
terraform init

# Create plan
terraform plan

# Apply
terraform apply -auto-approve