# modules/vpc/variables.tf

variable "environment" {
  type        = string
  description = "Environnement de déploiement (dev, staging, prod)"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment doit être dev, staging ou prod."
  }
}

variable "project_name" {
  type        = string
  description = "Préfixe appliqué aux noms de ressources"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR du VPC (ex: 10.10.0.0/16)"

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr doit être un CIDR valide."
  }
}

variable "azs" {
  type        = list(string)
  description = "Liste des AZ à utiliser (minimum 2)"
  default     = ["eu-west-3a", "eu-west-3b"]

  validation {
    condition     = length(var.azs) >= 2
    error_message = "Au moins 2 AZ requises."
  }
}

variable "bastion_allowed_cidr" {
  type        = string
  description = "CIDR autorisé en SSH sur le bastion"
  default     = "0.0.0.0/0"
}
