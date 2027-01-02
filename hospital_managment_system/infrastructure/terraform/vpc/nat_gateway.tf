# Elastic IP for NAT Gateway
resource "aws_eip" "nat_eip" {
  domain = "vpc"

  tags = {
    Name        = "hospital-nat-eip"
    Environment = var.environment
  }
}

# NAT Gateway
resource "aws_nat_gateway" "hospital_nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.frontend_subnet_1.id

  tags = {
    Name        = "hospital-nat-gateway"
    Environment = var.environment
  }

  depends_on = [aws_internet_gateway.hospital_igw]
}