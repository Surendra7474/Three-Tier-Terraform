module "s3" {

  source = "./modules/s3"

  for_each = var.s3_buckets

  bucket_name        = each.value.bucket_name
  force_destroy      = each.value.force_destroy
  versioning_enabled = each.value.versioning_enabled
}