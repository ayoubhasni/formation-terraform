# envs/staging/variables.tf

variable "aws_region" {
  type        = string
  description = "Région AWS de déploiement"
  default     = "eu-west-3"
}
