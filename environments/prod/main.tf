terraform {
  required_version = ">= 1.7.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Example remote state configuration with S3 + DynamoDB state locking:
  # backend "s3" {
  #   bucket         = "demo-terraform-state-prod"
  #   key            = "prod/terraform.tfstate"
  #   region         = "eu-west-1"
  #   dynamodb_table = "terraform-state-locks"
  #   encrypt        = true
  # }
}

provider "aws" {
  region = "eu-west-1"
}

module "vpc" {
  source = "../../modules/vpc"

  environment         = "prod"
  vpc_cidr            = "10.20.0.0/16"
  public_subnet_cidrs = ["10.20.1.0/24", "10.20.2.0/24"]
}

module "app_service" {
  source = "../../modules/app_service"

  environment       = "prod"
  vpc_id            = module.vpc.vpc_id
  bucket_prefix     = "demo-platform"
  enable_versioning = true
}
