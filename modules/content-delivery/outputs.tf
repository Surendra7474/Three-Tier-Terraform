# Origin Access Control

output "oac_id" {
  value = module.oac.oac_id
}

output "oac_arn" {
  value = module.oac.oac_arn
}


# CloudFront Function

output "spa_function_arn" {
  value = module.spa_function.function_arn
}

output "spa_function_name" {
  value = module.spa_function.function_name
}


# CloudFront Distribution

output "distribution_id" {
  value = module.cloudfront.distribution_id
}

output "distribution_arn" {
  value = module.cloudfront.distribution_arn
}

output "distribution_domain_name" {
  value = module.cloudfront.distribution_domain_name
}

output "distribution_hosted_zone_id" {
  value = module.cloudfront.distribution_hosted_zone_id
}

output "distribution_status" {
  value = module.cloudfront.distribution_status
}

output "distribution_url" {
  value = module.cloudfront.distribution_url
}


# Bucket Policy

output "frontend_bucket_policy_id" {
  value = module.frontend_bucket_policy.bucket_policy_id
}