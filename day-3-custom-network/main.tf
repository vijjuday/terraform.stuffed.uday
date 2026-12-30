# 1. AMI - Latest Amazon Linux
data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

# 2. VPC - Nee Own Land
resource "aws_vpc" "dev" {
  cidr_block = "10.0.0.0/16"
  tags = { Name = "dev-vpc" }
}

# 3. Public Subnet - Road Pakkana Sthalam
resource "aws_subnet" "dev-pub-1" {
  vpc_id                  = aws_vpc.dev.id
  cidr_block              = "10.0.0.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true
  tags = { Name = "dev-pub-1" }
}

# 4. Private Subnet - Lopala Sthalam
resource "aws_subnet" "dev-pvt-2" {
  vpc_id            = aws_vpc.dev.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "ap-south-1a"
  tags = { Name = "dev-pvt-2" }
}

# 5. Internet Gateway - Main Gate
resource "aws_internet_gateway" "dev" {
  vpc_id = aws_vpc.dev.id
  tags = { Name = "dev-igw" }
}

# 6. Route Table - Road Map
resource "aws_route_table" "dev" {
  vpc_id = aws_vpc.dev.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.dev.id
  }
  tags = { Name = "dev-rt" }
}

# 7. Association - Pub Subnet ki Road Connect
resource "aws_route_table_association" "dev" {
  subnet_id      = aws_subnet.dev-pub-1.id
  route_table_id = aws_route_table.dev.id
}

# 8. Security Group - Watchman
resource "aws_security_group" "sg" {
  name   = "custom-sg"
  vpc_id = aws_vpc.dev.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 9. EC2 - Nee Server
resource "aws_instance" "dev" {
  ami                    = data.aws_ami.al2023.id
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.dev-pub-1.id
  vpc_security_group_ids = [aws_security_group.sg.id]
  tags = { Name = "dev-ec2" }
}

# 10. S3 Bucket - Store Room
resource "aws_s3_bucket" "devybuj" {
  bucket = "devybuj-uday-123"
}
