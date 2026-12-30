resource "aws_route_table" "main" {
  vpc_id = var.vpc_id

  tags = {
    Name = var.route_table_name
  }
}

resource "aws_route" "internet_access" {
  count = var.create_internet_route ? 1 : 0

  route_table_id         = aws_route_table.main.id
  destination_cidr_block = var.route_cidr_block
  gateway_id             = var.igw_id
}

resource "aws_route_table_association" "main" {
  count          = length(var.subnet_ids)
  subnet_id      = var.subnet_ids[count.index]
  route_table_id = aws_route_table.main.id
}