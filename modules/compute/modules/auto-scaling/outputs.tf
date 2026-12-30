output "asg_id" {
  value = aws_autoscaling_group.main.id
}

output "asg_name" {
  value = aws_autoscaling_group.main.name
}

output "asg_arn" {
  value = aws_autoscaling_group.main.arn
}

output "min_size" {
  value = aws_autoscaling_group.main.min_size
}

output "max_size" {
  value = aws_autoscaling_group.main.max_size
}

output "desired_capacity" {
  value = aws_autoscaling_group.main.desired_capacity
}

output "scaling_policy_arn" {
  value = aws_autoscaling_policy.cpu.arn
}

output "scaling_policy_name" {
  value = aws_autoscaling_policy.cpu.name
}