variable "private_subnet_ids" {
  type = map(string)
}

variable "rds_security_group_id" {
  type = string
}

variable "database" {
  type = object({

    subnet_group_name        = string
    subnet_group_description = string
    subnet_keys              = list(string)

    identifier     = string
    engine         = string
    engine_version = string
    instance_class = string

    db_name  = string
    username = string
    port     = number

    allocated_storage     = number
    max_allocated_storage = number
    storage_type          = string
    storage_encrypted     = bool

    publicly_accessible = bool
    multi_az            = bool

    backup_retention_period = number

    deletion_protection       = bool
    skip_final_snapshot       = bool
    final_snapshot_identifier = optional(string, null)
  })
}