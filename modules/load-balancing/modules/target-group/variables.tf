variable "target_group_name" {
  type = string
}

variable "port" {
  type = number
}

variable "protocol" {
  type    = string
  default = "HTTP"
}

variable "target_type" {
  type    = string
  default = "instance"
}

variable "vpc_id" {
  type = string
}

variable "targets" {
  type    = map(string)
  default = {}
}

variable "deregistration_delay" {
  type    = number
  default = 30
}

variable "health_check" {
  type = object({

    path                = string
    protocol            = string
    port                = string
    interval            = number
    timeout             = number
    healthy_threshold   = number
    unhealthy_threshold = number
    matcher             = string

  })
}