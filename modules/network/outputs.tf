output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnet_ids" {
  value = [aws_subnet.public_1.id, aws_subnet.public_2.id]
}

output "private_subnet_ids" {
  value = [aws_subnet.private_1.id, aws_subnet.private_2.id]
}
output "private_aws_route_table" {
  value = [aws_route_table.private_a.id, aws_route_table.private_b.id]
}
output "project_name" {
  description = "Project name"
  value       = var.project_name
}
