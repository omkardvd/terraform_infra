# terraform-vpc-module

Terraform module to create an AWS VPC.

## Usage

```hcl
module "vpc" {
  source     = "git::https://github.com/your-org/terraform-vpc-module.git?ref=v1.0.0"
  cidr_block = "10.0.0.0/16"
  env        = "dev"
  tags = {
    Project   = "my-project"
    ManagedBy = "Terraform"
    Owner     = "DevOps"
  }
}
```

## Inputs

| Name       | Description                        | Type          | Required |
|------------|------------------------------------|---------------|----------|
| cidr_block | CIDR block for the VPC             | string        | yes      |
| env        | Environment name (dev, uat, prod)  | string        | yes      |
| tags       | Map of tags to apply to resources  | map(string)   | no       |

## Outputs

| Name     | Description           |
|----------|-----------------------|
| vpc_id   | The ID of the VPC     |
| vpc_cidr | The CIDR of the VPC   |
