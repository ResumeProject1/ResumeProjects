resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr_block

  tags = {
    Name = "main"
  }
}

# PUBLIC SUBNETS
resource "aws_subnet" "public1" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public1_subnet_cidr_block
  availability_zone       = var.public1_availability_zone
  map_public_ip_on_launch = true

  tags = {
    Name = "public1"
  }
}

resource "aws_subnet" "public2" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public2_subnet_cidr_block
  availability_zone       = var.public2_availability_zone
  map_public_ip_on_launch = true

  tags = {
    Name = "public2"
  }
}

# PRIVATE SUBNETS
resource "aws_subnet" "private1" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private1_subnet_cidr_block
  availability_zone = var.private1_availability_zone

  tags = {
    Name = "private1"
  }
}

resource "aws_subnet" "private2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private2_subnet_cidr_block
  availability_zone = var.private2_availability_zone

  tags = {
    Name = "private2"
  }
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "main"
  }
}

resource "aws_eip" "nat_eipaz1" {
  tags = {
    Name = "nat-eipaz1"
  }
}

resource "aws_eip" "nat_eipaz2" {
  tags = {
    Name = "nat-eipaz2"
  }
}

resource "aws_nat_gateway" "natgatewayaz1" {
  allocation_id     = aws_eip.nat_eipaz1.id
  connectivity_type = "public"
  availability_mode = "zonal"
  subnet_id         = aws_subnet.public1.id

  depends_on = [aws_internet_gateway.gw]

  tags = {
    Name = "natgatewayaz1"
  }
}

resource "aws_nat_gateway" "natgatewayaz2" {
  allocation_id     = aws_eip.nat_eipaz2.id
  connectivity_type = "public"
  availability_mode = "zonal"
  subnet_id         = aws_subnet.public2.id

  depends_on = [aws_internet_gateway.gw]

  tags = {
    Name = "natgatewayaz2"
  }
}

# PUBLIC ROUTE TABLE (IGW)
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = {
    Name = "public-rt"
  }
}

resource "aws_route_table_association" "public1" {
  subnet_id      = aws_subnet.public1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public2" {
  subnet_id      = aws_subnet.public2.id
  route_table_id = aws_route_table.public_rt.id
}

# PRIVATE ROUTE TABLE (NAT Gateway)
resource "aws_route_table" "private_rt1" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.natgatewayaz1.id
  }

  tags = {
    Name = "private-rt1"
  }
}

resource "aws_route_table" "private_rt2" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.natgatewayaz2.id
  }

  tags = {
    Name = "private-rt2"
  }
}

resource "aws_route_table_association" "private1" {
  subnet_id      = aws_subnet.private1.id
  route_table_id = aws_route_table.private_rt1.id
}

resource "aws_route_table_association" "private2" {
  subnet_id      = aws_subnet.private2.id
  route_table_id = aws_route_table.private_rt2.id
}
