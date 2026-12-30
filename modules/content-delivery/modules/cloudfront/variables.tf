variable "distribution_name" {
  type = string
}

variable "enabled" {
  type    = bool
  default = true
}

variable "ipv6_enabled" {
  type    = bool
  default = true
}

variable "default_root_object" {
  type    = string
  default = "index.html"
}

variable "price_class" {
  type    = string
  default = "PriceClass_All"
}


# Frontend Origin

variable "frontend_domain_name" {
  type = string
}

variable "frontend_origin_id" {
  type = string
}

variable "oac_id" {
  type = string
}


# Backend Origin

variable "backend_domain_name" {
  type = string
}

variable "backend_origin_id" {
  type = string
}

variable "backend_origin_protocol_policy" {
  type    = string
  default = "http-only"
}

variable "api_path_patterns" {
  type    = list(string)
  default = ["/api", "/api/*"]
}


# Cache Policies

variable "frontend_cache_policy_id" {
  type = string
}

variable "backend_cache_policy_id" {
  type = string
}

variable "backend_origin_request_policy_id" {
  type = string
}


# CloudFront Function

variable "spa_function_arn" {
  type = string
}


# Custom Domain and Certificate

variable "aliases" {
  type    = list(string)
  default = []
}

variable "acm_certificate_arn" {
  type    = string
  default = null
}


# WAF

variable "web_acl_arn" {
  type    = string
  default = null
}


# Deployment

variable "wait_for_deployment" {
  type    = bool
  default = true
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