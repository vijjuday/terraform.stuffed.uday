module "dev" {
  source = "../Day-10-TF-Module"

  bucket_name        = "my-s3-bucket-uday-123"
  bucket_acl         = "private"
  versioning_enabled = true
}