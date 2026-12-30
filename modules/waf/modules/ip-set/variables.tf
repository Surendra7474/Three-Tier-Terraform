variable "name" {
  type = string
}

variable "description" {
  type    = string
  default = "Managed by Terraform"
}

variable "scope" {
  type = string
}

variable "ip_address_version" {
  type    = string
  default = "IPV4"
}

variable "addresses" {
  type    = list(string)
  default = []
}