# ----------------------------------
# CloudFront Certificate
# ----------------------------------

module "cloudfront_certificate" {

  source = "./modules/acm"

  providers = {
    aws = aws.us_east_1
  }

  certificate_name = var.certificates.cloudfront.name

  domain_name = var.certificates.cloudfront.domain_name

  subject_alternative_names = (
    var.certificates.cloudfront.subject_alternative_names
  )
}


# ----------------------------------
# CloudFront Certificate Validation
# ----------------------------------

module "cloudfront_validation" {

  source = "./modules/certificate-validation"

  providers = {
    aws = aws.us_east_1
  }

  zone_id = var.zone_id

  certificate_arn = (
    module.cloudfront_certificate.certificate_arn
  )

  domain_validation_options = (
    module.cloudfront_certificate.domain_validation_options
  )
}


# ----------------------------------
# ALB Certificate
# ----------------------------------

module "alb_certificate" {

  source = "./modules/acm"

  certificate_name = var.certificates.alb.name

  domain_name = var.certificates.alb.domain_name

  subject_alternative_names = (
    var.certificates.alb.subject_alternative_names
  )
}


# ----------------------------------
# ALB Certificate Validation
# ----------------------------------

module "alb_validation" {

  source = "./modules/certificate-validation"

  zone_id = var.zone_id

  certificate_arn = (
    module.alb_certificate.certificate_arn
  )

  domain_validation_options = (
    module.alb_certificate.domain_validation_options
  )
}