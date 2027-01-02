provider "aws" {
  region = "ap-south-1"
}

variable "create_bucket" {
  type    = bool
  default = true
}

resource "aws_s3_bucket" "example" {
  count  = var.create_bucket ? 1 : 0
  bucket = "uday-day14-conditions-12345"
}
