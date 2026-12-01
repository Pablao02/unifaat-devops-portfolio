variable "name" {
  description = "Nome do Security Group"
  type        = string
}

variable "description" {
  description = "Descrio do Security Group"
  type        = string
}

variable "vpc_id" {
  description = "ID da VPC onde o Security Group ser criado"
  type        = string
}

variable "environment" {
  description = "Ambiente da infraestrutura"
  type        = string
}

variable "project_name" {
  description = "Nome do projeto"
  type        = string
}

variable "ingress_rules" {
  description = "Lista de regras de entrada"
  type = list(object({
    description     = string
    from_port       = number
    to_port         = number
    protocol        = string
    cidr_blocks     = optional(list(string), [])
    security_groups = optional(list(string), [])
  }))
  default = []
}

variable "egress_rules" {
  description = "Lista de regras de sada"
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = optional(list(string), [])
  }))
  default = []
}
