resource "aws_iam_policy" "terraform_policy" {
  name = "Hospital-Terraform-Deployment-Policy"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "ec2:*",
          "s3:*",
          "rds:*",
          "logs:*",
          "cloudwatch:*",
          "iam:GetRole",
          "iam:ListRoles",
          "iam:PassRole"
        ]

        Resource = "*"
      }
    ]
  })
}
resource "aws_iam_group_policy_attachment" "devops_attachment" {
  group      = "hospital-devops-group"
  policy_arn = aws_iam_policy.terraform_policy.arn
}