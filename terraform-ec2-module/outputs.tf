output "instance_ids" {
  description = "Map of instance name => instance ID"
  value       = { for k, v in aws_instance.this : k => v.id }
}

output "private_ips" {
  description = "Map of instance name => private IP"
  value       = { for k, v in aws_instance.this : k => v.private_ip }
}
