module "vpc" {
  source     = "./modules/vpc"
  cidr_block = var.vpc_cidr_block
  tags = {
    Name = var.vpc_name
  }
}

module "public_subnets" {
  source   = "./modules/subnet"
  for_each = var.public_subnets

  vpc_id                  = module.vpc.vpc_id
  subnet_cidr_block       = each.value.cidr_block
  availability_zone       = each.value.availability_zone
  subnet_name             = each.value.subnet_name
  map_public_ip_on_launch = true
}

module "private_subnets" {
  source   = "./modules/subnet"
  for_each = var.private_subnets

  vpc_id                  = module.vpc.vpc_id
  subnet_cidr_block       = each.value.cidr_block
  availability_zone       = each.value.availability_zone
  subnet_name             = each.value.subnet_name
  map_public_ip_on_launch = false
}

module "internet_gateway" {
  source   = "./modules/internet-gateway"
  vpc_id   = module.vpc.vpc_id
  igw_name = var.igw_name
}

module "public_route_table" {
  source                = "./modules/route-table"
  vpc_id                = module.vpc.vpc_id
  route_table_name      = var.route_table_name
  igw_id                = module.internet_gateway.igw_id
  create_internet_route = true

  subnet_ids = [
    for subnet in module.public_subnets :
    subnet.subnet_id
  ]
}

module "private_route_tables" {
  source   = "./modules/route-table"
  for_each = var.private_subnets

  vpc_id                = module.vpc.vpc_id
  route_table_name      = each.value.route_table_name
  create_internet_route = false

  subnet_ids = [
    module.private_subnets[each.key].subnet_id
  ]
}

module "endpoint" {
  source        = "./modules/vpc-endpoint"
  vpc_id        = module.vpc.vpc_id
  region        = var.region
  endpoint_name = var.endpoint_name

  route_table_ids = [
    for rt in module.private_route_tables :
    rt.route_table_id
  ]
}