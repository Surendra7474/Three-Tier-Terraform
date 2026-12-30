# ----------------------------------
# Blocklisted IP Set
# ----------------------------------

module "blocked_ips" {

  source = "./modules/ip-set"

  count = var.waf.enable_ip_blocklist ? 1 : 0

  name        = var.waf.ip_set.name
  description = var.waf.ip_set.description

  scope              = var.waf.scope
  ip_address_version = var.waf.ip_set.ip_address_version

  addresses = var.waf.ip_set.addresses
}


# ----------------------------------
# WAF Web ACL
# ----------------------------------

module "web_acl" {

  source = "./modules/web-acl"

  name        = var.waf.name
  description = var.waf.description
  scope       = var.waf.scope

  enable_ip_blocklist = var.waf.enable_ip_blocklist

  blocked_ip_set_arn = one(
    module.blocked_ips[*].ip_set_arn
  )

  managed_rules = var.waf.managed_rules

  rate_limit = var.waf.rate_limit
}