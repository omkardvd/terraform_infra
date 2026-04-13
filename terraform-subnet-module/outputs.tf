output "subnet_ids" {
  description = "Map of subnet name => subnet ID"
  value       = { for k, v in aws_subnet.this : k => v.id }
}

output "subnet_cidrs" {
  description = "Map of subnet name => CIDR block"
  value       = { for k, v in aws_subnet.this : k => v.cidr_block }
}
