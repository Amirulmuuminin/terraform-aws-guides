# VPC
# ├── Internet Gateway
# ├── Route Table
# └── Subnet
#
# Route Table Association
# ├── connects Subnet
# └── to Route Table


provider "aws" {
  region = "ap-southeast-3"
}

# craete vpc
resource "aws_vpc" "main_vpc" {
  cidr_block = "10.0.0.0/16"
}

# create public igw
resource "aws_internet_gateway" "public_igw" {
  vpc_id = aws_vpc.main_vpc.id
}

# create public route table
resource "aws_route_table" "public_route" {
  vpc_id = aws_vpc.main_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.public_igw.id
  }
}

# craete public subnet
resource "aws_subnet" "public_subnet" {
  vpc_id            = aws_vpc.main_vpc.id
  cidr_block        = "10.0.0.0/24"
  availability_zone = "ap-southeast-1a"
}

# associate route table with subnet
resource "aws_route_table_association" "public_route_assoc" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_route.id
}
