variable "frontend_bucket_name" {
  type = string
}

variable "frontend_bucket_arn" {
  type = string
}

variable "frontend_bucket_domain_name" {
  type = string
}

variable "alb_dns_name" {
  type = string
}


variable "cloudfront" {

  type = object({

    name                = string
    enabled             = bool
    ipv6_enabled        = bool
    default_root_object = string
    price_class         = string

    oac_name          = string
    spa_function_name = string

    frontend_origin_id = string
    backend_origin_id  = string

    backend_origin_protocol_policy = string

    api_path_patterns = list(string)

    aliases = optional(list(string), [])

    acm_certificate_arn = optional(string, null)

    web_acl_arn = optional(string, null)

    wait_for_deployment = optional(bool, true)

  })
}

variable "enable_origin_protection" {
  type    = bool
  default = false
}

variable "origin_header_name" {
  type    = string
  default = "X-Origin-Verify"
}

variable "origin_header_value" {
  type      = string
  sensitive = true
  default   = null
}