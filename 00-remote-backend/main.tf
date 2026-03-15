terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket = "devops-na-cloud-jdc-remote-bucket"
    key    = "networking/terraform.tfstate"
    region = "us-east-1"
    dynamodb_table = var.remote_backend.dynamodb_table_name
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.assume_role.region
  default_tags {
    tags = var.tags
  }
  assume_role {
    role_arn = var.assume_role.arn
  }
}

