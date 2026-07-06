output "public_ip" {
  description = "IP publique du serveur web"
  value       = aws_instance.web.public_ip
}

output "vpc_id" {
  description = "ID du VPC"
  value       = aws_vpc.main.id
}
