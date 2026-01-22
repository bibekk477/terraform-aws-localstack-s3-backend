terraform {
     required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
    backend "s3" {
        bucket                      = "terraform-state-dev"
        key                         = "localstack/terraform.tfstate"
        region                      = "us-east-1"
        endpoint                    = "http://localhost:4566"
        skip_credentials_validation = true
        skip_metadata_api_check     = true
        skip_region_validation      = true
        skip_requesting_account_id  = true
        force_path_style            = true
        encrypt                     = false # LocalStack doesn't support encryption
        use_lockfile                = true
      }
    }

provider "aws" {
  region = var.aws_region

  # LocalStack credentials - safe for local development
  access_key = "test"
  secret_key = "test"

  # Skip all validation checks for LocalStack
  skip_credentials_validation = true
  skip_requesting_account_id  = true
  skip_metadata_api_check     = true
  skip_region_validation      = true

  # Point all services to LocalStack
  endpoints {
    ec2      = var.localstack_endpoint
    s3       = var.localstack_endpoint
    dynamodb = var.localstack_endpoint
    sts      = var.localstack_endpoint
    iam      = var.localstack_endpoint
  }

  default_tags {
    tags = {
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}

# main resources
resource "aws_instance" "web" {
  count         = var.instance_count
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "${var.environment}-ec2-${count.index + 1}"
  }

  lifecycle {
    create_before_destroy = true
  }
}
#commenting this cause we created s3 bucket for terraform state manually with :
#aws s3api create-bucket `--bucket terraform-state-dev `
# --endpoint-url http://localhost:4566 `
# --region us-east-1

# # S3 bucket for storing terraform state
# resource "aws_s3_bucket" "terraform_state" {
#   count         = var.enable_state_bucket ? 1 : 0
#   bucket        = "terraform-state-${var.environment}"
#   force_destroy = true

#   tags = {
#     Name = "terraform-state-bucket"
#   }
# }

# # Enable versioning on S3 bucket
# resource "aws_s3_bucket_versioning" "terraform_state_versioning" {
#   count  = var.enable_state_bucket ? 1 : 0
#   bucket = aws_s3_bucket.terraform_state[0].id

#   versioning_configuration {
#     status = "Enabled"
#   }
# }

# # Block public access
# resource "aws_s3_bucket_public_access_block" "terraform_state" {
#   count  = var.enable_state_bucket ? 1 : 0
#   bucket = aws_s3_bucket.terraform_state[0].id

#   block_public_acls       = true
#   block_public_policy     = true
#   ignore_public_acls      = true
#   restrict_public_buckets = true
# }

# # Enable encryption
# resource "aws_s3_bucket_server_side_encryption_configuration" "terraform_state" {
#   count  = var.enable_state_bucket ? 1 : 0
#   bucket = aws_s3_bucket.terraform_state[0].id

#   rule {
#     apply_server_side_encryption_by_default {
#       sse_algorithm = "AES256"
#     }
#   }
# }