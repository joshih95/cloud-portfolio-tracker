resource "aws_iam_policy" "developer_policy" {
  name = "Hospital_developer_policy"
  description = "Read-only AWS access for Hospital developers"

policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "ec2:Describe*",
          "s3:ListAllMyBuckets",
          "rds:Describe*",
          "cloudwatch:Describe*",
          "cloudwatch:Get*",
          "cloudwatch:List*",
          "logs:Describe*",
          "logs:Get*",
          "logs:FilterLogEvents"
        ]

        Resource = "*"
      }
    ]
  })
}