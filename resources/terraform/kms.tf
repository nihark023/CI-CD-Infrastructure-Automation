resource "aws_kms_key" "s3_key" {
  description             = "KMS key for S3 bucket encryption in ${var.environment}"
  deletion_window_in_days = 7
  enable_key_rotation     = true

  /* policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "Enable IAM User Permissions"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
        }
        Action   = "kms:*"
        Resource = "*"
      }
    ]
  }) */

  tags = local.common_tags
}

resource "aws_kms_alias" "s3_key_alias" {
  name          = "alias/${local.bucket_name}-key"
  target_key_id = aws_kms_key.s3_key.key_id
}
