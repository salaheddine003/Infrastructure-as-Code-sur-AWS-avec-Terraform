output "aws_public_ips" {
  description = "IP publiques des serveurs AWS par environnement"
  value       = { for env, stack in module.web : env => stack.public_ip }
}

output "aws_urls" {
  description = "URL HTTP des serveurs AWS par environnement"
  value       = { for env, stack in module.web : env => "http://${stack.public_ip}" }
}

output "aws_vpc_ids" {
  description = "VPC AWS par environnement"
  value       = { for env, stack in module.web : env => stack.vpc_id }
}
