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
  description = "Chemin vers votre cle publique SSH ed25519 pour AWS"
  type        = string
  default     = "~/.ssh/novastream.pub"
}

variable "environments" {
  description = "Environnements AWS a instancier avec le module"
  type = map(object({
    instance_type = string
  }))
  default = {
    dev = {
      instance_type = "t3.micro"
    }
    staging = {
      instance_type = "t3.small"
    }
  }
}

variable "enable_azure" {
  description = "Active la stack Azure apres az login et validation des quotas"
  type        = bool
  default     = false
}

variable "azure_location" {
  description = "Region Azure"
  type        = string
  default     = "France Central"
}

variable "azure_public_key_path" {
  description = "Chemin vers la cle publique SSH RSA pour Azure"
  type        = string
  default     = "~/.ssh/novastream_azure.pub"
}
