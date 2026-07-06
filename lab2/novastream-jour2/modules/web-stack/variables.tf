variable "name" {
  description = "Prefixe de nommage"
  type        = string
}

variable "environment" {
  description = "dev, staging ou prod"
  type        = string
}

variable "instance_type" {
  description = "Taille de la machine"
  type        = string
  default     = "t3.micro"
}

variable "my_ip" {
  description = "Votre IP publique en CIDR /32 pour l'acces SSH"
  type        = string
}

variable "public_key_path" {
  description = "Chemin vers votre cle publique SSH"
  type        = string
}
