terraform {
  required_version = ">= 1.3.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0, < 7.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

# Mana VPC
resource "aws_vpc" "day_7" {
  cidr_block = "10.0.0.0/16"
  tags = { Name = "day-7-vpc" }
}

resource "aws_subnet" "a" {
  vpc_id            = aws_vpc.day_7.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "ap-south-1a"
  tags = { Name = "dev" }
}

resource "aws_subnet" "b" {
  vpc_id            = aws_vpc.day_7.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "ap-south-1b"
  tags = { Name = "test" }
}

resource "aws_db_subnet_group" "day_7" {
  name       = "day-7-rds"
  subnet_ids = [aws_subnet.a.id, aws_subnet.b.id]
  description = "Subnets for day-7 RDS"
}

resource "aws_security_group" "day_7" {
  name        = "day-7-rds"
  description = "MySQL RDS with no inbound access"
  vpc_id      = aws_vpc.day_7.id
}

resource "aws_db_instance" "day_7" {
  identifier             = "day-7-rds"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  allocated_storage      = 20
  storage_type           = "gp3"
  storage_encrypted      = true
  username               = "dbadmin"
  manage_master_user_password = true
  db_subnet_group_name   = aws_db_subnet_group.day_7.name
  vpc_security_group_ids = [aws_security_group.day_7.id]
  publicly_accessible    = false
  multi_az               = false
  backup_retention_period = 1
  deletion_protection    = false
  skip_final_snapshot    = true
}

output "db_endpoint" {
  description = "MySQL endpoint, reachable only after inbound access is configured."
  value       = aws_db_instance.day_7.address
}

output "master_secret_arn" {
  description = "ARN of the RDS-managed Secrets Manager master credential."
  value       = aws_db_instance.day_7.master_user_secret[0].secret_arn
}
