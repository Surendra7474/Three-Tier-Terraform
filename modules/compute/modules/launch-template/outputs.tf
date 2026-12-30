output "launch_template_id" {
  value = aws_launch_template.main.id
}

output "launch_template_arn" {
  value = aws_launch_template.main.arn
}

output "launch_template_name" {
  value = aws_launch_template.main.name
}

output "latest_version" {
  value = aws_launch_template.main.latest_version
}

output "default_version" {
  value = aws_launch_template.main.default_version
}