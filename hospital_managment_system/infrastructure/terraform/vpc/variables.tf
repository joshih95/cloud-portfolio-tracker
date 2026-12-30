variable "vpc_cidr" {
  description = "CIDR block for Hospital Management VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "frontend_subnet_1_cidr" {
  description = "Public subnet in AZ 1"
  type        = string
  default     = "10.0.1.0/24"
}

variable "frontend_subnet_2_cidr" {
  description = "Public subnet in AZ 2"
  type        = string
  default     = "10.0.2.0/24"
}

variable "backend_subnet_1_cidr" {
  description = "Private subnet in AZ 1"
  type        = string
  default     = "10.0.11.0/24"
}

variable "backend_subnet_2_cidr" {
  description = "Private subnet in AZ 2"
  type        = string
  default     = "10.0.12.0/24"
}

variable "environment" {
  description = "Project environment"
  type        = string
  default     = "dev"
}