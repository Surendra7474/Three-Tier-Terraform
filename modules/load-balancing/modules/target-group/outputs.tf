output "target_group_arn" {
  value = aws_lb_target_group.main.arn
}

output "target_group_name" {
  value = aws_lb_target_group.main.name
}

output "target_group_arn_suffix" {
  value = aws_lb_target_group.main.arn_suffix
}

output "registered_targets" {
  value = var.targets
}