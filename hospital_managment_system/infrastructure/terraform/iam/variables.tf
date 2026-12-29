variable "aws_region" {
  default = "ap-south-1"
}

variable "iam_users" {
  default = [
    "hospital-devloper_1",
    "hospital-devloper_2",
    "hospital-operations_1",
    "hospital-operations_2",
    "hospital-devops_user_1",
    "hospital-devops_user_2"
  ]
}

variable "iam_groups" {
  default = [
    "hospital-devloper-group",
    "hospital-operations-group",
    "hospital-devops-group"
  ]
}