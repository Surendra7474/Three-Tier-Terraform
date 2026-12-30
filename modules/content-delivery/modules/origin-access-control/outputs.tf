output "oac_id" {
  value = aws_cloudfront_origin_access_control.main.id
}

output "oac_arn" {
  value = aws_cloudfront_origin_access_control.main.arn
}

output "oac_name" {
  value = aws_cloudfront_origin_access_control.main.name
}