# VPC ID
output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

# Public Subnet IDs
output "public_subnet_ids" {
  description = "Map of public subnet IDs"
  value = {
    for key, subnet in module.public_subnets :
    key => subnet.subnet_id
  }
}

# Private Subnet IDs
output "private_subnet_ids" {
  description = "Map of private subnet IDs"
  value = {
    for key, subnet in module.private_subnets :
    key => subnet.subnet_id
  }
}

# Internet Gateway ID
output "igw_id" {
  description = "ID of the Internet Gateway"
  value       = module.internet_gateway.igw_id
}

# Public Route Table ID
output "public_route_table_id" {
  description = "ID of the common public route table"
  value       = module.public_route_table.route_table_id
}

# Private Route Table IDs
output "private_route_table_ids" {
  description = "Map of private route table IDs"
  value = {
    for key, rt in module.private_route_tables :
    key => rt.route_table_id
  }
}