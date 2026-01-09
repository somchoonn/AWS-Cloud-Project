output "alb_dns_name" {
  description = "The DNS name of the load balancer"
  value       = aws_lb.app.dns_name
}

output "alb_arn" {
  description = "The ARN of the load balancer"
  value       = aws_lb.app.arn
}

output "instance_ids" {
  description = "IDs of the web instances"
  value       = [aws_instance.web1.id, aws_instance.web2.id]
}