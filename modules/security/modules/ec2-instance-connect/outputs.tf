output "endpoint_id" {
  description = "ID of the EC2 Instance Connect Endpoint"
  value       = aws_ec2_instance_connect_endpoint.main.id
}

output "endpoint_arn" {
  description = "ARN of the EC2 Instance Connect Endpoint"
  value       = aws_ec2_instance_connect_endpoint.main.arn
}

output "endpoint_dns_name" {
  description = "DNS name of the endpoint"
  value       = aws_ec2_instance_connect_endpoint.main.dns_name
}