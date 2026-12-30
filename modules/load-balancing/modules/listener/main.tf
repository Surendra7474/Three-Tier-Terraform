resource "aws_lb_listener" "main" {

  load_balancer_arn = var.load_balancer_arn

  port     = var.port
  protocol = var.protocol

  certificate_arn = (
    var.protocol == "HTTPS"
    ? var.certificate_arn
    : null
  )

  ssl_policy = (
    var.protocol == "HTTPS"
    ? var.ssl_policy
    : null
  )

  default_action {

    type = (
      var.enable_origin_protection
      ? "fixed-response"
      : "forward"
    )

    target_group_arn = (
      var.enable_origin_protection
      ? null
      : var.target_group_arn
    )

    dynamic "fixed_response" {

      for_each = var.enable_origin_protection ? [1] : []

      content {
        content_type = "text/plain"
        message_body = "Forbidden"
        status_code  = "403"
      }
    }
  }
}