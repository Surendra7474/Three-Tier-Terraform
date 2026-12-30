variable "endpoint_name" {
  description = "Name of the EC2 Instance Connect Endpoint"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where the endpoint will be created"
  type        = string
}

variable "security_group_ids" {
  description = "Security group IDs attached to the endpoint"
  type        = list(string)
}

variable "preserve_client_ip" {
  description = "Whether to preserve the original client IP"
  type        = bool
  default     = false
}