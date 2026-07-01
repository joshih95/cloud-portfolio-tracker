# input Vaeiables
# AWS region

variable "aws_region" {
description = "In this region project infra will be created"  
type = string
default = "ap-south-1"
}

# enviornment variable
variable "enviornment" {
    description = "this is our project enviorment"
    type = string
    default = "production"
  
}

#business Division
variable "business_department" {
    description = "this describes the organisation unit to which this infra belongs"
    type = string
    default = "engineering department"
}