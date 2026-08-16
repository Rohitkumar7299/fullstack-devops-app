output "vpc_id" {
  description = "ID of the development VPC"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of public subnets"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of private subnets"
  value       = module.vpc.private_subnet_ids
}

output "alb_security_group_id" {
  description = "Security group ID for ALB"
  value       = module.security_groups.alb_security_group_id
}

output "ecs_security_group_id" {
  description = "Security group ID for ECS"
  value       = module.security_groups.ecs_security_group_id
}

output "rds_security_group_id" {
  description = "Security group ID for RDS"
  value       = module.security_groups.rds_security_group_id
}
output "frontend_repository_url" {
  value = module.ecr.frontend_repository_url
}

output "backend_repository_url" {
  value = module.ecr.backend_repository_url
}
output "ecs_task_execution_role_arn" {
  value = module.iam.ecs_task_execution_role_arn
}

output "ecs_task_role_arn" {
  value = module.iam.ecs_task_role_arn
}
output "frontend_log_group_name" {
  value = module.cloudwatch.frontend_log_group_name
}

output "backend_log_group_name" {
  value = module.cloudwatch.backend_log_group_name
}
output "db_instance_identifier" {
  value = module.rds.db_instance_identifier
}

output "db_endpoint" {
  value = module.rds.db_endpoint
}

output "db_port" {
  value = module.rds.db_port
}

output "db_name" {
  value = module.rds.db_name
}

output "db_secret_arn" {
  value     = module.rds.db_secret_arn
  sensitive = true
}
output "ecs_cluster_name" {
  value = module.ecs.cluster_name
}

output "ecs_cluster_id" {
  value = module.ecs.cluster_id
}

output "frontend_task_definition_arn" {
  value = module.ecs.frontend_task_definition_arn
}

output "backend_task_definition_arn" {
  value = module.ecs.backend_task_definition_arn
}
output "alb_dns_name" {
  value = module.alb.alb_dns_name
}

output "alb_arn" {
  value = module.alb.alb_arn
}

output "frontend_target_group_arn" {
  value = module.alb.frontend_target_group_arn
}

output "backend_target_group_arn" {
  value = module.alb.backend_target_group_arn
}