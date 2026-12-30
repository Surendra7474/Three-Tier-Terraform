# AWS Region
variable "region" {
  description = "AWS region for infrastructure deployment"
  type        = string
}

# VPC Configuration
variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  type        = string
}

# Public Subnets
variable "public_subnets" {
  description = "Configuration of public subnets"

  type = map(object({
    cidr_block        = string
    availability_zone = string
    subnet_name       = string
  }))
}

# Private Subnets
variable "private_subnets" {
  description = "Configuration of private subnets"

  type = map(object({
    cidr_block        = string
    availability_zone = string
    subnet_name       = string
    route_table_name  = string
  }))
}

# Internet Gateway
variable "igw_name" {
  description = "Name of the Internet Gateway"
  type        = string
}

# Public Route Table
variable "route_table_name" {
  description = "Name of the public route table"
  type        = string
}

# VPC Endpoint
variable "endpoint_name" {
  description = "Name of the S3 VPC Gateway Endpoint"
  type        = string
}

# Security Groups
variable "security_groups" {
  description = "Configuration of application security groups"

  type = map(object({

    name        = string
    description = string

    ingress_rules = list(object({
      description = string
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = optional(list(string), [])
      source_sg   = optional(string, null)
    }))

    egress_rules = list(object({
      description = string
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = optional(list(string), [])
    }))

  }))
}


# CloudFront Managed Prefix List
variable "cloudfront_prefix_list_name" {
  description = "AWS managed CloudFront origin-facing prefix list name"
  type        = string
}

# KEY PAIR CONFIGURATION
variable "key_pair_name" {
  description = "Name of the EC2 key pair"
  type        = string
}

variable "public_key_path" {
  description = "Path to the public SSH key"
  type        = string
}

# IAM CONFIGURATION
variable "iam" {
  type = object({
    role_name             = string
    instance_profile_name = string
    trusted_service       = string
    policy_arns           = list(string)
  })
}

# EC2 INSTANCE CONNECT ENDPOINT CONFIGURATION
variable "ec2_instance_connect" {
  description = "EC2 Instance Connect Endpoint configuration"

  type = object({
    endpoint_name      = string
    subnet_key         = string
    preserve_client_ip = bool
  })
}

# Public EC2 Instances
variable "public_instances" {
  type = map(object({
    instance_name = string
    ami_id        = string
    instance_type = string
    subnet_key    = string
    volume_size   = number
    volume_type   = string
  }))
}

# Private EC2 Instances
variable "private_instances" {
  type = map(object({
    instance_name = string
    ami_id        = string
    instance_type = string
    subnet_key    = string
    volume_size   = number
    volume_type   = string
  }))
}

# Database Configuration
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

# S3 Bucket Configuration
variable "s3_buckets" {

  type = map(object({

    bucket_name        = string
    force_destroy      = bool
    versioning_enabled = bool

  }))
}

# Target Group Configuration
variable "target_group" {

  type = object({

    name                 = string
    port                 = number
    protocol             = string
    target_type          = string
    deregistration_delay = number

    health_check = object({

      path                = string
      protocol            = string
      port                = string
      interval            = number
      timeout             = number
      healthy_threshold   = number
      unhealthy_threshold = number
      matcher             = string

    })
  })
}


# Application Load Balancer Configuration
variable "alb" {

  type = object({

    name                = string
    internal            = bool
    subnet_keys         = list(string)
    deletion_protection = bool
    idle_timeout        = number

  })
}


# Listener Configuration
variable "listeners" {

  type = map(object({

    port            = number
    protocol        = string
    certificate_arn = optional(string, null)

    ssl_policy = optional(
      string,
      "ELBSecurityPolicy-TLS13-1-2-2021-06"
    )

  }))
}

variable "enable_autoscaling" {
  type    = bool
  default = false
}

variable "backend_user_data_path" {
  type    = string
  default = null
}


# Launch Template Configuration
variable "launch_template" {

  type = object({

    name                = string
    instance_name       = string
    ami_id              = string
    instance_type       = string
    root_device_name    = string
    volume_size         = number
    volume_type         = string
    detailed_monitoring = bool

  })
}

# Auto Scaling Configuration
variable "autoscaling" {

  type = object({

    name                      = string
    min_size                  = number
    max_size                  = number
    desired_capacity          = number
    subnet_keys               = list(string)
    health_check_type         = string
    health_check_grace_period = number
    default_instance_warmup   = number
    scaling_policy_name       = string
    target_cpu_utilization    = number

  })
}

# CloudFront Configuration
variable "cloudfront" {

  type = object({

    name                = string
    enabled             = bool
    ipv6_enabled        = bool
    default_root_object = string
    price_class         = string

    oac_name          = string
    spa_function_name = string

    frontend_origin_id = string
    backend_origin_id  = string

    backend_origin_protocol_policy = string

    api_path_patterns = list(string)

    aliases = optional(list(string), [])

    acm_certificate_arn = optional(string, null)

    web_acl_arn = optional(string, null)

    wait_for_deployment = optional(bool, true)

  })
}

# DNS Configuration

variable "dns" {

  type = object({

    domain_name   = string
    description   = string
    force_destroy = bool

    records = map(object({

      name = string
      type = string

      ttl          = optional(number, 300)
      records      = optional(list(string), null)
      alias_target = optional(string, null)

    }))
  })
}

# ACM Certificates Configuration

variable "certificates" {

  type = object({

    cloudfront = object({

      name                      = string
      domain_name               = string
      subject_alternative_names = optional(list(string), [])

    })

    alb = object({

      name                      = string
      domain_name               = string
      subject_alternative_names = optional(list(string), [])

    })

  })
}

# WAF Configuration
variable "waf" {

  type = object({

    name        = string
    description = string
    scope       = string

    enable_ip_blocklist = bool

    ip_set = object({

      name               = string
      description        = string
      ip_address_version = string
      addresses          = list(string)

    })

    managed_rules = map(object({

      name        = string
      vendor_name = string
      priority    = number
      action      = string

    }))

    rate_limit = object({

      enabled               = bool
      priority              = number
      limit                 = number
      evaluation_window_sec = number
      action                = string

    })
  })
}

variable "enable_waf" {
  type    = bool
  default = false
}

variable "enable_origin_protection" {
  description = "Enable CloudFront to ALB origin protection"
  type        = bool
  default     = false
}

variable "origin_header_name" {
  description = "Custom CloudFront origin header name"
  type        = string
  default     = "X-Origin-Verify"
}

variable "origin_secret_length" {
  description = "Length of randomly generated origin secret"
  type        = number
  default     = 48
}

variable "origin_rule_priority" {
  description = "Priority of ALB origin verification rule"
  type        = number
  default     = 100
}