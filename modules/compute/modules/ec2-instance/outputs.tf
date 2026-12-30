output "instance_id" {
  value = aws_instance.main.id
}

output "instance_name" {
  value = aws_instance.main.tags["Name"]
}

output "public_ip" {
  value = aws_instance.main.public_ip
}

output "private_ip" {
  value = aws_instance.main.private_ip
}

output "instance_arn" {
  value = aws_instance.main.arn
}

output "availability_zone" {
  value = aws_instance.main.availability_zone
}