output "db_instance_id" {
  description = "Identificador da instncia RDS"
  value       = aws_db_instance.this.id
}

output "db_endpoint" {
  description = "Endpoint de conexo do PostgreSQL"
  value       = aws_db_instance.this.endpoint
}

output "db_address" {
  description = "Endereo do servidor PostgreSQL"
  value       = aws_db_instance.this.address
}

output "db_port" {
  description = "Porta do PostgreSQL"
  value       = aws_db_instance.this.port
}

output "db_name" {
  description = "Nome do banco de dados"
  value       = aws_db_instance.this.db_name
}
