
# ----------------------------------
# Origin Access Control
# ----------------------------------

module "oac" {

  source = "./modules/origin-access-control"

  oac_name    = var.cloudfront.oac_name
  description = "AgriConnect frontend S3 access"
}


# ----------------------------------
# React SPA Function
# ----------------------------------

module "spa_function" {

  source = "./modules/cloudfront-function"

  function_name = var.cloudfront.spa_function_name

  description = "AgriConnect React SPA routing"

  function_code = file(
    "${path.module}/modules/cloudfront-function/spa-rewrite.js"
  )
}


# ----------------------------------
# CloudFront Distribution
# ----------------------------------

module "cloudfront" {

  source = "./modules/cloudfront"

  aliases = var.cloudfront.aliases

  distribution_name = var.cloudfront.name

  enabled      = var.cloudfront.enabled
  ipv6_enabled = var.cloudfront.ipv6_enabled

  default_root_object = var.cloudfront.default_root_object
  price_class         = var.cloudfront.price_class


  # Frontend Origin

  frontend_domain_name = var.frontend_bucket_domain_name

  frontend_origin_id = var.cloudfront.frontend_origin_id

  oac_id = module.oac.oac_id


  # Backend Origin

  backend_domain_name = var.alb_dns_name

  backend_origin_id = var.cloudfront.backend_origin_id

  backend_origin_protocol_policy = (
    var.cloudfront.backend_origin_protocol_policy
  )

  api_path_patterns = var.cloudfront.api_path_patterns


  # Cache Policies

  frontend_cache_policy_id = (
    data.aws_cloudfront_cache_policy.frontend.id
  )

  backend_cache_policy_id = (
    data.aws_cloudfront_cache_policy.backend.id
  )

  backend_origin_request_policy_id = (
    data.aws_cloudfront_origin_request_policy.backend.id
  )


  # SPA Function

  spa_function_arn = module.spa_function.function_arn


  # Custom Domain and Certificate
  acm_certificate_arn = var.cloudfront.acm_certificate_arn


  # Optional WAF

  web_acl_arn = var.cloudfront.web_acl_arn


  # CloudFront Origin Protection

  enable_origin_protection = var.enable_origin_protection

  origin_header_name = var.origin_header_name

  origin_header_value = var.origin_header_value


  # Deployment

  wait_for_deployment = var.cloudfront.wait_for_deployment
}


# ----------------------------------
# Frontend S3 Bucket Policy
# ----------------------------------

module "frontend_bucket_policy" {

  source = "./modules/bucket-policy"

  bucket_name = var.frontend_bucket_name

  policy_json = jsonencode({

    Version = "2012-10-17"

    Statement = [

      {
        Sid    = "AllowCloudFrontServicePrincipal"
        Effect = "Allow"

        Principal = {
          Service = "cloudfront.amazonaws.com"
        }

        Action = [
          "s3:GetObject"
        ]

        Resource = [
          "${var.frontend_bucket_arn}/*"
        ]

        Condition = {

          StringEquals = {

            "AWS:SourceArn" = (
              module.cloudfront.distribution_arn
            )
          }
        }
      }
    ]
  })
}
