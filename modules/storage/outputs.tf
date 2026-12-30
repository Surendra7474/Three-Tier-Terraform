output "bucket_ids" {
  value = {
    for key, bucket in module.s3 :
    key => bucket.bucket_id
  }
}

output "bucket_names" {
  value = {
    for key, bucket in module.s3 :
    key => bucket.bucket_name
  }
}

output "bucket_arns" {
  value = {
    for key, bucket in module.s3 :
    key => bucket.bucket_arn
  }
}

output "bucket_domain_names" {
  value = {
    for key, bucket in module.s3 :
    key => bucket.bucket_domain_name
  }
}

output "bucket_regional_domain_names" {
  value = {
    for key, bucket in module.s3 :
    key => bucket.bucket_regional_domain_name
  }
}

output "bucket_regions" {
  value = {
    for key, bucket in module.s3 :
    key => bucket.bucket_region
  }
}