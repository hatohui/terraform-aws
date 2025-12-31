resource "aws_iam_group_policy" "developers_policy" {
  name = "developers_policy"
  group = aws_iam_group.developers.name

  policy = jsonencode({
    Version = "2012-10-17"
    Id = "developers_policy"
    Statement = [
      {
        Action = [
          "ec2:Describe*",
          "s3:ListBucket"
        ]
        Effect   = "Allow"
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_group_policy" "admin_policy" {
  name = "admin_policy"
  group = aws_iam_group.admin.name

  policy = jsonencode({
    Version = "2012-10-17"
    Id = "admin_policy"
    Statement = [
      {
        Action = "*"
        Effect   = "Allow"
        Resource = "*"
      }
    ]
  })
}