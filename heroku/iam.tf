# The access keys are issued with `aws iam create-access-key` and set on the apps
# by hand, because Terraform would keep the secrets in plain text in the state.
resource "aws_iam_user" "blade_mcp" {
  name = "blade-mcp"
}

resource "aws_iam_user_policy" "blade_mcp" {
  name = "blade-data-vault-read"
  user = aws_iam_user.blade_mcp.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["s3:ListBucket"]
        Resource = ["arn:aws:s3:::blade-data-vault"]
      },
      {
        Effect   = "Allow"
        Action   = ["s3:GetObject"]
        Resource = ["arn:aws:s3:::blade-data-vault/*"]
      },
    ]
  })
}

resource "aws_iam_user" "staging_blade_ruby_lang" {
  name = "staging-blade-ruby-lang"
}

resource "aws_iam_user_policy" "staging_blade_ruby_lang" {
  name = "blade-data-vault-read"
  user = aws_iam_user.staging_blade_ruby_lang.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      # Without this, S3 answers 403 rather than 404 for a mail that doesn't exist.
      {
        Effect   = "Allow"
        Action   = ["s3:ListBucket"]
        Resource = ["arn:aws:s3:::blade-data-vault"]
      },
      {
        Effect   = "Allow"
        Action   = ["s3:GetObject"]
        Resource = ["arn:aws:s3:::blade-data-vault/*"]
      },
    ]
  })
}
