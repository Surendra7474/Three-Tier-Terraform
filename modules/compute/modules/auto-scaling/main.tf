# Auto Scaling Group
resource "aws_autoscaling_group" "main" {

  name = var.asg_name

  min_size         = var.min_size
  max_size         = var.max_size
  desired_capacity = var.desired_capacity

  vpc_zone_identifier = var.subnet_ids

  # Launch Template
  launch_template {
    id      = var.launch_template_id
    version = var.launch_template_version
  }

  # Target Group Integration
  target_group_arns = var.target_group_arns

  # Health Checks
  health_check_type         = var.health_check_type
  health_check_grace_period = var.health_check_grace_period

  default_instance_warmup = var.default_instance_warmup

  # Instance Refresh
  instance_refresh {

    strategy = "Rolling"

    preferences {
      min_healthy_percentage = 100
      max_healthy_percentage = 150
      instance_warmup        = var.default_instance_warmup
    }
  }

  tag {
    key                 = "Name"
    value               = var.instance_name
    propagate_at_launch = true
  }

  # Allow AWS to manage desired capacity after creation
  lifecycle {
    ignore_changes = [
      desired_capacity
    ]
  }
}


# Target Tracking Scaling Policy
resource "aws_autoscaling_policy" "cpu" {

  name                   = var.scaling_policy_name
  autoscaling_group_name = aws_autoscaling_group.main.name

  policy_type = "TargetTrackingScaling"

  target_tracking_configuration {

    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }

    target_value     = var.target_cpu_utilization
    disable_scale_in = false
  }
}