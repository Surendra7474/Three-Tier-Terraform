output "vpc_endpoint_id" {
  description = "The ID of the created VPC Endpoint"
  value       = aws_vpc_endpoint.main.id
}
