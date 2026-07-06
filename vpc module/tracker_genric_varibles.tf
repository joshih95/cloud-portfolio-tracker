# input Vaeiables
# AWS region

variable "aws_region" {
description = "In this region portfolio tracker infra will be created"  
type = string
default = "ap-south-1"
}

# enviornment variable
variable "env" {
    description = "this is our project enviorment"
    type = string
    default = "development"
  
}

#business Division
variable "business" {
    description = "this describes the organisation unit to which this infra belongs"
    type = string
    default = "engineering department"
}