provider "aws" {
  region = "ap-south-1"
}

data "aws_ami" "latest" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  tags = { Name = "foreach-vpc" }
}

resource "aws_subnet" "main" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "ap-south-1a"
  tags = { Name = "foreach-subnet" }
}

resource "aws_instance" "name" {
  ami           = data.aws_ami.latest.id
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.main.id

  for_each = toset(["dev", "test", "prod"])

  tags = {
    Name = each.value
  }
}