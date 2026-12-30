variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "route_table_name" {
  description = "The name of the route table"
  type        = string
}

variable "route_cidr_block" {
  description = "The CIDR block for the route table"
  type        = string
  default     = "0.0.0.0/0"
}

variable "igw_id" {
  description = "The ID of the Internet Gateway (leave null for private route tables)"
  type        = string
  default     = null
}

variable "subnet_ids" {
  description = "A list of subnet IDs to associate with the route table"
  type        = list(string)
  default     = []
}

variable "create_internet_route" {
  description = "Whether to create an internet route"
  type        = bool
  default     = false
}
