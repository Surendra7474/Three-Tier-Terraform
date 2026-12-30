resource "aws_db_instance" "main" {

  identifier = var.identifier

  # Database Engine
  engine         = var.engine
  engine_version = var.engine_version
  instance_class = var.instance_class

  # Database Configuration
  db_name  = var.db_name
  username = var.username
  port     = var.port

  # Password Management
  manage_master_user_password = true

  # Storage Configuration
  allocated_storage     = var.allocated_storage
  max_allocated_storage = var.max_allocated_storage
  storage_type          = var.storage_type
  storage_encrypted     = var.storage_encrypted

  # Network Configuration
  db_subnet_group_name   = var.db_subnet_group_name
  vpc_security_group_ids = var.security_group_ids

  publicly_accessible = var.publicly_accessible

  # High Availability
  multi_az = var.multi_az

  # Backup Configuration
  backup_retention_period = var.backup_retention_period

  # Maintenance
  auto_minor_version_upgrade = true

  # Deletion Configuration
  deletion_protection       = var.deletion_protection
  skip_final_snapshot       = var.skip_final_snapshot
  final_snapshot_identifier = var.final_snapshot_identifier

  tags = {
    Name = var.identifier
  }
}