provider "aws" {
  region = "us-east-1"
}

# 1. Create the S3 Bucket
resource "aws_s3_bucket" "terraform_state" {
  bucket        = "jblabs-tf-state-${random_id.suffix.hex}"
  force_destroy = true 
}

# 2. Enable Versioning (Crucial for state recovery)
resource "aws_s3_bucket_versioning" "enabled" {
  bucket = aws_s3_bucket.terraform_state.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "random_id" "suffix" {
  byte_length = 4
}

output "state_bucket_name" {
  value = aws_s3_bucket.terraform_state.bucket
}
