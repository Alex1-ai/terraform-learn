provider "aws" {
  region = "us-east-1"
}

variable "subnet_cidr_block" {
  description = "subnet cidr block"
  type = string
}


variable "vpc_cidr_block" {

  description = "vpc cidr block"

}

resource "aws_vpc" "development-vpc" {
  # cidr_block = "10.0.0.0/16"
  cidr_block = var.vpc_cidr_block
  tags = {
    Name = "development"
    vpc_env: "dev"
  }
}

resource "aws_subnet" "dev-subnet-1" {
  vpc_id = aws_vpc.development-vpc.id
  cidr_block = var.subnet_cidr_block
  # cidr_block = "10.0.10.0/24"
  availability_zone = "us-east-1a"
  tags = {
        Name = "subnet-1-dev"
    }
}

output "dev-vpc-id" {
  value = aws_vpc.development-vpc.id
}
