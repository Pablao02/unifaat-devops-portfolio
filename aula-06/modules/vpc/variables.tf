variable "project_name" {
  description = "Nome do projeto"
  type        = string
}

variable "environment" {
  description = "Ambiente da infraestrutura"
  type        = string
}

variable "vpc_cidr" {
  description = "Bloco CIDR da VPC"
  type        = string
}

variable "subnets" {
  description = "Mapa de sub-redes pblicas e privadas"
  type = map(object({
    cidr_block        = string
    availability_zone = string
    public            = bool
  }))
}
