variable "project_name" {
  description = "Nome do projeto"
  type        = string
}

variable "environment" {
  description = "Ambiente da infraestrutura"
  type        = string
}

variable "db_name" {
  description = "Nome do banco de dados"
  type        = string
}

variable "db_username" {
  description = "Usurio do banco de dados"
  type        = string
}

variable "db_password" {
  description = "Senha do banco de dados"
  type        = string
  sensitive   = true
}

variable "subnet_ids" {
  description = "IDs das sub-redes privadas"
  type        = list(string)
}

variable "security_group_ids" {
  description = "IDs dos Security Groups"
  type        = list(string)
}

variable "instance_class" {
  description = "Classe da instncia RDS"
  type        = string
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  description = "Armazenamento inicial em GB"
  type        = number
  default     = 20
}

variable "storage_type" {
  description = "Tipo de armazenamento"
  type        = string
  default     = "gp3"
}

variable "multi_az" {
  description = "Habilita implantao Multi-AZ"
  type        = bool
  default     = false
}

variable "deletion_protection" {
  description = "Protege o banco contra excluso"
  type        = bool
  default     = true
}

variable "skip_final_snapshot" {
  description = "Ignora snapshot final na excluso. Use true somente em dev descartvel."
  type        = bool
  default     = false
}

variable "final_snapshot_identifier" {
  description = "Identificador do snapshot final"
  type        = string
  default     = null
}

variable "environment_identifier" {
  description = "Sufixo para identificar a instncia"
  type        = string
}
