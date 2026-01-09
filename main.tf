module "network" {
  source = "./modules/network"
  vpc_cidr     = "10.0.0.0/16"
  project_name = "aws-project"
  public_subnet_1_cidr = "10.0.1.0/24"
  public_subnet_2_cidr = "10.0.2.0/24"
  private_subnet_1_cidr = "10.0.11.0/24"
  private_subnet_2_cidr = "10.0.12.0/24"
}
module "security" {
  source = "./modules/security"
  project_name = module.network.project_name
  vpc_id       = module.network.vpc_id
}
module "compute" {
  source = "./modules/compute"
  project_name = module.network.project_name
  vpc_id       = module.network.vpc_id
  public_subnet_ids  = module.network.public_subnet_ids
  private_subnet_ids = module.network.private_subnet_ids
  alb_sg_id     = module.security.alb_sg_id
  ec2_sg_id     = module.security.ec2_sg_id
  bastion_sg_id = module.security.bastion_sg_id
}
module "database" {
  source = "./modules/database"
  project_name = module.network.project_name
  private_subnet_ids = module.network.private_subnet_ids
  rds_sg_id = module.security.rds_sg_id
}
module "storage" {
  source = "./modules/storage"
  project_name = module.network.project_name
  bucket_name = "somchoon-chanokchon-s3-test"
  vpc_id       = module.network.vpc_id
  route_table_ids = module.network.private_aws_route_table
}
resource "aws_wafv2_web_acl_association" "alb_assoc" {
  resource_arn = module.compute.alb_arn
  web_acl_arn  = module.security.waf_arn
}
