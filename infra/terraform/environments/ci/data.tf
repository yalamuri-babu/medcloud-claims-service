data "aws_vpc" "ci" {
  id = var.vpc_id
}

data "aws_subnet" "public" {
  id = var.public_subnet_id
}

data "aws_subnet" "private" {
  id = var.private_subnet_id
}

data "aws_route_table" "private" {
  route_table_id = var.private_route_table_id
}

data "aws_internet_gateway" "ci" {
  internet_gateway_id = var.internet_gateway_id
}
