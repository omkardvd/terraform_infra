###############################################################
# terraform-root/outputs.tf
###############################################################

output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "subnet_ids" {
  description = "Map of all subnet IDs"
  value       = module.subnets.subnet_ids
}

output "ec2_instance_ids" {
  description = "Map of EC2 instance name => ID"
  value       = module.ec2.instance_ids
}

output "ec2_private_ips" {
  description = "Map of EC2 instance name => private IP"
  value       = module.ec2.private_ips
}

output "s3_bucket_id" {
  description = "S3 bucket name"
  value       = module.s3.bucket_id
}

output "s3_bucket_arn" {
  description = "S3 bucket ARN"
  value       = module.s3.bucket_arn
}
