terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket = "devops-na-cloud-jdc-remote-bucket"
    key    = "eks-cluster/terraform.tfstate"
    region = "us-east-1"
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.assume_role.region
  assume_role {
    role_arn = var.assume_role.arn
  }
  default_tags {
    tags = var.tags
  }
}
