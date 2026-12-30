# AWS Region
region = "ap-south-2"

# VPC Configuration
vpc_name       = "AgriConnectVPC"
vpc_cidr_block = "10.0.0.0/16"

# Public Subnets
public_subnets = {
  public1 = {
    cidr_block        = "10.0.1.0/24"
    availability_zone = "ap-south-2a"
    subnet_name       = "AgriConnectPublicSubnet1"
  }

  public2 = {
    cidr_block        = "10.0.2.0/24"
    availability_zone = "ap-south-2b"
    subnet_name       = "AgriConnectPublicSubnet2"
  }
}

# Private Subnets
private_subnets = {

  private1 = {
    cidr_block        = "10.0.3.0/24"
    availability_zone = "ap-south-2a"
    subnet_name       = "AgriConnectPrivateSubnet1"
    route_table_name  = "AgriConnectPrivateRouteTable1"
  }

  private2 = {
    cidr_block        = "10.0.4.0/24"
    availability_zone = "ap-south-2b"
    subnet_name       = "AgriConnectPrivateSubnet2"
    route_table_name  = "AgriConnectPrivateRouteTable2"
  }

  database1 = {
    cidr_block        = "10.0.5.0/24"
    availability_zone = "ap-south-2a"
    subnet_name       = "AgriConnectDatabaseSubnet1"
    route_table_name  = "AgriConnectDatabaseRouteTable1"
  }

  database2 = {
    cidr_block        = "10.0.6.0/24"
    availability_zone = "ap-south-2b"
    subnet_name       = "AgriConnectDatabaseSubnet2"
    route_table_name  = "AgriConnectDatabaseRouteTable2"
  }
}

# Internet Gateway
igw_name = "AgriConnectInternetGateway"

# Public Route Table
route_table_name = "AgriConnectPublicRouteTable"

# VPC Endpoint
endpoint_name = "AgriConnectS3Endpoint"

# CloudFront Managed Prefix List
cloudfront_prefix_list_name = "com.amazonaws.global.cloudfront.origin-facing"

# Security Groups Configuration
security_groups = {

  # ALB Security Group
  alb = {
    name        = "agri-alb-sg"
    description = "Security group for Application Load Balancer"

    ingress_rules = [
      {
        description = "Allow HTTPS from CloudFront"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
      }
    ]

    egress_rules = [
      {
        description = "Allow outbound traffic"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
  }

  # EC2 Security Group
  ec2 = {
    name        = "agri-ec2-sg"
    description = "Security group for backend EC2 instances"

    ingress_rules = [
      {
        description = "Allow traffic from ALB"
        from_port   = 8081
        to_port     = 8081
        protocol    = "tcp"
        source_sg   = "alb"
      },
      {
        description = "Allow SSH from EICE"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        source_sg   = "eice"
      },
      {
        description = "Allow SSH from Bastion Host"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        source_sg   = "bastion"
      }
    ]

    egress_rules = [
      {
        description = "Allow outbound traffic"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
  }

  # RDS Security Group
  rds = {
    name        = "agri-rds-sg"
    description = "Security group for RDS MySQL"

    ingress_rules = [
      {
        description = "Allow MySQL from backend"
        from_port   = 3306
        to_port     = 3306
        protocol    = "tcp"
      }
    ]

    egress_rules = []
  }

  # EC2 Instance Connect Endpoint Security Group
  eice = {

    name        = "agri-eice-sg"
    description = "Security group for EC2 Instance Connect Endpoint"

    ingress_rules = []

    egress_rules = [
      {
        description = "Allow SSH to private EC2 instances"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["10.0.0.0/16"]
      }
    ]
  }

  # Bastion Host Security Group
  bastion = {
    name        = "agri-bastion-sg"
    description = "Security group for Bastion Hosts"

    ingress_rules = [
      {
        description = "Allow SSH from my laptop"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = []
      }
    ]

    egress_rules = [
      {
        description = "Allow SSH to private instances"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["10.0.0.0/16"]
      }
    ]
  }
}

# Key Pair Configuration
key_pair_name   = "agri-ec2-key"
public_key_path = "~/.ssh/agriconnect.pub"

# IAM Configuration
iam = {
  role_name             = "agri-ec2-role"
  instance_profile_name = "agri-ec2-instance-profile"
  trusted_service       = "ec2.amazonaws.com"

  policy_arns = [
    "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  ]
}

# EC2 Instance Connect Endpoint Configuration
ec2_instance_connect = {

  endpoint_name      = "agri-eice"
  subnet_key         = "private1"
  preserve_client_ip = false

}

# Public Instances Configuration
public_instances = {

  public1 = {
    instance_name = "AgriConnect-Bastion-1"
    ami_id        = "ami-013f91d7f79da8fd1"
    instance_type = "t3.micro"
    subnet_key    = "public1"
    volume_size   = 8
    volume_type   = "gp3"
  }

  public2 = {
    instance_name = "AgriConnect-Bastion-2"
    ami_id        = "ami-013f91d7f79da8fd1"
    instance_type = "t3.micro"
    subnet_key    = "public2"
    volume_size   = 8
    volume_type   = "gp3"
  }
}

# Private Instances Configuration
private_instances = {

  private1 = {
    instance_name = "AgriConnect-Backend-1"
    ami_id        = "ami-013f91d7f79da8fd1"
    instance_type = "t3.micro"
    subnet_key    = "private1"
    volume_size   = 10
    volume_type   = "gp3"
  }

  private2 = {
    instance_name = "AgriConnect-Backend-2"
    ami_id        = "ami-013f91d7f79da8fd1"
    instance_type = "t3.micro"
    subnet_key    = "private2"
    volume_size   = 10
    volume_type   = "gp3"
  }
}

# Enable or Disable Auto Scaling
enable_autoscaling = false


# Backend Bootstrap Script
backend_user_data_path = null


# Launch Template Configuration
launch_template = {

  name          = "agriconnect-backend-lt"
  instance_name = "AgriConnect-ASG-Backend"

  ami_id        = "ami-013f91d7f79da8fd1"
  instance_type = "t3.micro"

  root_device_name = "/dev/xvda"

  volume_size = 10
  volume_type = "gp3"

  detailed_monitoring = true
}


# Auto Scaling Configuration
autoscaling = {

  name = "agriconnect-backend-asg"

  min_size         = 2
  desired_capacity = 2
  max_size         = 5

  subnet_keys = [
    "private1",
    "private2"
  ]

  health_check_type         = "ELB"
  health_check_grace_period = 300

  default_instance_warmup = 300

  scaling_policy_name    = "agriconnect-cpu-scaling"
  target_cpu_utilization = 70
}

# Database Configuration
database = {

  # DB Subnet Group
  subnet_group_name        = "agri-db-subnet-group"
  subnet_group_description = "AgriConnect Database Subnet Group"

  subnet_keys = [
    "database1",
    "database2"
  ]

  # RDS Configuration
  identifier     = "agriconnect-db"
  engine         = "mysql"
  engine_version = "8.4"
  instance_class = "db.t3.micro"

  # Database Credentials
  db_name  = "agriconnect"
  username = "agriadmin"
  port     = 3306

  # Storage
  allocated_storage     = 20
  max_allocated_storage = 0
  storage_type          = "gp3"
  storage_encrypted     = true

  # Network
  publicly_accessible = false

  # High Availability
  multi_az = false

  # Backup
  backup_retention_period = 7

  # Deletion Configuration
  deletion_protection       = false
  skip_final_snapshot       = true
  final_snapshot_identifier = null
}

# S3 Storage Configuration

s3_buckets = {

  frontend = {
    bucket_name        = "agriconnect-frontend-sai"
    force_destroy      = true
    versioning_enabled = true
  }

  backend = {
    bucket_name        = "agriconnect-backend-artifacts-sai"
    force_destroy      = true
    versioning_enabled = true
  }

}

# Target Group Configuration
target_group = {

  name                 = "agriconnect-backend-tg"
  port                 = 8081
  protocol             = "HTTP"
  target_type          = "instance"
  deregistration_delay = 30

  health_check = {

    path                = "/actuator/health"
    protocol            = "HTTP"
    port                = "traffic-port"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 3
    matcher             = "200"

  }
}

# Application Load Balancer Configuration
alb = {

  name     = "agriconnect-alb"
  internal = false

  subnet_keys = [
    "public1",
    "public2"
  ]

  deletion_protection = false

  idle_timeout = 60
}

# Listener Configuration
listeners = {
  https = {
    port       = 443
    protocol   = "HTTPS"
    ssl_policy = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  }
}

# ----------------------------------
# Content Delivery Configuration
# ----------------------------------

cloudfront = {

  name = "AgriConnect-CloudFront"

  enabled      = true
  ipv6_enabled = true

  default_root_object = "index.html"

  price_class = "PriceClass_All"


  # Origin Access Control

  oac_name = "agriconnect-frontend-oac"


  # CloudFront Function

  spa_function_name = "agriconnect-spa-rewrite"


  # Origin Configuration

  frontend_origin_id = "agriconnect-frontend-s3"

  backend_origin_id = "agriconnect-backend-alb"

  aliases = ["saisurendra.dpdns.org"]

  backend_origin_protocol_policy = "https-only"

  acm_certificate_arn = null

  # API Routing

  api_path_patterns = [
    "/api",
    "/api/*"
  ]


  # Custom Domain - Future Configuration

  aliases = ["saisurendra.dpdns.org"]

  acm_certificate_arn = null


  # WAF - Future Configuration

  web_acl_arn = null


  # Deployment

  wait_for_deployment = true
}

# ----------------------------------
# Route 53 DNS Configuration
# ----------------------------------

dns = {
  domain_name   = "saisurendra.dpdns.org"
  description   = "AgriConnect Public Hosted Zone"
  force_destroy = false

  records = {

    frontend_ipv4 = {
      name         = "saisurendra.dpdns.org"
      type         = "A"
      alias_target = "cloudfront"
    }

    frontend_ipv6 = {
      name         = "saisurendra.dpdns.org"
      type         = "AAAA"
      alias_target = "cloudfront"
    }

    backend_origin = {
      name         = "origin.saisurendra.dpdns.org"
      type         = "A"
      alias_target = "alb"
    }

  }
}

# ----------------------------------
# ACM Certificates Configuration
# ----------------------------------

certificates = {

  cloudfront = {
    name                      = "agriconnect-cloudfront-certificate"
    domain_name               = "saisurendra.dpdns.org"
    subject_alternative_names = []
  }

  alb = {
    name                      = "agriconnect-alb-certificate"
    domain_name               = "origin.saisurendra.dpdns.org"
    subject_alternative_names = []
  }
}

# ----------------------------------
# WAF Configuration
# ----------------------------------

enable_waf = false
waf = {

  name        = "agriconnect-web-acl"
  description = "WAF protection for AgriConnect"
  scope       = "CLOUDFRONT"

  enable_ip_blocklist = true


  # IP Blocklist

  ip_set = {

    name               = "agriconnect-blocked-ips"
    description        = "Blocked malicious IP addresses"
    ip_address_version = "IPV4"

    addresses = []
  }


  # AWS Managed Rules

  managed_rules = {

    CommonRuleSet = {

      name        = "AWSManagedRulesCommonRuleSet"
      vendor_name = "AWS"
      priority    = 20
      action      = "count"
    }

    KnownBadInputs = {

      name        = "AWSManagedRulesKnownBadInputsRuleSet"
      vendor_name = "AWS"
      priority    = 30
      action      = "count"
    }

    SQLInjection = {

      name        = "AWSManagedRulesSQLiRuleSet"
      vendor_name = "AWS"
      priority    = 40
      action      = "count"
    }
  }


  # Rate-Based Protection

  rate_limit = {

    enabled               = true
    priority              = 10
    limit                 = 2000
    evaluation_window_sec = 300
    action                = "count"
  }
}

# ==================================================
# CLOUDFRONT ORIGIN PROTECTION
# ==================================================

enable_origin_protection = true

origin_header_name = "X-Origin-Verify"

origin_secret_length = 48

origin_rule_priority = 100