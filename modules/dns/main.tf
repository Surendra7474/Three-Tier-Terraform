# Create Public Hosted Zone

module "hosted_zone" {

  source = "./modules/hosted-zone"

  domain_name   = var.dns.domain_name
  description   = var.dns.description
  force_destroy = var.dns.force_destroy
}


# Available Alias Targets

locals {

  alias_targets = {

    cloudfront = {
      name                   = var.cloudfront_domain_name
      zone_id                = var.cloudfront_hosted_zone_id
      evaluate_target_health = false
    }

    alb = {
      name                   = var.alb_dns_name
      zone_id                = var.alb_zone_id
      evaluate_target_health = true
    }
  }
}


# Create DNS Records

module "dns_records" {

  source = "./modules/dns-record"

  for_each = var.dns.records

  zone_id = module.hosted_zone.zone_id

  record_name = each.value.name
  record_type = each.value.type

  ttl     = each.value.ttl
  records = each.value.records

  alias = each.value.alias_target == null ? null : (
    local.alias_targets[each.value.alias_target]
  )
}