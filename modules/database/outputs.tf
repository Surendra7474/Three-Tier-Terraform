output "db_subnet_group_name" {
  value = module.db_subnet_group.subnet_group_name
}

output "db_subnet_group_id" {
  value = module.db_subnet_group.subnet_group_id
}

output "db_instance_id" {
  value = module.rds.db_instance_id
}

output "db_instance_arn" {
  value = module.rds.db_instance_arn
}

output "db_identifier" {
  value = module.rds.db_identifier
}

output "db_endpoint" {
  value = module.rds.db_endpoint
}

output "db_address" {
  value = module.rds.db_address
}

output "db_port" {
  value = module.rds.db_port
}

output "db_name" {
  value = module.rds.db_name
}

output "db_username" {
  value = module.rds.db_username
}

output "db_secret_arn" {
  value = module.rds.db_secret_arn
}