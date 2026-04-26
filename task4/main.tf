terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0" ## due to some errors i moved to 6 from 5, so if needed run terraform init -upgrade 
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "vpc_ec2_lb" {
  source = "./modules/vpc_ec2_lb"

  vpc_cidr            = var.vpc_cidr
  subnet_count        = var.subnet_count
  instance_type       = var.instance_type
  associate_public_ip = var.associate_public_ip
  max_instances       = var.max_instances
  min_instances       = var.min_instances
}

output "ec2_public_ip"    { value = module.vpc_ec2_lb.ec2_public_ip }
output "alb_dns_name"       { value = module.vpc_ec2_lb.alb_dns_name }