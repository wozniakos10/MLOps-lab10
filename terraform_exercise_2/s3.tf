# s3.tf

resource "random_id" "bucket_suffix" {
  count       = length(var.regions) # notice new option - it will create N resources that can be accesses by [index]
  byte_length = 4
}


resource "aws_s3_bucket" "s3_region_0" {
  bucket = "${var.bucket_name_prefix}-${var.regions[0]}-${local.name}-${random_id.bucket_suffix[0].hex}" # replace with your own unique name

}

resource "aws_s3_bucket_versioning" "s3_region_0" {
  bucket = aws_s3_bucket.s3_region_0.id

  versioning_configuration {
    status = local.versioning_status
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "s3_region_0" {
  bucket = aws_s3_bucket.s3_region_0.id

  rule {
    id     = "transition-to-${var.s3_storage_class}"
    status = local.lifecycle_status

    transition {
      days          = var.s3_storage_days
      storage_class = var.s3_storage_class
    }
  }
}


# alias provider specified, it will use its configuration
resource "aws_s3_bucket" "s3_region_1" {
  bucket   = "${var.bucket_name_prefix}-${var.regions[1]}-${local.name}-${random_id.bucket_suffix[1].hex}" # replace with your own unique name
  provider = aws.us-west-2



}


resource "aws_s3_bucket_versioning" "s3_region_1" {
  bucket = aws_s3_bucket.s3_region_1.id
  provider = aws.us-west-2
  versioning_configuration {
    status = local.versioning_status
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "s3_region_1" {
  bucket = aws_s3_bucket.s3_region_1.id
  provider = aws.us-west-2
  rule {
    id     = "transition-to-${var.s3_storage_class}"
    status = local.lifecycle_status

    transition {
      days          = var.s3_storage_days
      storage_class = var.s3_storage_class
    }
  }
}
