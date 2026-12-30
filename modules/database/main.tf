# DB Subnet Group Module
module "db_subnet_group" {
  source = "./modules/db-subnet-group"

  subnet_group_name        = var.database.subnet_group_name
  subnet_group_description = var.database.subnet_group_description

  subnet_ids = [
    for key in var.database.subnet_keys :
    var.private_subnet_ids[key]
  ]
}


# RDS Module
module "rds" {
  source = "./modules/rds"

  identifier = var.database.identifier

  engine         = var.database.engine
  engine_version = var.database.engine_version
  instance_class = var.database.instance_class

  db_name  = var.database.db_name
  username = var.database.username
  port     = var.database.port

  allocated_storage     = var.database.allocated_storage
  max_allocated_storage = var.database.max_allocated_storage
  storage_type          = var.database.storage_type
  storage_encrypted     = var.database.storage_encrypted

  db_subnet_group_name = module.db_subnet_group.subnet_group_name

  security_group_ids = [
    var.rds_security_group_id
  ]

  publicly_accessible = var.database.publicly_accessible

  multi_az = var.database.multi_az

  backup_retention_period = var.database.backup_retention_period

  deletion_protection       = var.database.deletion_protection
  skip_final_snapshot       = var.database.skip_final_snapshot
  final_snapshot_identifier = var.database.final_snapshot_identifier
}