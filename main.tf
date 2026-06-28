resource "aws_s3_bucket" "backup_bucket" {
  bucket        = "kiransarvesh-p19-14194444"
  force_destroy = true

  tags = {
    Name    = "Project19Backup"
    Project = "Capstone"
  }
}

resource "aws_s3_bucket_policy" "https_only" {
  bucket = aws_s3_bucket.backup_bucket.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid = "DenyInsecureTransport"
        Effect = "Deny"
        Principal = "*"
        Action = "s3:*"
        Resource = [
          aws_s3_bucket.backup_bucket.arn,
          "${aws_s3_bucket.backup_bucket.arn}/*"
        ]
        Condition = {
          Bool = {
            "aws:SecureTransport" = "false"
          }
        }
      }
    ]
  })
}

output "bucket_name" {
  value = aws_s3_bucket.backup_bucket.bucket
}
