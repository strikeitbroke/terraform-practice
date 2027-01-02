terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket         = "learner-state-tf-2026"
    key            = "dev/terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "learner-tflock"
    encrypt        = true
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-2"
}

module "vpc_dev" {
  source       = "../../modules/network"
  vpc_cidr     = var.vpc_cidr
  network_name = var.network_name
}
module "server_dev" {
  source    = "../../modules/server"
  subnet_id = module.vpc_dev.subnet_ids[0]
  vpc_id    = module.vpc_dev.vpc_id
  message   = "Hello world from dev!!"
  name      = "learner-dev"
}
