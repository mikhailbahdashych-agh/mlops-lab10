output "bucket_arns" {
  description = "ARN of the bucket in each region"
  value = {
    "${var.regions[0]}" = aws_s3_bucket.s3_us_east_1.arn,
    "${var.regions[1]}" = aws_s3_bucket.s3_us_west_2.arn,
  }
}

output "bucket_regions" {
  description = "Region of each bucket"
  value = {
    "${aws_s3_bucket.s3_us_east_1.id}" = var.regions[0],
    "${aws_s3_bucket.s3_us_west_2.id}" = var.regions[1],
  }
}

output "bucket_replication_status" {
  description = "Replication status of each bucket"
  value = {
    "${aws_s3_bucket.s3_us_east_1.id}" = var.replication_enabled ? "Enabled (source)" : "Disabled",
    "${aws_s3_bucket.s3_us_west_2.id}" = var.replication_enabled ? "Enabled (destination)" : "Disabled",
  }
}
