terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# ============================================================
# VPC
# ============================================================

module "vpc" {
  source = "../../modules/vpc"

  environment = var.environment

  vpc_cidr = "10.10.0.0/16"

  availability_zones = [
    "ap-south-1a",
    "ap-south-1b"
  ]

  public_subnet_cidrs = [
    "10.10.1.0/24",
    "10.10.2.0/24"
  ]

  private_subnet_cidrs = [
    "10.10.11.0/24",
    "10.10.12.0/24"
  ]
}

# ============================================================
# SECURITY GROUPS
# ============================================================

module "security_groups" {
  source = "../../modules/security-groups"

  environment = var.environment
  vpc_id      = module.vpc.vpc_id
}

# ============================================================
# ECR
# ============================================================

module "ecr" {
  source = "../../modules/ecr"

  environment = var.environment
}

# ============================================================
# IAM
# ============================================================

module "iam" {
  source = "../../modules/iam"

  environment = var.environment
}

# ============================================================
# CLOUDWATCH
# ============================================================

module "cloudwatch" {
  source = "../../modules/cloudwatch"

  environment = var.environment
}

# ============================================================
# RDS
# ============================================================

module "rds" {
  source = "../../modules/rds"

  environment = var.environment

  private_subnet_ids = module.vpc.private_subnet_ids

  security_group_id = module.security_groups.rds_security_group_id
}

# ============================================================
# ALB
# ============================================================

module "alb" {
  source = "../../modules/alb"

  environment = var.environment

  vpc_id = module.vpc.vpc_id

  public_subnet_ids = module.vpc.public_subnet_ids

  alb_security_group_id = module.security_groups.alb_security_group_id
}
module "ecs" {
  source = "../../modules/ecs"

  environment = var.environment
  aws_region  = var.aws_region

  # Networking
  private_subnet_ids = module.vpc.private_subnet_ids

  # Security Group
  ecs_security_group_id = module.security_groups.ecs_security_group_id

  # IAM
  ecs_task_execution_role_arn = module.iam.ecs_task_execution_role_arn
  ecs_task_role_arn           = module.iam.ecs_task_role_arn

  # ECR
  frontend_repository_url = module.ecr.frontend_repository_url
  backend_repository_url  = module.ecr.backend_repository_url

  # CloudWatch
  frontend_log_group_name = module.cloudwatch.frontend_log_group_name
  backend_log_group_name  = module.cloudwatch.backend_log_group_name

  # ALB Target Groups
  frontend_target_group_arn = module.alb.frontend_target_group_arn
  backend_target_group_arn  = module.alb.backend_target_group_arn

  # RDS
  rds_endpoint = module.rds.db_endpoint
  db_name      = module.rds.db_name
  db_username  = module.rds.db_username
  db_password  = var.db_password
}