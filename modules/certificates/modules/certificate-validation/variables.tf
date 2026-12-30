variable "zone_id" {
  type = string
}


variable "certificate_arn" {
  type = string
}


variable "domain_validation_options" {

  type = set(object({

    domain_name           = string
    resource_record_name  = string
    resource_record_type  = string
    resource_record_value = string

  }))
}