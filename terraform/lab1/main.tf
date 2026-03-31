# Configure the Terraform settings and required providers
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

# Fetch the latest Amazon Linux 2 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

resource "aws_default_vpc" "default" {} 

# Create a basic EC2 instance
resource "aws_instance" "web_server" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"

depends_on = [aws_default_vpc.default] 

  tags = {
    Name    = "acme-web-server"
    Project = "acme-infrastructure"
  }
}

# Created S3 Bucket
resource "aws_s3_bucket" "my_lab_bucket" {
  bucket = "jblabs-ran-unique-12345" # Reminder: Must be unique!

  tags = {
    Name        = "My Terraform Bucket"
    Environment = "Dev"
  }
}