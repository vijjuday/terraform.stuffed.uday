terraform {
  backend "s3" {
    bucket       = "uday-day5-state-98765"
    key          = "terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
  }
}
