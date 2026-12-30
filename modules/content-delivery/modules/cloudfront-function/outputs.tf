output "function_arn" {
  value = aws_cloudfront_function.main.arn
}

output "function_name" {
  value = aws_cloudfront_function.main.name
}

output "function_status" {
  value = aws_cloudfront_function.main.status
}