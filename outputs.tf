output "alb_dns" {
  description = "DNS Name of the Load Balancer"
  value = module.compute.alb_dns_name
}

output "rds_endpoint" {
  description = "Endpoint of the RDS Database"
  value = module.database.db_endpoint
}
