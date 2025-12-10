

resource "aws_s3_bucket" "this" {
   bucket = "${var.bucket_name_prefix}-${var.region}-${var.random_suffix}"
}

resource "aws_s3_bucket_versioning" "this" {
   bucket = aws_s3_bucket.this.id

   versioning_configuration {
      status = local.versioning_status
   }
}

resource "aws_s3_bucket_lifecycle_configuration" "this" {
   bucket = aws_s3_bucket.this.id

   rule {
      id     = "transition-to-glacier"
      status = local.lifecycle_status

      transition {
         days          = var.s3_lifecycle_days
         storage_class = var.s3_lifecycle_storage_class
      }
   }
}