resource "aws_vpc" "vpc" {
  cidr_block = var.vpc_cidr
  tags       = var.vpc_tag
}

resource "aws_subnet" "subnet" {
  count                   = length(var.subnets_cidr)
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.subnets_cidr[count.index]
  availability_zone       = var.zone[count.index]
  map_public_ip_on_launch = true
  tags = {
    Name = "pubsubnet-${count.index + 1}"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id
}

resource "aws_route" "route" {
  route_table_id         = aws_vpc.vpc.default_route_table_id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "route_association" {
  count          = length(var.subnets_cidr)
  route_table_id = aws_vpc.vpc.default_route_table_id
  subnet_id      = aws_subnet.subnet[count.index].id
}

