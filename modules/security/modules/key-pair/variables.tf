variable "key_pair_name" {
  description = "Name of the EC2 key pair"
  type        = string
}

variable "public_key" {
  description = "Public SSH key content"
  type        = string
}