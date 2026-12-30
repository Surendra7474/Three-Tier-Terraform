output "listener_rule_arn" {
  value = aws_lb_listener_rule.main.arn
}

output "listener_rule_id" {
  value = aws_lb_listener_rule.main.id
}

output "listener_rule_priority" {
  value = aws_lb_listener_rule.main.priority
}