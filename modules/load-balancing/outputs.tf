# Target Group Outputs

output "target_group_arn" {
  value = module.target_group.target_group_arn
}

output "target_group_name" {
  value = module.target_group.target_group_name
}

output "target_group_arn_suffix" {
  value = module.target_group.target_group_arn_suffix
}

output "registered_targets" {
  value = module.target_group.registered_targets
}


# ALB Outputs

output "alb_arn" {
  value = module.alb.alb_arn
}

output "alb_name" {
  value = module.alb.alb_name
}

output "alb_dns_name" {
  value = module.alb.alb_dns_name
}

output "alb_zone_id" {
  value = module.alb.alb_zone_id
}

output "alb_arn_suffix" {
  value = module.alb.alb_arn_suffix
}


# Listener Outputs

output "listener_arns" {
  value = {
    for key, listener in module.listener :
    key => listener.listener_arn
  }
}

output "listener_ports" {
  value = {
    for key, listener in module.listener :
    key => listener.listener_port
  }
}

output "listener_protocols" {
  value = {
    for key, listener in module.listener :
    key => listener.listener_protocol
  }
}

output "listener_rule_arns" {

  value = {
    for key, rule in module.listener_rule :
    key => rule.listener_rule_arn
  }
}

output "listener_rule_ids" {

  value = {
    for key, rule in module.listener_rule :
    key => rule.listener_rule_id
  }
}