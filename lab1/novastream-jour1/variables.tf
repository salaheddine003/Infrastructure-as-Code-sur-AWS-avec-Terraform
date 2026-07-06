variable "region" {
  description = "Region AWS utilisee pour le lab"
  type        = string
  default     = "eu-west-3"
}

variable "project" {
  description = "Prefixe de nommage des ressources"
  type        = string
  default     = "novastream"
}

variable "my_ip" {
  description = "Votre IP publique en CIDR /32 pour l'acces SSH"
  type        = string
}

variable "public_key_path" {
  description = "Chemin vers votre cle publique SSH"
  type        = string
  default     = "~/.ssh/novastream.pub"
}
