
output "bucket_arns" {
  value = {
    "${var.regions[0]}" = aws_s3_bucket.s3_region_0.arn,
    "${var.regions[1]}" = aws_s3_bucket.s3_region_1.arn
  }
}

output "bucket_regions" {
  value = {
    "${aws_s3_bucket.s3_region_0.id}" = var.regions[0],
    "${aws_s3_bucket.s3_region_1.id}" = var.regions[1]
  }
}


output "bucket_versioning_status" {
  value = {
    "${aws_s3_bucket.s3_region_0.id}" = aws_s3_bucket_versioning.s3_region_0.versioning_configuration[0].status,
    "${aws_s3_bucket.s3_region_1.id}" = aws_s3_bucket_versioning.s3_region_1.versioning_configuration[0].status
  }
}


output "bucket_lifecycle_status" {
  value = {
    "${aws_s3_bucket.s3_region_0.id}" = aws_s3_bucket_lifecycle_configuration.s3_region_0.rule[0].status,
    "${aws_s3_bucket.s3_region_1.id}" = aws_s3_bucket_lifecycle_configuration.s3_region_1.rule[0].status
  }
}
