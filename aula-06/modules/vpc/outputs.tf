output "vpc_id" {
  description = "ID da VPC criada"
  value       = aws_vpc.this.id
}

output "subnet_ids" {
  description = "IDs das sub-redes identificadas pelo nome"
  value       = { for name, subnet in aws_subnet.this : name => subnet.id }
}

output "public_route_table_id" {
  description = "ID da tabela de rotas pblica"
  value       = aws_route_table.public.id
}

output "private_route_table_id" {
  description = "ID da tabela de rotas privada"
  value       = aws_route_table.private.id
}
