resource "aws_vpc" "my_vpc" {
  cidr_block = var.aws_vpc.cidr_block
  tags = {
    Name = var.aws_vpc.name
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "Route-table-pub"
  }
}
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "Route-table-private"
  }
}
resource "aws_internet_gateway" "rigw" {
  vpc_id = aws_vpc.my_vpc.id
  tags = {
    Name = "Internet-Gateway"
  }
}

resource "aws_route" "route_gate" {
  destination_cidr_block = "0.0.0.0/0"
  route_table_id         = aws_route_table.public.id
  gateway_id             = aws_internet_gateway.rigw.id
  depends_on             = [aws_internet_gateway.rigw]
}

resource "aws_subnet" "pub" {
  count                   = length(var.pub_subnet)
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.pub_subnet[count.index].cidr_block
  availability_zone       = var.pub_subnet[count.index].availability_zone
  map_public_ip_on_launch = var.pub_subnet[count.index].map_public_ip_on_launch
  tags = {
    Name = var.pub_subnet[count.index].name
  }
}

resource "aws_subnet" "pri" {
  count                   = length(var.private_subnet)
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.private_subnet[count.index].cidr_block
  availability_zone       = var.private_subnet[count.index].availability_zone
  map_public_ip_on_launch = var.private_subnet[count.index].map_public_ip_on_launch
  tags = {
    Name = var.private_subnet[count.index].name
  }
}

resource "aws_route_table_association" "public" {
  count          = length(var.pub_subnet)
  route_table_id = aws_route_table.public.id
  subnet_id      = aws_subnet.pub[count.index].id
}

resource "aws_route_table_association" "private" {
  count          = length(var.private_subnet)
  route_table_id = aws_route_table.private.id
  subnet_id      = aws_subnet.pri[count.index].id
}