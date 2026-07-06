output "ip_publique" {
  description = "IP publique du serveur web"
  value       = aws_instance.web.public_ip
}

output "url" {
  description = "URL a ouvrir dans le navigateur"
  value       = "http://${aws_instance.web.public_ip}"
}
