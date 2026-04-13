# terraform-ec2-module

Terraform module to create AWS EC2 instances using `for_each`.

## Usage

```hcl
module "ec2" {
  source = "git::https://github.com/your-org/terraform-ec2-module.git?ref=v1.0.0"
  env    = "dev"

  instances = [
    {
      name          = "app-server-1"
      ami           = "ami-0c55b159cbfafe1f0"
      instance_type = "t3.micro"
      subnet_id     = module.subnets.subnet_ids["private-1"]
    },
    {
      name          = "app-server-2"
      ami           = "ami-0c55b159cbfafe1f0"
      instance_type = "t3.micro"
      subnet_id     = module.subnets.subnet_ids["private-2"]
    }
  ]

  tags = {
    Project   = "my-project"
    ManagedBy = "Terraform"
    Owner     = "DevOps"
  }
}
```

## Inputs

| Name      | Description                              | Type         | Required |
|-----------|------------------------------------------|--------------|----------|
| env       | Environment name                         | string       | yes      |
| instances | List of EC2 instance config objects      | list(object) | yes      |
| tags      | Map of tags to apply to all instances    | map(string)  | no       |

## Outputs

| Name         | Description                     |
|--------------|---------------------------------|
| instance_ids | Map of instance name => ID      |
| private_ips  | Map of instance name => priv IP |
