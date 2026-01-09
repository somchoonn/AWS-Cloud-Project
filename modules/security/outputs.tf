output "alb_sg_id" {
  description = "ID of the ALB Security Group"
  value       = aws_security_group.alb_sg.id
}

output "ec2_sg_id" {
  description = "ID of the EC2/App Security Group"
  value       = aws_security_group.ec2_sg.id
}

output "bastion_sg_id" {
  description = "ID of the Bastion Security Group"
  value       = aws_security_group.bastion_sg.id
}

output "rds_sg_id" {
  description = "ID of the RDS Security Group"
  value       = aws_security_group.rds_sg.id
}

output "waf_arn" {
  description = "ARN of the WAF Web ACL"
  value       = aws_wafv2_web_acl.app_waf.arn
}