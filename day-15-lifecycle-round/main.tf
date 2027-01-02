provider "aws" {
  profile = "default"
  region  = "us-east-1"
}

data "aws_ami" "uday" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_vpc" "vpc" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "subnet" {
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1a"
}

resource "aws_instance" "test" {
  ami           = data.aws_ami.uday.id
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.subnet.id
  tags = { Name = "test" }

  lifecycle {
    create_before_destroy = true
  }
}
