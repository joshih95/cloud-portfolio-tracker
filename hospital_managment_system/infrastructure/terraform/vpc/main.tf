resource "aws_vpc" "hospital_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "hospital-vpc"
    Environment = var.environment
    Project     = "Hospital-Management"
  }
}

resource "aws_subnet" "frontend_subnet_1" {
  vpc_id                  = aws_vpc.hospital_vpc.id
  cidr_block              = var.frontend_subnet_1_cidr
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true

  tags = {
    Name        = "hospital-frontend-subnet-1"
    Environment = var.environment
  }
}

resource "aws_subnet" "frontend_subnet_2" {
  vpc_id                  = aws_vpc.hospital_vpc.id
  cidr_block              = var.frontend_subnet_2_cidr
  availability_zone       = "ap-south-1b"
  map_public_ip_on_launch = true

  tags = {
    Name        = "hospital-frontend-subnet-2"
    Environment = var.environment
  }
}

resource "aws_subnet" "backend_subnet_1" {
  vpc_id            = aws_vpc.hospital_vpc.id
  cidr_block        = var.backend_subnet_1_cidr
  availability_zone = "ap-south-1a"

  tags = {
    Name        = "hospital-backend-subnet-1"
    Environment = var.environment
  }
}

resource "aws_subnet" "backend_subnet_2" {
  vpc_id            = aws_vpc.hospital_vpc.id
  cidr_block        = var.backend_subnet_2_cidr
  availability_zone = "ap-south-1b"

  tags = {
    Name        = "hospital-backend-subnet-2"
    Environment = var.environment
  }
}