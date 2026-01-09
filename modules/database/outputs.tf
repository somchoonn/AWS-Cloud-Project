output "db_endpoint" {
  description = "The connection endpoint"
  value       = aws_db_instance.db.address
}

output "db_port" {
  description = "The database port"
  value       = aws_db_instance.db.port
}