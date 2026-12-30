resource "aws_route53_zone" "main" {

  name          = var.domain_name
  comment       = var.description
  force_destroy = var.force_destroy

  tags = {
    Name = var.domain_name
  }
}