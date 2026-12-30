# VPC ID
output "vpc_id" {
  value = module.network.vpc_id
}

# Public Subnet IDs
output "public_subnet_ids" {
  value = module.network.public_subnet_ids
}

# Private Subnet IDs
output "private_subnet_ids" {
  value = module.network.private_subnet_ids
}

# Internet Gateway ID
output "igw_id" {
  value = module.network.igw_id
}

# Public Route Table ID
output "public_route_table_id" {
  value = module.network.public_route_table_id
}

# Private Route Table IDs
output "private_route_table_ids" {
  value = module.network.private_route_table_ids
}

# Security Group Outputs
output "alb_security_group_id" {
  value = module.security.alb_security_group_id
}

output "ec2_security_group_id" {
  value = module.security.ec2_security_group_id
}

output "rds_security_group_id" {
  value = module.security.rds_security_group_id
}

output "eice_security_group_id" {
  value = module.security.eice_security_group_id
}


# CloudFront Prefix List
output "cloudfront_prefix_list_id" {
  value = module.security.cloudfront_prefix_list_id
}


# Key Pair Outputs
output "key_pair_id" {
  value = module.security.key_pair_id
}

output "key_pair_name" {
  value = module.security.key_pair_name
}

output "key_pair_fingerprint" {
  value = module.security.key_pair_fingerprint
}


# IAM Outputs
output "iam_role_name" {
  value = module.security.iam_role_name
}

output "iam_role_arn" {
  value = module.security.iam_role_arn
}

output "iam_instance_profile_name" {
  value = module.security.iam_instance_profile_name
}

output "iam_instance_profile_arn" {
  value = module.security.iam_instance_profile_arn
}


# EC2 Instance Connect Endpoint Outputs
output "ec2_instance_connect_endpoint_id" {
  value = module.security.ec2_instance_connect_endpoint_id
}

output "ec2_instance_connect_endpoint_arn" {
  value = module.security.ec2_instance_connect_endpoint_arn
}

output "ec2_instance_connect_endpoint_dns" {
  value = module.security.ec2_instance_connect_endpoint_dns
}

output "bastion_security_group_id" {
  value = module.security.bastion_security_group_id
}

output "public_instance_ids" {
  value = module.compute.public_instance_ids
}

output "public_instance_ips" {
  value = module.compute.public_instance_ips
}

output "private_instance_ids" {
  value = module.compute.private_instance_ids
}

output "private_instance_ips" {
  value = module.compute.private_instance_ips
}

# Database Outputs

output "db_subnet_group_name" {
  value = module.database.db_subnet_group_name
}

output "db_instance_id" {
  value = module.database.db_instance_id
}

output "db_instance_arn" {
  value = module.database.db_instance_arn
}

output "db_identifier" {
  value = module.database.db_identifier
}

output "db_endpoint" {
  value = module.database.db_endpoint
}

output "db_address" {
  value = module.database.db_address
}

output "db_port" {
  value = module.database.db_port
}

output "db_name" {
  value = module.database.db_name
}

output "db_username" {
  value = module.database.db_username
}

output "db_secret_arn" {
  value = module.database.db_secret_arn
}

# Storage Outputs

output "s3_bucket_ids" {
  value = module.storage.bucket_ids
}

output "s3_bucket_names" {
  value = module.storage.bucket_names
}

output "s3_bucket_arns" {
  value = module.storage.bucket_arns
}

output "s3_bucket_domain_names" {
  value = module.storage.bucket_domain_names
}

output "s3_bucket_regional_domain_names" {
  value = module.storage.bucket_regional_domain_names
}

output "s3_bucket_regions" {
  value = module.storage.bucket_regions
}

# Target Group Outputs

output "target_group_arn" {
  value = module.load_balancing.target_group_arn
}

output "target_group_name" {
  value = module.load_balancing.target_group_name
}

output "registered_targets" {
  value = module.load_balancing.registered_targets
}


# Application Load Balancer Outputs

output "alb_arn" {
  value = module.load_balancing.alb_arn
}

output "alb_name" {
  value = module.load_balancing.alb_name
}

output "alb_dns_name" {
  value = module.load_balancing.alb_dns_name
}

output "alb_zone_id" {
  value = module.load_balancing.alb_zone_id
}

output "alb_arn_suffix" {
  value = module.load_balancing.alb_arn_suffix
}

output "listener_arns" {
  value = module.load_balancing.listener_arns
}

output "listener_ports" {
  value = module.load_balancing.listener_ports
}

output "listener_protocols" {
  value = module.load_balancing.listener_protocols
}

# Launch Template Outputs

output "launch_template_id" {
  value = module.compute.launch_template_id
}

output "launch_template_name" {
  value = module.compute.launch_template_name
}

output "launch_template_arn" {
  value = module.compute.launch_template_arn
}

output "launch_template_version" {
  value = module.compute.launch_template_version
}


# Auto Scaling Outputs

output "asg_id" {
  value = module.compute.asg_id
}

output "asg_name" {
  value = module.compute.asg_name
}

output "asg_arn" {
  value = module.compute.asg_arn
}

output "asg_min_size" {
  value = module.compute.asg_min_size
}

output "asg_max_size" {
  value = module.compute.asg_max_size
}

output "asg_desired_capacity" {
  value = module.compute.asg_desired_capacity
}

output "scaling_policy_arn" {
  value = module.compute.scaling_policy_arn
}

# CloudFront Outputs

output "cloudfront_distribution_id" {
  value = module.content_delivery.distribution_id
}

output "cloudfront_distribution_arn" {
  value = module.content_delivery.distribution_arn
}

output "cloudfront_domain_name" {
  value = module.content_delivery.distribution_domain_name
}

output "cloudfront_hosted_zone_id" {
  value = module.content_delivery.distribution_hosted_zone_id
}

output "cloudfront_status" {
  value = module.content_delivery.distribution_status
}

output "cloudfront_url" {
  value = module.content_delivery.distribution_url
}


# OAC Outputs

output "cloudfront_oac_id" {
  value = module.content_delivery.oac_id
}


# Function Outputs

output "cloudfront_spa_function_arn" {
  value = module.content_delivery.spa_function_arn
}

output "cloudfront_spa_function_name" {
  value = module.content_delivery.spa_function_name
}


# Bucket Policy Output

output "frontend_bucket_policy_id" {
  value = module.content_delivery.frontend_bucket_policy_id
}

# DNS Outputs

output "route53_zone_id" {
  value = module.dns.zone_id
}


output "route53_zone_name" {
  value = module.dns.zone_name
}


output "route53_zone_arn" {
  value = module.dns.zone_arn
}


output "route53_name_servers" {
  value = module.dns.name_servers
}


output "route53_record_ids" {
  value = module.dns.record_ids
}


output "route53_record_fqdns" {
  value = module.dns.record_fqdns
}

# ----------------------------------
# ACM Certificate Outputs
# ----------------------------------

output "cloudfront_certificate_arn" {
  value = module.certificates.cloudfront_certificate_arn
}


output "cloudfront_certificate_domain" {
  value = module.certificates.cloudfront_certificate_domain
}


output "cloudfront_validation_records" {
  value = module.certificates.cloudfront_validation_records
}


output "alb_certificate_arn" {
  value = module.certificates.alb_certificate_arn
}


output "alb_certificate_domain" {
  value = module.certificates.alb_certificate_domain
}


output "alb_validation_records" {
  value = module.certificates.alb_validation_records
}

# ----------------------------------
# WAF Outputs
# ----------------------------------

output "waf_web_acl_id" {
  value = one(module.waf[*].web_acl_id)
}

output "waf_web_acl_arn" {
  value = one(module.waf[*].web_acl_arn)
}

output "waf_web_acl_name" {
  value = one(module.waf[*].web_acl_name)
}

output "waf_web_acl_capacity" {
  value = one(module.waf[*].web_acl_capacity)
}

output "waf_blocked_ip_set_id" {
  value = one(module.waf[*].blocked_ip_set_id)
}

output "waf_blocked_ip_set_arn" {
  value = one(module.waf[*].blocked_ip_set_arn)
}

output "waf_blocked_ip_set_name" {
  value = one(module.waf[*].blocked_ip_set_name)
}

output "alb_listener_rule_arns" {
  value = module.load_balancing.listener_rule_arns
}

output "alb_listener_rule_ids" {
  value = module.load_balancing.listener_rule_ids
}

output "origin_protection_enabled" {
  value = var.enable_origin_protection
}