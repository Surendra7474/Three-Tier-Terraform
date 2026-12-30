variable "zone_id" {
  type = string
}

variable "record_name" {
  type = string
}

variable "record_type" {
  type = string
}

variable "ttl" {
  type    = number
  default = 300
}

variable "records" {
  type    = list(string)
  default = null
}

variable "alias" {

  type = object({
    name                   = string
    zone_id                = string
    evaluate_target_health = bool
  })

  default = null
}