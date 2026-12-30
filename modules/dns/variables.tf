variable "dns" {

  type = object({

    domain_name   = string
    description   = string
    force_destroy = bool

    records = map(object({

      name = string
      type = string

      ttl          = optional(number, 300)
      records      = optional(list(string), null)
      alias_target = optional(string, null)

    }))
  })
}


variable "cloudfront_domain_name" {
  type = string
}


variable "cloudfront_hosted_zone_id" {
  type = string
}


variable "alb_dns_name" {
  type = string
}


variable "alb_zone_id" {
  type = string
}