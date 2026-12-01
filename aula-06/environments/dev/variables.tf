variable "aws_region" {
  description = "Regio AWS"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nome do projeto"
  type        = string
  default     = "TechNova"
}

variable "environment" {
  description = "Nome do ambiente"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR da VPC"
  type        = string
  default     = "10.10.0.0/16"
}

variable "ssh_cidr" {
  description = "IP autorizado para SSH, no formato CIDR /32"
  type        = string
}

variable "db_name" {
  description = "Nome do banco PostgreSQL"
  type        = string
  default     = "technova"
}

variable "db_username" {
  description = "Usurio do banco PostgreSQL"
  type        = string
  default     = "technova_admin"
}

variable "db_password" {
  description = "Senha do banco PostgreSQL"
  type        = string
  sensitive   = true
}

variable "key_name" {
  description = "Nome do Key Pair AWS; deixe vazio se no utilizar SSH"
  type        = string
  default     = null
}

variable "instance_type" {
  description = "Tipo da instncia EC2"
  type        = string
  default     = "t3.micro"
}

variable "db_instance_class" {
  description = "Classe da instncia RDS"
  type        = string
  default     = "db.t3.micro"
}
