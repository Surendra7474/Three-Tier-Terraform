output "web_acl_id" {
  value = module.web_acl.web_acl_id
}

output "web_acl_arn" {
  value = module.web_acl.web_acl_arn
}

output "web_acl_name" {
  value = module.web_acl.web_acl_name
}

output "web_acl_capacity" {
  value = module.web_acl.web_acl_capacity
}

output "blocked_ip_set_id" {
  value = one(module.blocked_ips[*].ip_set_id)
}

output "blocked_ip_set_arn" {
  value = one(module.blocked_ips[*].ip_set_arn)
}

output "blocked_ip_set_name" {
  value = one(module.blocked_ips[*].ip_set_name)
}