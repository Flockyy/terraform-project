# Main Terraform configuration file

terraform {
  required_version = ">= 1.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Example: S3 bucket resource
resource "aws_s3_bucket" "example" {
  bucket = "${var.project_name}-example-bucket"
  
  tags = {
    Name        = "Example Bucket"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Example: S3 bucket versioning
resource "aws_s3_bucket_versioning" "example" {
  bucket = aws_s3_bucket.example.id
  
  versioning_configuration {
    status = "Enabled"
  }
}
