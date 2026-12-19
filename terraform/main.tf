#checkov:skip=CKV_AWS_144:Cross-region replication is outside this single-bucket assignment scope.
resource "aws_s3_bucket" "assignment_bucket" {resource "aws_s3_bucket" "assignment_bucket" {
  bucket = "my-secure-pipeline-test-bucket-12345"
}

resource "aws_s3_bucket_public_access_block" "assignment_bucket_access" {
  bucket = aws_s3_bucket.assignment_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "assignment_bucket_versioning" {
  bucket = aws_s3_bucket.assignment_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}
resource "aws_s3_bucket_lifecycle_configuration" "assignment_bucket_lifecycle" {
  bucket = aws_s3_bucket.assignment_bucket.id

  rule {
    id     = "expire-old-objects"
    status = "Enabled"

    filter {}

    expiration {
      days = 365
    }
  }
}
