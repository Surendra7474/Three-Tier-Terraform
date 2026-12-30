provider "aws" {
  region = var.region
}

# CloudFront ACM and WAF Provider

provider "aws" {
  alias  = "us_east_1"
  region = "us-east-1"
}