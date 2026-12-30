variable "domain_name" {
  type = string
}

variable "description" {
  type    = string
  default = "Managed by Terraform"
}

variable "force_destroy" {
  type    = bool
  default = false
}