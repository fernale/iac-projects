# vpc/main.tf

resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr_block
  enable_dns_hostnames = true

  tags = {
    Name = var.vpc_name
  }
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = "${var.vpc_name}-igw"
  }
}

resource "aws_subnet" "public" {
  for_each = { for idx, az in var.availability_zones : idx => az }

  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.public_subnet_cidrs[each.key]
  availability_zone       = each.value
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.vpc_name}-public-subnet-${each.key + 1}"
  }
}

resource "aws_subnet" "private" {
  for_each = { for idx, az in var.availability_zones : idx => az }

  vpc_id            = aws_vpc.this.id
  cidr_block        = var.private_subnet_cidrs[each.key]
  availability_zone = each.value

  tags = {
    Name = "${var.vpc_name}-private-subnet-${each.key + 1}"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = "${var.vpc_name}-public-rt"
  }
}

resource "aws_route" "public_internet_access" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.this.id
}

resource "aws_route_table_association" "public" {
  for_each = aws_subnet.public

  subnet_id      = each.value.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = "${var.vpc_name}-private-rt"
  }
}

resource "aws_route_table_association" "private" {
  for_each = aws_subnet.private

  subnet_id      = each.value.id
  route_table_id = aws_route_table.private.id
}

locals {
  private_subnet_ids = [for s in aws_subnet.private : s.id]
}

resource "aws_vpc_endpoint" "ssm" {
  count             = var.create_ssm_vpc_endpoints ? 1 : 0
  service_name      = "com.amazonaws.${var.region}.ssm"
  vpc_endpoint_type = "Interface"
  vpc_id            = aws_vpc.this.id
  subnet_ids        = local.private_subnet_ids
  security_group_ids = [var.ssm_vpc_endpoint_sg_id]
  private_dns_enabled = true
}

resource "aws_vpc_endpoint" "ec2_messages" {
  count             = var.create_ssm_vpc_endpoints ? 1 : 0
  service_name      = "com.amazonaws.${var.region}.ec2messages"
  vpc_endpoint_type = "Interface"
  vpc_id            = aws_vpc.this.id
  subnet_ids        = local.private_subnet_ids
  security_group_ids = [var.ssm_vpc_endpoint_sg_id]
  private_dns_enabled = true
}

resource "aws_vpc_endpoint" "ssmmessages" {
  count             = var.create_ssm_vpc_endpoints ? 1 : 0
  service_name      = "com.amazonaws.${var.region}.ssmmessages"
  vpc_endpoint_type = "Interface"
  vpc_id            = aws_vpc.this.id
  subnet_ids        = local.private_subnet_ids
  security_group_ids = [var.ssm_vpc_endpoint_sg_id]
  private_dns_enabled = true
}

