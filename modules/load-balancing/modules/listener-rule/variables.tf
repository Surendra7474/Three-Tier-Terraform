variable "listener_arn" {
  type = string
}

variable "priority" {
  type    = number
  default = 100
}

variable "target_group_arn" {
  type = string
}

variable "header_name" {
  type = string
}

variable "header_value" {
  type      = string
  sensitive = true
}

variable "rule_name" {
  type = string
}