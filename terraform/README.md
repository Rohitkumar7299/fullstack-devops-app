# AWS deployment architecture

This folder is the infrastructure starting point. For a real production deployment, create:
- VPC with public/private subnets
- ALB in public subnets
- ECS Fargate services in private subnets
- RDS PostgreSQL in private subnets
- ECR repositories
- IAM task/execution roles
- CloudWatch logs
- Secrets Manager
- Security groups
- Route53 + ACM for HTTPS

Recommended environment separation:
terraform/environments/dev
terraform/environments/stage
terraform/environments/prod

Do not put database passwords or AWS access keys in Terraform files.
Use GitHub OIDC for CI/CD and AWS Secrets Manager for application secrets.
