
resource "aws_iam_user" "admin" {
  name = "admin"
}

resource "aws_iam_user" "support" {
  name = "support"
}
resource "aws_iam_policy" "bucket_access_policy" {
  name = "s3_bucket_access_policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:*"
        ]
        Resource = [
          aws_s3_bucket.sowmiya-terraform-bucket.arn,
          "${aws_s3_bucket.sowmiya-terraform-bucket.arn}/*"
        ]
      }
    ]
  })
}

resource "aws_iam_user_policy_attachment" "admin_attach" {
  user       = aws_iam_user.admin.name
  policy_arn = aws_iam_policy.bucket_access_policy.arn
}

resource "aws_iam_user_policy_attachment" "support_attach" {
  user       = aws_iam_user.support.name
  policy_arn = aws_iam_policy.bucket_access_policy.arn
}


resource "aws_iam_access_key" "admin_key" {
  user = aws_iam_user.admin.name
}

resource "aws_iam_access_key" "support_key" {
  user = aws_iam_user.support.name
}


output "admin_access_key" {
  value     = aws_iam_access_key.admin_key.id
  sensitive = true
}

output "admin_secret_key" {
  value     = aws_iam_access_key.admin_key.secret
  sensitive = true
}

output "support_access_key" {
  value     = aws_iam_access_key.support_key.id
  sensitive = true
}

output "support_secret_key" {
  value     = aws_iam_access_key.support_key.secret
  sensitive = true
}
