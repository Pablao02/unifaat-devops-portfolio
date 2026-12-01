output "vpc_id" {
  description = "ID da VPC de desenvolvimento"
  value       = module.vpc.vpc_id
}

output "ec2_public_ip" {
  description = "IP pblico da EC2"
  value       = module.ec2.public_ip
}

output "rds_endpoint" {
  description = "Endpoint privado do RDS"
  value       = module.rds.db_endpoint
}
