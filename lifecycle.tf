resource "aws_s3_bucket_lifecycle_configuration" "lifecycle_rules" {
  bucket = aws_s3_bucket.sowmiya-terraform-bucket.id

  rule {
    id     = "move-to-IA-and-delete-old"
    status = "Enabled"

    # Apply to all objects in the bucket
    filter {
      prefix = ""
    }

    # Transition objects to STANDARD_IA after 30 days
    transition {
      days          = 30
      storage_class = "STANDARD_IA"
    }

    # Transition objects to GLACIER after 90 days
    transition {
      days          = 90
      storage_class = "GLACIER"
    }

    # Expire (delete) objects after 365 days
    expiration {
      days = 365
    }
  }
}
