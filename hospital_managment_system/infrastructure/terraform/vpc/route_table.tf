resource "aws_route_table" "frontend_route" {
  vpc_id = aws_vpc.hospital_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.hospital_igw.id
  }

  tags = {
    Name        = "hospital-frontend-route"
    Environment = var.environment
  }
}

resource "aws_route_table" "backend_route" {
  vpc_id = aws_vpc.hospital_vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.hospital_nat.id
  }

  tags = {
    Name        = "hospital-backend-route"
    Environment = var.environment
  }
}
resource "aws_route_table_association" "frontend_subnet_1_association" {
  subnet_id      = aws_subnet.frontend_subnet_1.id
  route_table_id = aws_route_table.frontend_route.id
}

resource "aws_route_table_association" "frontend_subnet_2_association" {
  subnet_id      = aws_subnet.frontend_subnet_2.id
  route_table_id = aws_route_table.backend_route.id
}
resource "aws_route_table_association" "backend_subnet_1_association" {
  subnet_id      = aws_subnet.backend_subnet_1.id
  route_table_id = aws_route_table.backend_route.id
}

resource "aws_route_table_association" "backend_subnet_2_association" {
  subnet_id      = aws_subnet.backend_subnet_2.id
  route_table_id = aws_route_table.backend_route.id
}