variable "subnet_group_name" {
  type = string
}

variable "subnet_group_description" {
  type    = string
  default = "Managed by Terraform"
}

variable "subnet_ids" {
  type = list(string)
}