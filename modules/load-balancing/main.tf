# Target Group Module
module "target_group" {

  source = "./modules/target-group"

  target_group_name = var.target_group.name
  port              = var.target_group.port
  protocol          = var.target_group.protocol
  target_type       = var.target_group.target_type

  vpc_id = var.vpc_id

  targets = var.private_instance_ids

  deregistration_delay = var.target_group.deregistration_delay

  health_check = var.target_group.health_check
}


# Application Load Balancer Module
module "alb" {

  source = "./modules/alb"

  alb_name = var.alb.name
  internal = var.alb.internal

  subnet_ids = [
    for key in var.alb.subnet_keys :
    var.public_subnet_ids[key]
  ]

  security_group_ids = [
    var.alb_security_group_id
  ]

  deletion_protection = var.alb.deletion_protection
  idle_timeout        = var.alb.idle_timeout
}


# Listener Module
module "listener" {

  source = "./modules/listener"

  for_each = var.listeners

  load_balancer_arn = module.alb.alb_arn

  port     = each.value.port
  protocol = each.value.protocol

  certificate_arn = each.value.certificate_arn
  ssl_policy      = each.value.ssl_policy

  target_group_arn = module.target_group.target_group_arn

  enable_origin_protection = var.enable_origin_protection
}

# Listener Rule Module
module "listener_rule" {

  source = "./modules/listener-rule"

  for_each = (
    var.enable_origin_protection
    ? var.listeners
    : {}
  )

  listener_arn = module.listener[each.key].listener_arn

  priority = var.origin_rule_priority

  target_group_arn = module.target_group.target_group_arn

  header_name  = var.origin_header_name
  header_value = var.origin_header_value

  rule_name = "agriconnect-origin-protection-${each.key}"
}