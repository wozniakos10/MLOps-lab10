


variable "exercsise_number" {
  description = "The exercise number for naming resources"
  type        = number
  default     = 2
}

variable "regions" {
  type    = list(string)
  default = ["us-east-1", "us-west-2"]
}

variable "bucket_name_prefix" {
  type    = string
  default = "my-bucket"
}


variable "s3_storage_class" {
  type    = string
  default = "GLACIER_IR"
}

variable "s3_storage_days" {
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
