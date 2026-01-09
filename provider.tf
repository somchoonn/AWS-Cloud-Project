terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
provider "aws" {
  access_key = "KEY"
  secret_key = "KEY"
  token      = "KEY"
  region     = "KEY"
}
