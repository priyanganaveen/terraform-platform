terraform {
  required_version = ">= 1.6.0"

  cloud {
    organization = "Test_solutions"

    workspaces {
      name = "foundation-prod"
    }
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = local.common_tags
  }
}

variable "aws_region" {
  description = "AWS region where resources will be created."
  type        = string
  default     = "ap-south-1"
}

variable "project" {
  description = "Project name used in resource names and tags."
  type        = string
  default     = "foundation"
}

variable "environment" {
  description = "Environment name."
  type        = string
  default     = "prod"

  validation {
    condition     = var.environment == "prod"
    error_message = "This folder is only for the prod environment."
  }
}

variable "owner" {
  description = "Owner tag value."
  type        = string
  default     = "priya"
}

variable "cost_center" {
  description = "Cost center tag value."
  type        = string
  default     = "production"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.30.0.0/16"
}

variable "enable_nat_gateway" {
  description = "Set true only when private subnets need outbound internet. NAT Gateway has hourly cost."
  type        = bool
  default     = true
}

variable "ec2_instance_type" {
  description = "Instance type for this environment."
  type        = string
  default     = "t3.medium"
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to SSH into EC2."
  type        = string
}

variable "monthly_budget_limit_usd" {
  description = "Monthly AWS Budget limit for this environment. Set to 0 to disable budget creation."
  type        = number
  default     = 50
}

variable "budget_alert_email" {
  description = "Email address for AWS Budget alerts. Leave empty until you are ready to create alerts."
  type        = string
  default     = ""
}

locals {
  name_prefix = "${var.project}-${var.environment}"

  common_tags = {
    Project     = var.project
    Environment = var.environment
    Owner       = var.owner
    CostCenter  = var.cost_center
  }
}

module "vpc" {
  source = "../../modules/vpc"

  name_prefix        = local.name_prefix
  vpc_cidr           = var.vpc_cidr
  enable_nat_gateway = var.enable_nat_gateway
  tags               = local.common_tags
}

module "iam" {
  source = "../../modules/iam"

  name_prefix = local.name_prefix
  tags        = local.common_tags
}

module "s3" {
  source = "../../modules/s3"

  name_prefix = local.name_prefix
  tags        = local.common_tags
}

module "cost_governance" {
  source = "../../modules/cost_governance"

  name_prefix              = local.name_prefix
  monthly_budget_limit_usd = var.monthly_budget_limit_usd
  budget_alert_email       = var.budget_alert_email
  tags                     = local.common_tags
}

module "ec2" {
  source = "../../modules/ec2"

  name_prefix          = local.name_prefix
  vpc_id               = module.vpc.vpc_id
  subnet_id            = module.vpc.public_subnet_ids[0]
  instance_type        = var.ec2_instance_type
  iam_instance_profile = module.iam.instance_profile_name
  allowed_ssh_cidr     = var.allowed_ssh_cidr
  tags                 = local.common_tags
}

output "vpc_id" {
  description = "Created VPC ID."
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs."
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs."
  value       = module.vpc.private_subnet_ids
}

output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance."
  value       = module.ec2.public_ip
}

output "s3_bucket_name" {
  description = "S3 bucket name."
  value       = module.s3.bucket_name
}

output "budget_name" {
  description = "AWS Budget name. Null when budget creation is disabled."
  value       = module.cost_governance.budget_name
}
