terraform {
  backend "s3" {
    bucket = "uday-day-6-state-98765"
    key = "terraform.tfstate"
    region = "ap-south-1"
    encrypt = true
    use_lockfile = true
  }
}
