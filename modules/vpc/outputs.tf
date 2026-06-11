# modules/vpc/outputs.tf

output "vpc_id" {
  value       = aws_vpc.main.id
  description = "ID du VPC"
}

output "vpc_cidr" {
  value       = aws_vpc.main.cidr_block
  description = "CIDR du VPC"
}

output "public_subnet_ids" {
  value       = [for s in aws_subnet.public : s.id]
  description = "Liste des IDs de subnets publics"
}

output "private_subnet_ids" {
  value       = [for s in aws_subnet.private : s.id]
  description = "Liste des IDs de subnets privés"
}

output "nat_gateway_public_ip" {
  value       = aws_eip.nat.public_ip
  description = "IP publique du NAT Gateway"
}

output "bastion_security_group_id" {
  value       = aws_security_group.bastion.id
  description = "ID du Security Group bastion"
}

output "internet_gateway_id" {
  value       = aws_internet_gateway.main.id
  description = "ID de l'Internet Gateway"
}
