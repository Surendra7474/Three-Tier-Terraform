output "validated_certificate_arn" {
  value = aws_acm_certificate_validation.main.certificate_arn
}


output "validation_record_fqdns" {

  value = [
    for record in aws_route53_record.validation :
    record.fqdn
  ]
}