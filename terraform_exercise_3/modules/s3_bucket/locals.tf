locals{

    versioning_status = var.s3_versioning_enabled ? "Enabled" : "Disabled"
    lifecycle_status = var.s3_lifecycle_enabled ? "Enabled" : "Disabled"

}