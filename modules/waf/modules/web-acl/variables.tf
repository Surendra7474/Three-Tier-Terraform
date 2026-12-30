variable "name" {
  type = string
}

variable "description" {
  type    = string
  default = "Managed by Terraform"
}

variable "scope" {
  type = string
}

variable "enable_ip_blocklist" {
  type    = bool
  default = true
}

variable "blocked_ip_set_arn" {
  type    = string
  default = null
}


variable "managed_rules" {

  type = map(object({

    name        = string
    vendor_name = string
    priority    = number
    action      = string

  }))

  default = {}

  validation {
    condition = alltrue([
      for rule in values(var.managed_rules) :
      contains(["block", "count"], rule.action)
    ])

    error_message = "Rule action must be block or count."
  }
}


variable "rate_limit" {

  type = object({

    enabled               = bool
    priority              = number
    limit                 = number
    evaluation_window_sec = number
    action                = string

  })

  validation {
    condition = contains(
      ["block", "count"],
      var.rate_limit.action
    )

    error_message = "Rate limit action must be block or count."
  }
}