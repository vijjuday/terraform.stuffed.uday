data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}


resource "aws_vpc" "dev" {
  cidr_block = var.cidr
  tags = {
    Name = var.name
  }
}

resource "aws_subnet" "name" {
  vpc_id     = aws_vpc.dev.id
  cidr_block = "10.0.0.0/25"
  tags = {
    Name = "my_subnet"
  }
}

resource "aws_instance" "dev" {
  ami           = data.aws_ami.al2023.id
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.name.id
  tags = {
    Name = "my_ec2"
  }
}

