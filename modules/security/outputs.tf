# Security Group Outputs
output "alb_security_group_id" {
  value = module.alb_sg.security_group_id
}

output "ec2_security_group_id" {
  value = module.ec2_sg.security_group_id
}

output "rds_security_group_id" {
  value = module.rds_sg.security_group_id
}

output "eice_security_group_id" {
  value = module.eice_sg.security_group_id
}

output "bastion_security_group_id" {
  value = module.bastion_sg.security_group_id
}


# CloudFront Prefix List
output "cloudfront_prefix_list_id" {
  value = data.aws_ec2_managed_prefix_list.cloudfront.id
}


# Key Pair Outputs
output "key_pair_id" {
  value = module.key_pair.key_pair_id
}

output "key_pair_name" {
  value = module.key_pair.key_pair_name
}

output "key_pair_fingerprint" {
  value = module.key_pair.key_pair_fingerprint
}


# IAM Outputs
output "iam_role_name" {
  value = module.iam.role_name
}

output "iam_role_arn" {
  value = module.iam.role_arn
}

output "iam_instance_profile_name" {
  value = module.iam.instance_profile_name
}

output "iam_instance_profile_arn" {
  value = module.iam.instance_profile_arn
}


# EC2 Instance Connect Endpoint Outputs
output "ec2_instance_connect_endpoint_id" {
  value = module.ec2_instance_connect.endpoint_id
}

output "ec2_instance_connect_endpoint_arn" {
  value = module.ec2_instance_connect.endpoint_arn
}

output "ec2_instance_connect_endpoint_dns" {
  value = module.ec2_instance_connect.endpoint_dns_name
}