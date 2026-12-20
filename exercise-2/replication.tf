# Copies new objects from the us-east-1 bucket to the us-west-2 bucket.

# role that S3 assumes to copy the objects
resource "aws_iam_role" "replication" {
  count = var.replication_enabled ? 1 : 0
  name  = "${var.bucket_name_prefix}-replication-${random_id.bucket_suffix[0].hex}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "s3.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy" "replication" {
  count = var.replication_enabled ? 1 : 0
  name  = "s3-replication"
  role  = aws_iam_role.replication[0].id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["s3:GetReplicationConfiguration", "s3:ListBucket"]
        Resource = aws_s3_bucket.s3_us_east_1.arn
      },
      {
        Effect = "Allow"
        Action = [
          "s3:GetObjectVersionForReplication",
          "s3:GetObjectVersionAcl",
          "s3:GetObjectVersionTagging",
        ]
        Resource = "${aws_s3_bucket.s3_us_east_1.arn}/*"
      },
      {
        Effect   = "Allow"
        Action   = ["s3:ReplicateObject", "s3:ReplicateDelete", "s3:ReplicateTags"]
        Resource = "${aws_s3_bucket.s3_us_west_2.arn}/*"
      },
    ]
  })
}

resource "aws_s3_bucket_replication_configuration" "us_east_1_to_us_west_2" {
  count  = var.replication_enabled ? 1 : 0
  bucket = aws_s3_bucket.s3_us_east_1.id
  role   = aws_iam_role.replication[0].arn

  rule {
    id     = "replicate-all"
    status = "Enabled"

    filter {} # apply to all objects

    delete_marker_replication {
      status = "Disabled"
    }

    destination {
      bucket = aws_s3_bucket.s3_us_west_2.arn
    }
  }

  # replication requires versioning on both buckets
  depends_on = [
    aws_s3_bucket_versioning.s3_us_east_1,
    aws_s3_bucket_versioning.s3_us_west_2,
  ]
}
