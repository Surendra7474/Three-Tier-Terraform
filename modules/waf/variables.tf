variable "waf" {

  type = object({

    name        = string
    description = string
    scope       = string

    enable_ip_blocklist = bool

    ip_set = object({

      name               = string
      description        = string
      ip_address_version = string
      addresses          = list(string)

    })

    managed_rules = map(object({

      name        = string
      vendor_name = string
      priority    = number
      action      = string

    }))

    rate_limit = object({

      enabled               = bool
      priority              = number
      limit                 = number
      evaluation_window_sec = number
      action                = string

    })
  })
}