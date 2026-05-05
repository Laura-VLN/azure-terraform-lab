# Azure Infrastructure with Terraform

## Description
This project deploys a secure Azure infrastructure using Terraform. 
It includes a Virtual Network, subnets, a Network Security Group, 
a Linux VM without public IP, and Azure Bastion for secure access.

## Architecture
- **Resource Group** → logical container for all resources
- **Virtual Network** (10.0.0.0/16) → isolated network for all resources
- **App Subnet** (10.0.1.0/24) → hosts the VM
- **Bastion Subnet** (10.0.2.0/26) → dedicated subnet required by Azure Bastion
- **NSG** → restricts SSH access to Bastion subnet only (principle of least privilege)
- **Linux VM** → deployed without public IP, not exposed to the internet
- **Azure Bastion** → provides secure SSH access without exposing port 22 to the internet
- **Remote Backend** `rg-tfstate` → Terraform state stored in Azure Blob Storage, automatic locking via Blob leases

![Architecture](diagrams/architecture.png)

## Prerequisites
- Azure CLI
- Terraform v1.14+
- An Azure subscription
- Azure Storage Account configured for remote backend (see `backend.conf`)

## Usage
```bash
terraform init -backend-config=backend.conf
terraform plan
terraform apply
```

## What I learned
- How to use Terraform instead of CLI or the Azure portal — 
  infrastructure as code is reusable, versionable, and idempotent
- Why VMs should not have public IPs — exposing a VM directly 
  to the internet opens it to brute force attacks and port scanning
- How Azure Bastion provides secure SSH access without exposing 
  port 22 to the internet
- The difference between NSG on a subnet (applies to all VMs) 
  vs on a NIC (applies to one VM)
- The principle of least privilege — only allow what is strictly 
  necessary, even when broader rules would have no practical impact

## Author
Laura