output "listener_arn" {
  value = aws_lb_listener.main.arn
}

output "listener_port" {
  value = aws_lb_listener.main.port
}

output "listener_protocol" {
  value = aws_lb_listener.main.protocol
}