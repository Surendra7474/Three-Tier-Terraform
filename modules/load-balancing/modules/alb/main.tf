resource "aws_lb" "main" {

  name               = var.alb_name
  internal           = var.internal
  load_balancer_type = "application"

  security_groups = var.security_group_ids
  subnets         = var.subnet_ids

  enable_deletion_protection = var.deletion_protection

  idle_timeout = var.idle_timeout

  drop_invalid_header_fields = true

  tags = {
    Name = var.alb_name
  }
}