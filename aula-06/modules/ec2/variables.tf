variable "project_name" {
  description = "Nome do projeto"
  type        = string
}

variable "environment" {
  description = "Ambiente da infraestrutura"
  type        = string
}

variable "ami_id" {
  description = "ID da AMI utilizada na instncia"
  type        = string
}

variable "instance_type" {
  description = "Tipo da instncia EC2"
  type        = string
  default     = "t3.micro"
}

variable "subnet_id" {
  description = "ID da subnet onde a EC2 ser criada"
  type        = string
}

variable "security_group_ids" {
  description = "IDs dos Security Groups associados"
  type        = list(string)
}

variable "key_name" {
  description = "Nome do Key Pair SSH. Opcional."
  type        = string
  default     = null
}

variable "associate_public_ip" {
  description = "Define se a instncia receber IP pblico"
  type        = bool
  default     = false
}

variable "user_data" {
  description = "Script opcional de inicializao"
  type        = string
  default     = null
}
