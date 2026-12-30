variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "region" {
  description = "AWS region for the S3 service name (e.g., ap-south-1)"
  type        = string
}

variable "route_table_ids" {
  description = "List of Route Table IDs to associate with the S3 Gateway Endpoint"
  type        = list(string)
}

variable "endpoint_name" {
  description = "The name tag for the VPC Endpoint"
  type        = string
}
