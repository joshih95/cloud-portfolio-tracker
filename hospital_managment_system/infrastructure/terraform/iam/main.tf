
# Create managed policies

resource "aws_iam_policy" "terraform_policy" {
  name   = "Hospital-Terraform-Deployment-Policy"
  policy = file("${path.module}/policies/devops_group_policy.json")
}

resource "aws_iam_policy" "developer_policy" {
  name   = "Hospital_developer_policy"
  policy = file("${path.module}/policies/developer_group_policy.json")
}

resource "aws_iam_policy" "ops_policy" {
  name   = "Hospital_ops_Policy"
  policy = file("${path.module}/policies/ops_group_policy.json")
}

# Attach policies to existing IAM groups

resource "aws_iam_group_policy_attachment" "devops_attachment" {
  group      = "hospital-devops-group"
  policy_arn = aws_iam_policy.terraform_policy.arn
}

resource "aws_iam_group_policy_attachment" "developer_attachment" {
  group      = "hospital-devloper-group"
  policy_arn = aws_iam_policy.developer_policy.arn
}

resource "aws_iam_group_policy_attachment" "ops_attachment" {
  group      = "hospital-operations-group"
  policy_arn = aws_iam_policy.ops_policy.arn
}
