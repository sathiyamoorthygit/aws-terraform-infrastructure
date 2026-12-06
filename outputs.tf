
output "aws_region" {
  description = "AWS deployment region"
  value       = var.aws_region
}

output "environment" {
  description = "Deployment environment"
  value       = var.environment
}

output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.networking.vpc_id
}

output "vpc_cidr" {
  description = "CIDR block of the VPC"
  value       = module.networking.vpc_cidr
}

output "public_subnet_ids" {
  description = "IDs of public subnets"
  value       = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of private subnets"
  value       = module.networking.private_subnet_ids
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = module.networking.internet_gateway_id
}

output "public_route_table_id" {
  description = "Public Route Table ID"
  value       = module.networking.public_route_table_id
}

output "private_route_table_id" {
  description = "Private Route Table ID"
  value       = module.networking.private_route_table_id
}

output "security_group_id" {
  description = "Web Security Group ID"
  value       = module.security.security_group_id
}
