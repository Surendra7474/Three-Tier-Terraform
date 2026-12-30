# Target Group
resource "aws_lb_target_group" "main" {

  name        = var.target_group_name
  port        = var.port
  protocol    = var.protocol
  target_type = var.target_type
  vpc_id      = var.vpc_id

  deregistration_delay = var.deregistration_delay

  health_check {
    enabled             = true
    path                = var.health_check.path
    protocol            = var.health_check.protocol
    port                = var.health_check.port
    interval            = var.health_check.interval
    timeout             = var.health_check.timeout
    healthy_threshold   = var.health_check.healthy_threshold
    unhealthy_threshold = var.health_check.unhealthy_threshold
    matcher             = var.health_check.matcher
  }

  tags = {
    Name = var.target_group_name
  }
}


# Register Targets
resource "aws_lb_target_group_attachment" "main" {

  for_each = var.targets

  target_group_arn = aws_lb_target_group.main.arn

  target_id = each.value
  port      = var.port
}