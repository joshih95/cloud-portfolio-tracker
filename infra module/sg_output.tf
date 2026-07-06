# AWS EC2 Security Group Terraform Outputs

# Web tier Host Security Group Outputs
## tracker_sg_group_id
output "tracker_sg_group_id" {
  description = "The ID of the security group"
  #value       = module.tracker_sg.this_security_group_id
  value       = module.tracker_sg.security_group_id
}

## tracker_sg_group_id
output "tracker_sg_group_vpc_id" {
  description = "The VPC ID"
  # value       = module.tracker_sg.this_security_group_vpc_id
  value       = module.tracker_sg.security_group_vpc_id
}

## tracker_sg_group_name
output "tracker_sg_group_name" {
  description = "The name of the security group"
  #value       = module.tracker_sg.this_security_group_name
  value       = module.tracker_sg.security_group_name
}

# backend EC2 Instances Security Group Outputs
## backend_sg_group_id
output "backend_sg_group_id" {
  description = "The ID of the security group"
  #value       = module.backend_sg.this_security_group_id
  value       = module.backend_sg.security_group_id
}

## backend_sg_group_vpc_id
output "backend_sg_group_vpc_id" {
  description = "The VPC ID"
  #value       = module.backend_sg.this_security_group_vpc_id
  value       = module.backend_sg.security_group_vpc_id
}

## backend_sg_group_name
output "backend_sg_group_name" {
  description = "The name of the security group"
  #value       = module.backend_sg.this_security_group_name
  value       = module.backend_sg.security_group_name
}