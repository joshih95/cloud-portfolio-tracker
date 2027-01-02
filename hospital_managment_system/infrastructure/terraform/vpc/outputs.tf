output "vpc_id" {
  description = "Hospital VPC ID"
  value       = aws_vpc.hospital_vpc.id
}

output "frontend_subnet_ids" {
  description = "Public subnet IDs"
  value = [
    aws_subnet.frontend_subnet_1.id,
    aws_subnet.frontend_subnet_2.id
  ]
}

output "backend_subnet_ids" {
  description = "backend subnet IDs"
  value = [
    aws_subnet.backend_subnet_1.id,
    aws_subnet.backend_subnet_2.id
  ]
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = aws_internet_gateway.hospital_igw.id
}

output "nat_gateway_id" {
  description = "NAT Gateway ID"
  value       = aws_nat_gateway.hospital_nat.id
}

output "public_route_table_id" {
  description = "Public route table ID"
  value       = aws_route_table.frontend_route.id
}

output "private_route_table_id" {
  description = "Private route table ID"
  value       = aws_route_table.backend_route.id
}