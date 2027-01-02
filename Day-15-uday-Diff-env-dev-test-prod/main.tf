data "aws_ami" "mumbai" {
  provider    = aws.uday-default
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

data "aws_ami" "us" {
  provider    = aws.uday-dev
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_vpc" "default_vpc" {
  provider   = aws.uday-default
  cidr_block = "10.0.0.0/16"
  tags = { Name = "default-vpc" }
}

resource "aws_subnet" "default_subnet" {
  provider          = aws.uday-default
  vpc_id            = aws_vpc.default_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "ap-south-1a"
  tags = { Name = "default-subnet" }
}

resource "aws_vpc" "dev_vpc" {
  provider   = aws.uday-dev
  cidr_block = "10.1.0.0/16"
  tags = { Name = "dev-vpc" }
}

resource "aws_subnet" "dev_subnet" {
  provider          = aws.uday-dev
  vpc_id            = aws_vpc.dev_vpc.id
  cidr_block        = "10.1.1.0/24"
  availability_zone = "us-east-1a"
  tags = { Name = "dev-subnet" }
}

resource "aws_instance" "default" {
  provider      = aws.uday-default
  ami           = data.aws_ami.mumbai.id
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.default_subnet.id
  tags = { Name = "default" }
}

resource "aws_instance" "dev" {
  provider      = aws.uday-dev
  ami           = data.aws_ami.us.id
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.dev_subnet.id
  tags = { Name = "dev" }
}
