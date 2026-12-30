output "zone_id" {
  value = module.hosted_zone.zone_id
}


output "zone_name" {
  value = module.hosted_zone.zone_name
}


output "zone_arn" {
  value = module.hosted_zone.zone_arn
}


output "name_servers" {
  value = module.hosted_zone.name_servers
}


output "record_ids" {

  value = {
    for key, record in module.dns_records :
    key => record.record_id
  }
}


output "record_fqdns" {

  value = {
    for key, record in module.dns_records :
    key => record.record_fqdn
  }
}