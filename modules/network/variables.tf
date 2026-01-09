variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "project_name" {
  description = "Project name to be used for tagging resources"
  type        = string
}
variable "public_subnet_1_cidr" {
  description = "Public 1 CIDR Block"
  type        = string
}
variable "public_subnet_2_cidr" {
  description = "Public 2 CIDR Block"
  type        = string
}
variable "private_subnet_1_cidr" {
  description = "Private 1 CIDR Block"
  type        = string
}
variable "private_subnet_2_cidr" {
  description = "Private 2 CIDR Block"
  type        = string
}

variable "region" {
  description = "AWS Region"
  type        = string
  default     = "us-east-1"
}
