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

variable "public_subnet_ids" {
  type = map(string)
}

variable "private_subnet_ids" {
  type = map(string)
}

variable "bastion_security_group_id" {
  type = string
}

variable "ec2_security_group_id" {
  type = string
}

variable "key_pair_name" {
  type = string
}

variable "iam_instance_profile_name" {
  type = string
}

variable "enable_autoscaling" {
  type    = bool
  default = false
}

variable "target_group_arns" {
  type    = list(string)
  default = []
}

variable "backend_user_data" {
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

  validation {

    condition = (
      var.autoscaling.min_size <= var.autoscaling.desired_capacity &&
      var.autoscaling.desired_capacity <= var.autoscaling.max_size
    )

    error_message = "Desired capacity must be between minimum and maximum capacity."
  }
}