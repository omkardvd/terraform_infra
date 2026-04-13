# terraform-subnet-module

Terraform module to create AWS Subnets inside a VPC using `for_each`.

## Usage

```hcl
module "subnets" {
  source = "git::https://github.com/your-org/terraform-subnet-module.git?ref=v1.0.0"
  vpc_id = module.vpc.vpc_id
  env    = "dev"

  subnets = [
    { name = "public-1",  cidr_block = "10.0.1.0/24", availability_zone = "us-east-1a", tier = "public"  },
    { name = "public-2",  cidr_block = "10.0.2.0/24", availability_zone = "us-east-1b", tier = "public"  },
    { name = "private-1", cidr_block = "10.0.3.0/24", availability_zone = "us-east-1a", tier = "private" },
    { name = "private-2", cidr_block = "10.0.4.0/24", availability_zone = "us-east-1b", tier = "private" },
  ]

  tags = {
    Project   = "my-project"
    ManagedBy = "Terraform"
  }
}
```

## Inputs

| Name    | Description                       | Type         | Required |
|---------|-----------------------------------|--------------|----------|
| vpc_id  | VPC ID where subnets are created  | string       | yes      |
| env     | Environment name                  | string       | yes      |
| subnets | List of subnet config objects     | list(object) | yes      |
| tags    | Map of tags                       | map(string)  | no       |

## Outputs

| Name         | Description                      |
|--------------|----------------------------------|
| subnet_ids   | Map of subnet name => ID         |
| subnet_cidrs | Map of subnet name => CIDR block |
