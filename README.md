# Terraform Multi-Environment Infrastructure

A hands-on Terraform project focused on building reusable and secure AWS infrastructure using Infrastructure as Code (IaC).

## Project Structure

```text
NEW 1 PRACTICE/
├── terraform-bootstrap/
│   ├── provider.tf
│   ├── main.tf
│   └── outputs.tf
│
├── terraform-infrastructure/
│
└── README.md
```

## Project Components

### 1. Terraform Bootstrap

The bootstrap project is responsible for creating the foundational resources required for Terraform remote state management.

Planned resources:
- Amazon S3 bucket for remote state storage
- S3 versioning for state recovery
- Server-side encryption
- Public access block
- S3 native state locking

### 2. Terraform Infrastructure

This project will use the S3 bucket created by the bootstrap project as its remote backend.

Planned features:
- S3 remote backend
- Terraform workspaces
- Separate environments: `dev`, `stage`, and `prod`
- AWS infrastructure provisioning
- Reusable Terraform configurations

## Technologies

- Terraform
- AWS
- Amazon S3
- Git
- GitHub
- PowerShell

## AWS Region

`ap-southeast-2` (Sydney)

## Prerequisites

- AWS account
- AWS CLI configured with appropriate permissions
- Terraform CLI
- Git
- GitHub account

## Getting Started

1. Clone this repository.
2. Open the project directory.
3. Navigate to `terraform-bootstrap`.
4. Initialize Terraform.
5. Validate the configuration.
6. Review the planned AWS resources before applying.

```powershell
cd terraform-bootstrap
terraform init
terraform validate
terraform plan
```

Review the plan carefully before running `terraform apply`.

## Git Best Practices

- Commit `.terraform.lock.hcl`.
- Do not commit Terraform state files.
- Do not commit AWS credentials or access keys.
- Do not commit sensitive `.tfvars` files.
- Keep `.terraform/` directories out of Git.

## Project Status

**In Progress** — Bootstrap configuration and Git setup are being prepared. Remote backend and multi-environment infrastructure will be added progressively.

---

Created for learning and practicing Terraform with AWS.
