output "iam_users" {
  value = [
    for user in aws_iam_user.users : user.name
  ]
}

output "iam_groups" {
  value = [
    for group in aws_iam_group.groups : group.name
  ]
}
