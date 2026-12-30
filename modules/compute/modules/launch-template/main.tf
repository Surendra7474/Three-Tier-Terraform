resource "aws_launch_template" "main" {

  name          = var.launch_template_name
  image_id      = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name

  update_default_version = true

  # IAM Instance Profile
  iam_instance_profile {
    name = var.iam_instance_profile_name
  }

  # Network Configuration
  network_interfaces {
    associate_public_ip_address = false
    security_groups             = var.security_group_ids
    delete_on_termination       = true
  }

  # EBS Root Volume
  block_device_mappings {

    device_name = var.root_device_name

    ebs {
      volume_size           = var.volume_size
      volume_type           = var.volume_type
      encrypted             = true
      delete_on_termination = true
    }
  }

  # Instance Metadata Security
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  # Detailed CloudWatch Monitoring
  monitoring {
    enabled = var.detailed_monitoring
  }

  # Backend Bootstrap Script
  user_data = var.user_data == null ? null : base64encode(var.user_data)

  # EC2 Instance Tags
  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = var.instance_name
    }
  }

  # EBS Volume Tags
  tag_specifications {
    resource_type = "volume"

    tags = {
      Name = "${var.instance_name}-volume"
    }
  }

  tags = {
    Name = var.launch_template_name
  }
}