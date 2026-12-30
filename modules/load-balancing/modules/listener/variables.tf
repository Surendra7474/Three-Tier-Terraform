variable "load_balancer_arn" {
  type = string
}

variable "port" {
  type = number
}

variable "protocol" {
  type    = string
  default = "HTTP"
}

variable "target_group_arn" {
  type = string
}

variable "certificate_arn" {
  type    = string
  default = null
}

variable "ssl_policy" {
  type    = string
  default = "ELBSecurityPolicy-TLS13-1-2-2021-06"
}

variable "enable_origin_protection" {
  description = "Restrict requests using CloudFront origin header"
  type        = bool
  default     = false
}