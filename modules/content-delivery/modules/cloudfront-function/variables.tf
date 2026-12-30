variable "function_name" {
  type = string
}

variable "description" {
  type    = string
  default = "React SPA routing"
}

variable "runtime" {
  type    = string
  default = "cloudfront-js-2.0"
}

variable "function_code" {
  type = string
}