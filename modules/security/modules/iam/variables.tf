variable "role_name" {
  type = string
}

variable "instance_profile_name" {
  type = string
}

variable "assume_role_policy" {
  type = string
}

variable "policy_arns" {
  type    = list(string)
  default = []
}

variable "inline_policies" {
  type    = map(string)
  default = {}
}