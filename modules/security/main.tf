# Security Group - ALB
module "alb_sg" {
  source = "./modules/security-group"

  security_group_name        = var.security_groups["alb"].name
  security_group_description = var.security_groups["alb"].description

  vpc_id = var.vpc_id

  ingress_rules = [
    for rule in var.security_groups["alb"].ingress_rules :
    merge(rule, {
      prefix_list_ids = [
        data.aws_ec2_managed_prefix_list.cloudfront.id
      ]
    })
  ]

  egress_rules = var.security_groups["alb"].egress_rules
}


# Security Group - EC2
module "ec2_sg" {
  source = "./modules/security-group"

  security_group_name        = var.security_groups["ec2"].name
  security_group_description = var.security_groups["ec2"].description

  vpc_id = var.vpc_id

  ingress_rules = [
    for rule in var.security_groups["ec2"].ingress_rules :
    merge(rule, {
      security_groups = rule.source_sg == null ? [] : [
        local.ec2_ingress_source_sgs[rule.source_sg]
      ]
    })
  ]

  egress_rules = var.security_groups["ec2"].egress_rules
}


# Security Group - RDS
module "rds_sg" {
  source = "./modules/security-group"

  security_group_name        = var.security_groups["rds"].name
  security_group_description = var.security_groups["rds"].description

  vpc_id = var.vpc_id

  ingress_rules = [
    for rule in var.security_groups["rds"].ingress_rules :
    merge(rule, {
      security_groups = [
        module.ec2_sg.security_group_id
      ]
    })
  ]

  egress_rules = var.security_groups["rds"].egress_rules
}


# Security Group - EC2 Instance Connect Endpoint
module "eice_sg" {
  source = "./modules/security-group"

  security_group_name        = var.security_groups["eice"].name
  security_group_description = var.security_groups["eice"].description

  vpc_id = var.vpc_id

  ingress_rules = var.security_groups["eice"].ingress_rules
  egress_rules  = var.security_groups["eice"].egress_rules
}

# Bastion Security Group
module "bastion_sg" {
  source = "./modules/security-group"

  security_group_name        = var.security_groups["bastion"].name
  security_group_description = var.security_groups["bastion"].description

  vpc_id = var.vpc_id

  ingress_rules = [
    for rule in var.security_groups["bastion"].ingress_rules :
    merge(rule, {
      cidr_blocks = [local.my_public_ip]
    })
  ]
  egress_rules = var.security_groups["bastion"].egress_rules
}


# Key Pair Module
module "key_pair" {
  source = "./modules/key-pair"

  key_pair_name = var.key_pair_name
  public_key    = file(pathexpand(var.public_key_path))
}


# IAM Module
module "iam" {
  source = "./modules/iam"

  role_name             = var.iam.role_name
  instance_profile_name = var.iam.instance_profile_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = var.iam.trusted_service
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  policy_arns = var.iam.policy_arns

  inline_policies = {
    "agri-s3-artifact-access" = jsonencode({
      Version = "2012-10-17"

      Statement = [
        {
          Sid      = "ListArtifactBucket"
          Effect   = "Allow"
          Action   = ["s3:ListBucket"]
          Resource = [var.artifact_bucket_arn]
        },
        {
          Sid      = "ReadBackendArtifacts"
          Effect   = "Allow"
          Action   = ["s3:GetObject"]
          Resource = ["${var.artifact_bucket_arn}/*"]
        }
      ]
    })
  }
}

# EC2 Instance Connect Endpoint
module "ec2_instance_connect" {
  source = "./modules/ec2-instance-connect"

  endpoint_name = var.ec2_instance_connect.endpoint_name

  subnet_id = var.private_subnet_ids[
    var.ec2_instance_connect.subnet_key
  ]

  security_group_ids = [
    module.eice_sg.security_group_id
  ]

  preserve_client_ip = var.ec2_instance_connect.preserve_client_ip
}