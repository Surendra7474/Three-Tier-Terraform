# IAM Role
resource "aws_iam_role" "main" {

  name               = var.role_name
  assume_role_policy = var.assume_role_policy

  tags = {
    Name = var.role_name
  }
}


# Attach AWS Managed Policies
resource "aws_iam_role_policy_attachment" "managed" {

  for_each = toset(var.policy_arns)

  role       = aws_iam_role.main.name
  policy_arn = each.value
}


# Custom Inline Policies
resource "aws_iam_role_policy" "custom" {

  for_each = var.inline_policies

  name   = each.key
  role   = aws_iam_role.main.name
  policy = each.value
}


# IAM Instance Profile
resource "aws_iam_instance_profile" "main" {

  name = var.instance_profile_name
  role = aws_iam_role.main.name

  tags = {
    Name = var.instance_profile_name
  }
}