terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "terraform_state" {
  bucket = "neo-practicing-eks-with-terraform"

  lifecycle {
    prevent_destroy = false
  }
}


terraform {
  backend "s3" {
    bucket       = "neo-practicing-eks-with-terraform"
    key          = "dev/terraform-state-file"
    encrypt = true
    use_lockfile = true
    region       = "us-east-1"
  }
}
