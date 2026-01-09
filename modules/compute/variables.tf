variable "project_name" {
  type = string
}

variable "vpc_id" {
  description = "VPC ID for Target Group"
  type        = string
}

variable "key_name" {
  description = "Name of the SSH Key Pair"
  type        = string
  default     = "vockey"
}

variable "iam_instance_profile" {
  description = "IAM Profile for EC2"
  type        = string
  default     = "LabInstanceProfile"
}

# network module
variable "public_subnet_ids" {
  type = list(string)
}
variable "private_subnet_ids" {
  type = list(string)
}

# security module
variable "bastion_sg_id" { type = string }
variable "alb_sg_id" { type = string }
variable "ec2_sg_id" { type = string }
