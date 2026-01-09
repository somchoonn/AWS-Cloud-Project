variable "project_name" {
  description = "Project name for tagging"
  type        = string
}

variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
}
variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}
variable "route_table_ids" {
  description = "List of Route Table IDs for S3 Endpoint"
  type        = list(string)
}