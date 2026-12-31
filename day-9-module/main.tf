resource "aws_instance" "name-3" {
  ami           = var.ami
  instance_type = var.instance_type
  depends_on = [aws_default_vpc.default]
}

resource "aws_s3_bucket" "test" {
  bucket = var.bucket_name
}
resource "aws_default_vpc" "default" {
}