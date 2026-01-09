resource "aws_s3_bucket" "app" {
  bucket        = var.bucket_name
  force_destroy = true
  tags          = { Name = "${var.project_name}-s3-bucket" }
}

resource "aws_s3_bucket_lifecycle_configuration" "lifecycle" {
  bucket = aws_s3_bucket.app.id
  rule {
    id     = "move-to-glacier"
    status = "Enabled"

    filter {
      prefix = ""
    }

    transition {
      days          = 180
      storage_class = "GLACIER"
    }

    expiration {
      days = 3650
    }
  }
}

resource "aws_vpc_endpoint" "s3" {
  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.us-east-1.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids = var.route_table_ids
  tags = {
    Name = "s3-endpoint"
  }
}
