# terraform-root

Root Terraform configuration that orchestrates all infrastructure modules
across **Dev**, **UAT**, and **Prod** environments.

## Repository Layout

```
terraform-root/                   ← this repo (root orchestrator)
├── main.tf                       ← calls all 4 modules
├── variables.tf
├── outputs.tf
├── versions.tf
├── backend.tf                    ← partial S3 backend
├── .gitignore
└── environments/
    ├── dev/
    │   ├── terraform.tfvars
    │   └── backend.hcl
    ├── uat/
    │   ├── terraform.tfvars
    │   └── backend.hcl
    └── prod/
        ├── terraform.tfvars
        └── backend.hcl

# Separate repos (consumed as git sources):
terraform-vpc-module/
terraform-subnet-module/
terraform-ec2-module/
terraform-s3-module/
```

## Module Repos

| Module Repo                  | What it creates                    |
|------------------------------|------------------------------------|
| `terraform-vpc-module`       | 1 VPC                              |
| `terraform-subnet-module`    | 4 Subnets via `for_each`           |
| `terraform-ec2-module`       | 2 EC2 instances via `for_each`     |
| `terraform-s3-module`        | 1 S3 bucket (encrypted + private)  |

## Tags Strategy

Tags are passed as a `map(string)` variable and merged inside every module:

```hcl
tags = merge(
  { Name = "${var.env}-resource-name" },
  var.tags                              # caller-supplied map
)
```

This means every resource automatically inherits env-specific tags set in
each environment's `terraform.tfvars`.

## Prerequisites

- Terraform >= 1.3.0
- AWS credentials configured (`aws configure` or environment variables)
- An S3 bucket + DynamoDB table for remote state (see `backend.hcl` files)

## Usage

### Deploy Dev

```bash
cd terraform-root

terraform init -backend-config=environments/dev/backend.hcl
terraform plan  -var-file=environments/dev/terraform.tfvars
terraform apply -var-file=environments/dev/terraform.tfvars
```

### Deploy UAT

```bash
terraform init -backend-config=environments/uat/backend.hcl -reconfigure
terraform plan  -var-file=environments/uat/terraform.tfvars
terraform apply -var-file=environments/uat/terraform.tfvars
```

### Deploy Prod

```bash
terraform init -backend-config=environments/prod/backend.hcl -reconfigure
terraform plan  -var-file=environments/prod/terraform.tfvars
terraform apply -var-file=environments/prod/terraform.tfvars
```

### Destroy an environment

```bash
terraform destroy -var-file=environments/dev/terraform.tfvars
```

## Environment Differences

| Setting         | Dev           | UAT           | Prod          |
|-----------------|---------------|---------------|---------------|
| VPC CIDR        | 10.0.0.0/16   | 10.1.0.0/16   | 10.2.0.0/16   |
| Instance type   | t3.micro      | t3.small      | t3.medium     |
| S3 versioning   | false         | true          | true          |
| State key       | dev/...       | uat/...       | prod/...      |

## Outputs

After `apply`, Terraform prints:

| Output            | Description                          |
|-------------------|--------------------------------------|
| `vpc_id`          | ID of the created VPC                |
| `subnet_ids`      | Map of subnet name → ID              |
| `ec2_instance_ids`| Map of instance name → ID            |
| `ec2_private_ips` | Map of instance name → private IP    |
| `s3_bucket_id`    | S3 bucket name                       |
| `s3_bucket_arn`   | S3 bucket ARN                        |
