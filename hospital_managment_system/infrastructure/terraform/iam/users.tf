resource "aws_iam_user" "users" {
  for_each = toset(var.iam_users)

  name = each.value
}