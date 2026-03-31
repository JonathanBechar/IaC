# Define the AWS region
variable "aws_region" {
  description = "The AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

# Define the EC2 instance type
variable "instance_type" {
  description = "The type of EC2 instance"
  type        = string
  default     = "t2.micro"
}

# Define a common project name for tagging
variable "project_name" {
  description = "The name of the project"
  type        = string
}