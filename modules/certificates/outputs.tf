# CloudFront Certificate Outputs

output "cloudfront_certificate_arn" {
  value = module.cloudfront_validation.validated_certificate_arn
}


output "cloudfront_certificate_domain" {
  value = module.cloudfront_certificate.certificate_domain_name
}


output "cloudfront_validation_records" {
  value = module.cloudfront_validation.validation_record_fqdns
}


# ALB Certificate Outputs

output "alb_certificate_arn" {
  value = module.alb_validation.validated_certificate_arn
}


output "alb_certificate_domain" {
  value = module.alb_certificate.certificate_domain_name
}


output "alb_validation_records" {
  value = module.alb_validation.validation_record_fqdns
}