 provider "aws" {
  profile = "default"
  region  = "us-east-1"
}

resource "aws_vpc" "vpc" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "subnet" {
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "us-east-1a"
}

locals {
  instance_type = "t3.micro"
  ami_id        = "ami-00be561c77abfcb70"
  instance_name = "example-instance"
}

resource "aws_instance" "example" {
  ami           = local.ami_id
  instance_type = local.instance_type
  subnet_id     = aws_subnet.subnet.id

  tags = {
    Name = local.instance_name
  }
}
