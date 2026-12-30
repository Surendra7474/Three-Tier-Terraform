# Public EC2 Instances
module "public_ec2" {
  source = "./modules/ec2-instance"

  for_each = var.public_instances

  instance_name = each.value.instance_name
  ami_id        = each.value.ami_id
  instance_type = each.value.instance_type

  subnet_id = var.public_subnet_ids[each.value.subnet_key]

  security_group_ids = [
    var.bastion_security_group_id
  ]

  associate_public_ip = true

  key_name = var.key_pair_name

  volume_size = each.value.volume_size
  volume_type = each.value.volume_type
}


# Private EC2 Instances
module "private_ec2" {

  source = "./modules/ec2-instance"

  for_each = var.enable_autoscaling ? {} : var.private_instances

  instance_name = each.value.instance_name
  ami_id        = each.value.ami_id
  instance_type = each.value.instance_type

  subnet_id = var.private_subnet_ids[each.value.subnet_key]

  security_group_ids = [
    var.ec2_security_group_id
  ]

  associate_public_ip = false

  key_name = var.key_pair_name

  iam_instance_profile = var.iam_instance_profile_name

  volume_size = each.value.volume_size
  volume_type = each.value.volume_type
}

# Launch Template for Auto Scaling Group
module "launch_template" {

  source = "./modules/launch-template"

  count = var.enable_autoscaling ? 1 : 0

  launch_template_name = var.launch_template.name

  instance_name = var.launch_template.instance_name
  ami_id        = var.launch_template.ami_id
  instance_type = var.launch_template.instance_type

  key_name = var.key_pair_name

  iam_instance_profile_name = var.iam_instance_profile_name

  security_group_ids = [
    var.ec2_security_group_id
  ]

  root_device_name = var.launch_template.root_device_name

  volume_size = var.launch_template.volume_size
  volume_type = var.launch_template.volume_type

  detailed_monitoring = var.launch_template.detailed_monitoring

  user_data = var.backend_user_data
}

# Auto Scaling Group
module "auto_scaling" {

  source = "./modules/auto-scaling"

  count = var.enable_autoscaling ? 1 : 0

  asg_name      = var.autoscaling.name
  instance_name = var.launch_template.instance_name

  min_size         = var.autoscaling.min_size
  max_size         = var.autoscaling.max_size
  desired_capacity = var.autoscaling.desired_capacity

  subnet_ids = [
    for key in var.autoscaling.subnet_keys :
    var.private_subnet_ids[key]
  ]

  launch_template_id = module.launch_template[0].launch_template_id

  launch_template_version = tostring(
    module.launch_template[0].latest_version
  )

  target_group_arns = var.target_group_arns

  health_check_type         = var.autoscaling.health_check_type
  health_check_grace_period = var.autoscaling.health_check_grace_period

  default_instance_warmup = var.autoscaling.default_instance_warmup

  scaling_policy_name    = var.autoscaling.scaling_policy_name
  target_cpu_utilization = var.autoscaling.target_cpu_utilization
}