resource "aws_internet_gateway" "hospital_igw" {
  vpc_id = aws_vpc.hospital_vpc.id

  tags = {
    Name        = "hospital-igw"
    Environment = var.environment
    Project     = "Hospital-Management"
  }
}