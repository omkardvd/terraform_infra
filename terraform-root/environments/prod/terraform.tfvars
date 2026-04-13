###############################################################
# environments/prod/terraform.tfvars
###############################################################

env        = "prod"
aws_region = "us-east-1"
vpc_cidr   = "10.2.0.0/16"

subnets = [
  { name = "public-1",  cidr_block = "10.2.1.0/24", availability_zone = "us-east-1a", tier = "public"  },
  { name = "public-2",  cidr_block = "10.2.2.0/24", availability_zone = "us-east-1b", tier = "public"  },
  { name = "private-1", cidr_block = "10.2.3.0/24", availability_zone = "us-east-1a", tier = "private" },
  { name = "private-2", cidr_block = "10.2.4.0/24", availability_zone = "us-east-1b", tier = "private" },
]

ami_id             = "ami-0c55b159cbfafe1f0"
instance_type      = "t3.medium"
bucket_name        = "app-assets"
versioning_enabled = true

tags = {
  Environment = "prod"
  Project     = "my-project"
  ManagedBy   = "Terraform"
  Owner       = "DevOps"
  CostCenter  = "prod-team"
}
