resource "aws_eip" "nat" {
  count  = var.enable_nat_gateway ? 1 : 0
  domain = "vpc"

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-nat-eip"
  })
}

resource "aws_nat_gateway" "nat" {
  count = var.enable_nat_gateway ? 1 : 0

  allocation_id     = aws_eip.nat[count.index].id
  subnet_id         = data.aws_subnet.public.id
  connectivity_type = "public"

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-nat"
  })

  lifecycle {
    precondition {
      condition     = data.aws_subnet.public.vpc_id == data.aws_vpc.ci.id
      error_message = "Public subnet must belong to the CI VPC."
    }

    precondition {
      condition     = data.aws_subnet.private.vpc_id == data.aws_vpc.ci.id
      error_message = "Private subnet must belong to the CI VPC."
    }

    precondition {
      condition     = data.aws_subnet.public.id != data.aws_subnet.private.id
      error_message = "Public and private subnets must be different."
    }

    precondition {
      condition = contains(
        [for attachment in data.aws_internet_gateway.ci.attachments :
        attachment.vpc_id if attachment.state == "available"],
        data.aws_vpc.ci.id
      )
      error_message = "Internet Gateway must be attached to the CI VPC."
    }
  }
}

resource "aws_route" "private_nat" {
  count = var.enable_nat_gateway ? 1 : 0

  route_table_id         = data.aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat[count.index].id

  lifecycle {
    precondition {
      condition     = data.aws_route_table.private.vpc_id == data.aws_vpc.ci.id
      error_message = "Private route table must belong to the CI VPC."
    }
  }
}