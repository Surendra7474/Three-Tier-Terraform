variable "launch_template_name" {
  type = string
}

variable "instance_name" {
  type = string
}

variable "ami_id" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "key_name" {
  type = string
}

variable "iam_instance_profile_name" {
  type = string
}

variable "security_group_ids" {
  type = list(string)
}

variable "root_device_name" {
  type    = string
  default = "/dev/xvda"
}

variable "volume_size" {
  type    = number
  default = 10
}

variable "volume_type" {
  type    = string
  default = "gp3"
}

variable "detailed_monitoring" {
  type    = bool
  default = false
}

variable "user_data" {
  type    = string
  default = null
}