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
