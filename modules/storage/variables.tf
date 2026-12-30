variable "s3_buckets" {

  type = map(object({

    bucket_name        = string
    force_destroy      = bool
    versioning_enabled = bool

  }))
}