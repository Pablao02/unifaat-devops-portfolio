output "instance_id" {
  description = "ID da instncia EC2"
  value       = aws_instance.this.id
}

output "public_ip" {
  description = "Endereo IP pblico da instncia"
  value       = aws_instance.this.public_ip
}

output "private_ip" {
  description = "Endereo IP privado da instncia"
  value       = aws_instance.this.private_ip
}
