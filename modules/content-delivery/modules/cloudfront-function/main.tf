resource "aws_cloudfront_function" "main" {

  name    = var.function_name
  runtime = var.runtime

  comment = var.description
  publish = true

  code = var.function_code
}