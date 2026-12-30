output "record_id" {
  value = aws_route53_record.main.id
}

output "record_name" {
  value = aws_route53_record.main.name
}

output "record_type" {
  value = aws_route53_record.main.type
}

output "record_fqdn" {
  value = aws_route53_record.main.fqdn
}