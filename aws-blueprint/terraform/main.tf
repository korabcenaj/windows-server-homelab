terraform {
  required_version = ">= 1.3.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.4"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Auto-generate RSA Key Pair locally and register in AWS
resource "tls_private_key" "hybrid_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "generated_key" {
  key_name   = "${var.environment}-hybrid-key"
  public_key = tls_private_key.hybrid_key.public_key_openssh
}

resource "local_sensitive_file" "private_key_pem" {
  content         = tls_private_key.hybrid_key.private_key_pem
  filename        = "${path.module}/hybrid-key.pem"
  file_permission = "0600"
}

module "vpc" {
  source              = "./modules/vpc"
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  availability_zone   = var.availability_zone
  environment         = var.environment
}

module "security" {
  source              = "./modules/security"
  vpc_id              = module.vpc.vpc_id
  my_ip               = var.my_ip
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  environment         = var.environment
}

module "compute" {
  source            = "./modules/compute"
  public_subnet_id  = module.vpc.public_subnet_id
  private_subnet_id = module.vpc.private_subnet_id
  linux_sg_id       = module.security.linux_sg_id
  windows_sg_id     = module.security.windows_sg_id
  key_name          = aws_key_pair.generated_key.key_name
  instance_type     = var.instance_type
  environment       = var.environment
}

module "vpn" {
  source            = "./modules/vpn"
  vpc_id            = module.vpc.vpc_id
  private_subnet_id = module.vpc.private_subnet_id
  vpc_cidr          = var.vpc_cidr
  environment       = var.environment
}
