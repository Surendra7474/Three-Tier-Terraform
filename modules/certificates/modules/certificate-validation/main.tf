# Create DNS Validation Records

resource "aws_route53_record" "validation" {

  for_each = {
    for option in var.domain_validation_options :
    option.domain_name => {
      name   = option.resource_record_name
      type   = option.resource_record_type
      record = option.resource_record_value
    }
  }

  zone_id = var.zone_id

  name    = each.value.name
  type    = each.value.type
  records = [each.value.record]

  ttl = 60
}


# Wait for ACM Certificate Validation

resource "aws_acm_certificate_validation" "main" {

  certificate_arn = var.certificate_arn

  validation_record_fqdns = [
    for record in aws_route53_record.validation :
    record.fqdn
  ]

  timeouts {
    create = "60m"
  }
}