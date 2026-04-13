###############################################################
# terraform-root/main.tf
# Orchestrates VPC, Subnet, EC2, and S3 modules across envs
###############################################################

module "vpc" {
  source = "git::https://github.com/your-org/terraform-vpc-module.git?ref=v1.0.0"

  cidr_block = var.vpc_cidr
  env        = var.env
  tags       = var.tags
}

module "subnets" {
  source = "git::https://github.com/your-org/terraform-subnet-module.git?ref=v1.0.0"

  vpc_id  = module.vpc.vpc_id
  env     = var.env
  subnets = var.subnets
  tags    = var.tags
}

module "ec2" {
  source = "git::https://github.com/your-org/terraform-ec2-module.git?ref=v1.0.0"

  env = var.env

  instances = [
    {
      name          = "app-server-1"
      ami           = var.ami_id
      instance_type = var.instance_type
      subnet_id     = module.subnets.subnet_ids["private-1"]
    },
    {
      name          = "app-server-2"
      ami           = var.ami_id
      instance_type = var.instance_type
      subnet_id     = module.subnets.subnet_ids["private-2"]
    }
  ]

  tags = var.tags
}

module "s3" {
  source = "git::https://github.com/your-org/terraform-s3-module.git?ref=v1.0.0"

  env                = var.env
  bucket_name        = var.bucket_name
  versioning_enabled = var.versioning_enabled
  tags               = var.tags
}
