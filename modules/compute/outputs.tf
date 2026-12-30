output "public_instance_ids" {
  value = {
    for key, instance in module.public_ec2 :
    key => instance.instance_id
  }
}

output "public_instance_ips" {
  value = {
    for key, instance in module.public_ec2 :
    key => instance.public_ip
  }
}

output "private_instance_ids" {
  value = {
    for key, instance in module.private_ec2 :
    key => instance.instance_id
  }
}

output "private_instance_ips" {
  value = {
    for key, instance in module.private_ec2 :
    key => instance.private_ip
  }
}

# Launch Template Outputs

output "launch_template_id" {
  value = one(module.launch_template[*].launch_template_id)
}

output "launch_template_name" {
  value = one(module.launch_template[*].launch_template_name)
}

output "launch_template_arn" {
  value = one(module.launch_template[*].launch_template_arn)
}

output "launch_template_version" {
  value = one(module.launch_template[*].latest_version)
}


# Auto Scaling Outputs

output "asg_name" {
  value = one(module.auto_scaling[*].asg_name)
}

output "asg_arn" {
  value = one(module.auto_scaling[*].asg_arn)
}

output "asg_id" {
  value = one(module.auto_scaling[*].asg_id)
}

output "asg_min_size" {
  value = one(module.auto_scaling[*].min_size)
}

output "asg_max_size" {
  value = one(module.auto_scaling[*].max_size)
}

output "asg_desired_capacity" {
  value = one(module.auto_scaling[*].desired_capacity)
}

output "scaling_policy_arn" {
  value = one(module.auto_scaling[*].scaling_policy_arn)
}