variable "asg_name" {
  type = string
}

variable "instance_name" {
  type = string
}

variable "min_size" {
  type = number
}

variable "max_size" {
  type = number
}

variable "desired_capacity" {
  type = number
}

variable "subnet_ids" {
  type = list(string)
}

variable "launch_template_id" {
  type = string
}

variable "launch_template_version" {
  type = string
}

variable "target_group_arns" {
  type    = list(string)
  default = []
}

variable "health_check_type" {
  type    = string
  default = "ELB"
}

variable "health_check_grace_period" {
  type    = number
  default = 300
}

variable "default_instance_warmup" {
  type    = number
  default = 300
}

variable "scaling_policy_name" {
  type = string
}

variable "target_cpu_utilization" {
  type    = number
  default = 70
}