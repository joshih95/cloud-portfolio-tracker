resource "aws_iam_group" "groups" {
  for_each = toset(var.iam_groups)

  name = each.value
}

resource "aws_iam_group_membership" "devloper_members" {
  name = "hospital_devloper_members"  

  users = [
    aws_iam_user.users["hospital-devloper_1"].name,
    aws_iam_user.users["hospital-devloper_2"].name
  ]

  group = aws_iam_group.groups["hospital-devloper-group"].name
}

resource "aws_iam_group_membership" "operations_members" {
  name = "hospital_operations_members"

  users = [
    aws_iam_user.users["hospital-operations_1"].name,
    aws_iam_user.users["hospital-operations_2"].name
  ]

  group = aws_iam_group.groups["hospital-operations-group"].name
}

resource "aws_iam_group_membership" "devops_members" {
  name = "hospital_devops_members"  

  users = [
    aws_iam_user.users["hospital-devops_user_1"].name,
    aws_iam_user.users["hospital-devops_user_2"].name
  ]

  group = aws_iam_group.groups["hospital-devops-group"].name
}
