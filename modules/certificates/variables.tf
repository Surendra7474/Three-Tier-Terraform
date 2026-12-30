variable "zone_id" {
  type = string
}


variable "certificates" {

  type = object({

    cloudfront = object({

      name                      = string
      domain_name               = string
      subject_alternative_names = optional(list(string), [])

    })

    alb = object({

      name                      = string
      domain_name               = string
      subject_alternative_names = optional(list(string), [])

    })

  })
}