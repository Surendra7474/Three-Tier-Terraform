
# NETWORK MODULE
module "network" {
  source = "./modules/network"

  region           = var.region
  vpc_name         = var.vpc_name
  vpc_cidr_block   = var.vpc_cidr_block
  public_subnets   = var.public_subnets
  private_subnets  = var.private_subnets
  igw_name         = var.igw_name
  route_table_name = var.route_table_name
  endpoint_name    = var.endpoint_name
}

# Security Module
module "security" {
  source = "./modules/security"

  vpc_id             = module.network.vpc_id
  private_subnet_ids = module.network.private_subnet_ids

  security_groups = var.security_groups

  cloudfront_prefix_list_name = var.cloudfront_prefix_list_name

  key_pair_name   = var.key_pair_name
  public_key_path = var.public_key_path

  iam = var.iam

  ec2_instance_connect = var.ec2_instance_connect

  artifact_bucket_arn = module.storage.bucket_arns["backend"]
}

# Compute Module
module "compute" {

  source = "./modules/compute"

  public_instances  = var.public_instances
  private_instances = var.private_instances

  public_subnet_ids  = module.network.public_subnet_ids
  private_subnet_ids = module.network.private_subnet_ids

  bastion_security_group_id = module.security.bastion_security_group_id

  ec2_security_group_id = module.security.ec2_security_group_id

  key_pair_name = module.security.key_pair_name

  iam_instance_profile_name = module.security.iam_instance_profile_name

  # Auto Scaling Configuration
  enable_autoscaling = var.enable_autoscaling

  launch_template = var.launch_template
  autoscaling     = var.autoscaling

  target_group_arns = var.enable_autoscaling ? [
    module.load_balancing.target_group_arn
  ] : []

  backend_user_data = var.backend_user_data_path == null ? null : file(
    "${path.root}/${var.backend_user_data_path}"
  )

  depends_on = [
    module.security
  ]
}

# Database Module
module "database" {
  source = "./modules/database"

  database = var.database

  private_subnet_ids = module.network.private_subnet_ids

  rds_security_group_id = module.security.rds_security_group_id
}

# Storage Module
module "storage" {

  source = "./modules/storage"

  s3_buckets = var.s3_buckets
}

# Load Balancing Module
module "load_balancing" {

  source = "./modules/load-balancing"

  vpc_id = module.network.vpc_id

  public_subnet_ids = module.network.public_subnet_ids

  private_instance_ids = var.enable_autoscaling ? {} : module.compute.private_instance_ids

  alb_security_group_id = module.security.alb_security_group_id

  target_group = var.target_group

  alb = var.alb

  listeners = {
    for key, listener in var.listeners :
    key => merge(listener, {
      certificate_arn = (
        listener.protocol == "HTTPS"
        ? module.certificates.alb_certificate_arn
        : null
      )
    })
  }

  enable_origin_protection = var.enable_origin_protection
  origin_header_name       = var.origin_header_name

  origin_header_value = one(
    random_password.origin_secret[*].result
  )

  origin_rule_priority = var.origin_rule_priority
}

# Content Delivery Module

module "content_delivery" {

  source = "./modules/content-delivery"

  cloudfront = merge(var.cloudfront, {
    acm_certificate_arn = module.certificates.cloudfront_certificate_arn

    web_acl_arn = one(module.waf[*].web_acl_arn)
  })

  frontend_bucket_name = (
    module.storage.bucket_names["frontend"]
  )

  frontend_bucket_arn = (
    module.storage.bucket_arns["frontend"]
  )

  frontend_bucket_domain_name = (
    module.storage.bucket_regional_domain_names["frontend"]
  )

  alb_dns_name = var.certificates.alb.domain_name

  enable_origin_protection = var.enable_origin_protection
  origin_header_name       = var.origin_header_name

  origin_header_value = one(
    random_password.origin_secret[*].result
  )
}

# DNS Module
module "dns" {

  source = "./modules/dns"

  dns = var.dns

  cloudfront_domain_name = (
    module.content_delivery.distribution_domain_name
  )

  cloudfront_hosted_zone_id = (
    module.content_delivery.distribution_hosted_zone_id
  )

  alb_dns_name = module.load_balancing.alb_dns_name

  alb_zone_id = module.load_balancing.alb_zone_id
}

# ----------------------------------
# ACM Certificates Module
# ----------------------------------

module "certificates" {

  source = "./modules/certificates"

  providers = {

    aws = aws

    aws.us_east_1 = aws.us_east_1

  }

  zone_id = module.dns.zone_id

  certificates = var.certificates
}

# ----------------------------------
# WAF Module
# ----------------------------------

module "waf" {

  source = "./modules/waf"

  count = var.enable_waf ? 1 : 0

  providers = {
    aws = aws.us_east_1
  }

  waf = var.waf
}

resource "random_password" "origin_secret" {

  count = var.enable_origin_protection ? 1 : 0

  length  = var.origin_secret_length
  special = false

  upper   = true
  lower   = true
  numeric = true
}