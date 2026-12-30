# Frontend Cache Policy

data "aws_cloudfront_cache_policy" "frontend" {

  name = "Managed-CachingOptimized"
}


# Backend Cache Policy

data "aws_cloudfront_cache_policy" "backend" {

  name = "Managed-CachingDisabled"
}


# Backend Origin Request Policy

data "aws_cloudfront_origin_request_policy" "backend" {

  name = "Managed-AllViewerExceptHostHeader"
}