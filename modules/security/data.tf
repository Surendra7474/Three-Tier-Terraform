# CloudFront Managed Prefix List
data "aws_ec2_managed_prefix_list" "cloudfront" {
  name = var.cloudfront_prefix_list_name
}

# Automatically retrieve public IP
data "http" "my_ip" {
  url = "https://checkip.amazonaws.com"
}