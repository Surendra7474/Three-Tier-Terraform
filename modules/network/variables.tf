variable "vpc_cidr_block" {
  description = "The CIDR block of the VPC"
  type        = string
}

variable "vpc_name" {
  description = "The name of the VPC"
  type        = string
}

variable "public_subnets" {
  description = "Public subnet configurations"

  type = map(object({
    cidr_block        = string
    availability_zone = string
    subnet_name       = string
  }))
}

variable "route_table_name" {
  description = "The name of the public route table"
  type        = string
}

variable "private_subnets" {
  description = "Private subnet configurations"

  type = map(object({
    cidr_block        = string
    availability_zone = string
    subnet_name       = string
    route_table_name  = string
  }))
}

variable "igw_name" {
  description = "The name of the Internet Gateway"
  type        = string
}


variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-2"
}

variable "endpoint_name" {
  description = "Name of the S3 Gateway Endpoint"
  type        = string
}