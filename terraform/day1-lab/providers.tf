terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "jblabs-tf-state-0accb9ae"
    key            = "dev/web-server/terraform.tfstate"
    region         = "us-east-1"
  }
}