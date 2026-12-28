
resource "aws_iam_group_policy_attachment" "developer_attachment" {
  group      = "hospital-developer-group"
  policy_arn = aws_iam_policy.developer_policy.arn
}

resource "aws_iam_group_policy_attachment" "ops_attachment" {
  group      = "hospital-operations-group"
  policy_arn = aws_iam_policy.ops_policy.arn
}

resource "aws_iam_group_policy_attachment" "devops_attachment" {
  group      = "hospital-devops-group"
  policy_arn = aws_iam_policy.terraform_policy.arn
}