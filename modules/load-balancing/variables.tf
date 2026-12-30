variable "vpc_id" {
  type = string
}

variable "public_subnet_ids" {
  type = map(string)
}

variable "private_instance_ids" {
  type = map(string)
}

variable "alb_security_group_id" {
  type = string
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


# ALB Configuration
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

variable "enable_origin_protection" {
  type    = bool
  default = false
}

variable "origin_header_name" {
  type    = string
  default = "X-Origin-Verify"
}

variable "origin_header_value" {
  type      = string
  sensitive = true
  default   = null
}

variable "origin_rule_priority" {
  type    = number
  default = 100
}