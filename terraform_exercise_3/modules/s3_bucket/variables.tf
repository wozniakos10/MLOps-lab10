


variable "bucket_name_prefix" {
  type    = string
  default = "my-bucket"
}


variable "region"{
    type = string
    default = "us-east-1"
}

variable "random_suffix" {
  type    = string
}

variable "s3_lifecycle_storage_class" {
  type    = string
  default = "GLACIER_IR"
}

variable "s3_lifecycle_days" {
  type    = number
  default = 90

}

variable "s3_versioning_enabled" {
  type    = bool
  default = true
}

variable "s3_lifecycle_enabled" {
  type    = bool
  default = true
}
