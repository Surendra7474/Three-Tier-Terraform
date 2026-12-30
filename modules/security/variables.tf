# VPC ID
variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}


# Private Subnet IDs
variable "private_subnet_ids" {
  description = "Map of private subnet IDs"
  type        = map(string)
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


# CloudFront Prefix List
variable "cloudfront_prefix_list_name" {
  description = "AWS managed CloudFront origin-facing prefix list name"
  type        = string
}


# Key Pair Configuration
variable "key_pair_name" {
  description = "Name of the EC2 key pair"
  type        = string
}

variable "public_key_path" {
  description = "Path to the public SSH key"
  type        = string
}


# IAM Configuration
variable "iam" {
  type = object({
    role_name             = string
    instance_profile_name = string
    trusted_service       = string
    policy_arns           = list(string)
  })
}

variable "artifact_bucket_arn" {
  type = string
}

# EC2 Instance Connect Endpoint
variable "ec2_instance_connect" {
  description = "EC2 Instance Connect Endpoint configuration"

  type = object({
    endpoint_name      = string
    subnet_key         = string
    preserve_client_ip = bool
  })
}