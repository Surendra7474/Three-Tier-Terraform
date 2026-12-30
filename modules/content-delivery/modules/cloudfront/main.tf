resource "aws_cloudfront_distribution" "main" {

  enabled         = var.enabled
  is_ipv6_enabled = var.ipv6_enabled

  comment             = var.distribution_name
  default_root_object = var.default_root_object
  price_class         = var.price_class

  aliases = var.aliases

  # ----------------------------------
  # Frontend S3 Origin
  # ----------------------------------

  origin {

    domain_name = var.frontend_domain_name
    origin_id   = var.frontend_origin_id

    origin_access_control_id = var.oac_id
  }


  # ----------------------------------
  # Backend ALB Origin
  # ----------------------------------
  origin {

    domain_name = var.backend_domain_name
    origin_id   = var.backend_origin_id

    dynamic "custom_header" {

      for_each = var.enable_origin_protection ? [1] : []

      content {
        name  = var.origin_header_name
        value = var.origin_header_value
      }
    }

    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = var.backend_origin_protocol_policy
      origin_ssl_protocols   = ["TLSv1.2"]
    }
  }


  # ----------------------------------
  # Default Frontend Cache Behavior
  # ----------------------------------

  default_cache_behavior {

    target_origin_id = var.frontend_origin_id

    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = [
      "GET",
      "HEAD",
      "OPTIONS"
    ]

    cached_methods = [
      "GET",
      "HEAD"
    ]

    cache_policy_id = var.frontend_cache_policy_id

    compress = true

    function_association {

      event_type   = "viewer-request"
      function_arn = var.spa_function_arn

    }
  }


  # ----------------------------------
  # Backend API Cache Behaviors
  # ----------------------------------

  dynamic "ordered_cache_behavior" {

    for_each = var.api_path_patterns

    content {

      path_pattern = ordered_cache_behavior.value

      target_origin_id = var.backend_origin_id

      viewer_protocol_policy = "redirect-to-https"

      allowed_methods = [
        "GET",
        "HEAD",
        "OPTIONS",
        "PUT",
        "POST",
        "PATCH",
        "DELETE"
      ]

      cached_methods = [
        "GET",
        "HEAD"
      ]

      cache_policy_id = var.backend_cache_policy_id

      origin_request_policy_id = var.backend_origin_request_policy_id

      compress = true
    }
  }


  # ----------------------------------
  # Geographic Restrictions
  # ----------------------------------

  restrictions {

    geo_restriction {
      restriction_type = "none"
    }
  }


  # ----------------------------------
  # SSL Certificate
  # ----------------------------------

  viewer_certificate {

    cloudfront_default_certificate = var.acm_certificate_arn == null

    acm_certificate_arn = var.acm_certificate_arn

    ssl_support_method = (
      var.acm_certificate_arn == null
      ? null
      : "sni-only"
    )

    minimum_protocol_version = (
      var.acm_certificate_arn == null
      ? "TLSv1"
      : "TLSv1.2_2021"
    )
  }

  # Optional WAF Integration
  web_acl_id = var.web_acl_arn

  wait_for_deployment = var.wait_for_deployment

  tags = {
    Name = var.distribution_name
  }
}