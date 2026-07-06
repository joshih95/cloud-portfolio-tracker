# VPC Input Variables

# VPC Name
variable "vpc_name" {
  description = "VPC used in this project"
  type = string 
  default = "portfolio tracker vpc"
}

# VPC CIDR Block
variable "vpc_cidr_block" {
  description = "VPC CIDR Block"
  type = string 
  default = "10.0.0.0/16"
}

# VPC Availability Zones
variable "vpc_availability_zones" {
  description = "VPC Availability Zones"
  type = list(string)
  default = ["ap-south-1a" , "ap-south-1b"]
}

# VPC Public Subnets
variable "vpc_tracker_subnets" {
  description = "VPC Public Subnets"
  type = list(string)
  default = ["10.0.10.0/24", "10.0.11.0/24"]
}

# VPC Private Subnets
variable "vpc_backend_subnets" {
  description = "VPC Private Subnets"
  type = list(string)
  default = ["10.0.20.0/24", "10.0.21.0/24"]
}

# VPC Database Subnets
variable "vpc_database_subnets" {
  description = "VPC Database Subnets"
  type = list(string)
  default = ["10.0.30.0/24", "10.0.31.0/24"]
}

# VPC Create Database Subnet Group (True / False)
variable "vpc_create_database_subnet_group" {
  description = "VPC Create Database Subnet Group"
  type = bool
  default = true 
}

# VPC Create Database Subnet Route Table (True or False)
variable "vpc_database_subnet_route_table" {
  description = "VPC Create Database Subnet Route Table"
  type = bool
  default = true   
}

  
# VPC Enable NAT Gateway (True or False) 
variable "vpc_nat_gateway" {
  description = "Enable NAT Gateways for Private Subnets Outbound Communication"
  type = bool
  default = true  
}

# VPC Single NAT Gateway (True or False)
variable "vpc_single_nat_gateway" {
  description = "Enable only single NAT Gateway in one Availability Zone to save costs during our demos"
  type = bool
  default = true
}