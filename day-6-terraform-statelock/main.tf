resource "aws_vpc" "name" {
  cidr_block = "10.0.0.0/16"
  tags = { Name = "test" }
}

resource "aws_subnet" "name" {
  vpc_id = aws_vpc.name.id
  cidr_block = "10.0.0.0/25"
}

resource "aws_s3_bucket" "name" {
  bucket = "uday-day6-testing-98765"
}

resource "aws_sns_topic" "name" {
  name = "test-topic"
}

resource "aws_subnet" "name-2" {
  vpc_id = aws_vpc.name.id
  cidr_block = "10.0.1.0/25"
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners = ["099720109477"]
  filter {
    name = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

resource "aws_instance" "name-3" {
  ami = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  subnet_id = aws_subnet.name-2.id
}
