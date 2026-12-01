terraform {
  required_version = ">= 1.7.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-west-1"
}

module "vpc" {
  source = "../../modules/vpc"

  environment         = "dev"
  vpc_cidr            = "10.10.0.0/16"
  public_subnet_cidrs = ["10.10.1.0/24", "10.10.2.0/24"]
}

module "app_service" {
  source = "../../modules/app_service"

  environment       = "dev"
  vpc_id            = module.vpc.vpc_id
  bucket_prefix     = "demo-platform"
  enable_versioning = false
}
