##############################
# VPC
##############################
resource "aws_vpc" "vpc" {
  cidr_block           = var.VPC.cidr
  instance_tenancy     = var.VPC.instance_tenancy
  enable_dns_support   = var.VPC.dns_support
  enable_dns_hostnames = var.VPC.dns_hostname

  tags = {
    Name        = format("%s-%s", "ifx", var.ENVIRONMENT)
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }
}

##############################
# Subnets
##############################
# Public Subnet 1
resource "aws_subnet" "public_subnet_1" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.PUBLIC_SUBNET_1.cidr_block
  map_public_ip_on_launch = var.PUBLIC_SUBNET_1.mpiol
  availability_zone       = format("%s%s", var.AWS_REGION, "a")

  tags = {
    Name        = format("%s-%s-%s", "ifx", var.ENVIRONMENT, "public-subnet-1")
    Role        = var.PUBLIC_SUBNET_1.role
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }
}

# Public Subnet 2
resource "aws_subnet" "public_subnet_2" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.PUBLIC_SUBNET_2.cidr_block
  map_public_ip_on_launch = var.PUBLIC_SUBNET_2.mpiol
  availability_zone       = format("%s%s", var.AWS_REGION, "b")

  tags = {
    Name        = format("%s-%s-%s", "ifx", var.ENVIRONMENT, "public-subnet-2")
    Role        = var.PUBLIC_SUBNET_2.role
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }
}

# Token Private Subnet 1
resource "aws_subnet" "token_private_subnet_1" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.TOKEN_PRIVATE_SUBNET_1.cidr_block
  map_public_ip_on_launch = var.TOKEN_PRIVATE_SUBNET_1.mpiol
  availability_zone       = format("%s%s", var.AWS_REGION, "a")

  tags = {
    Name        = format("%s-%s-%s", "ifx", var.ENVIRONMENT, "token-private-subnet-1")
    Role        = var.TOKEN_PRIVATE_SUBNET_1.role
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }
}

# Token Private Subnet 2
resource "aws_subnet" "token_private_subnet_2" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.TOKEN_PRIVATE_SUBNET_2.cidr_block
  map_public_ip_on_launch = var.TOKEN_PRIVATE_SUBNET_2.mpiol
  availability_zone       = format("%s%s", var.AWS_REGION, "b")

  tags = {
    Name        = format("%s-%s-%s", "ifx", var.ENVIRONMENT, "token-private-subnet-2")
    Role        = var.TOKEN_PRIVATE_SUBNET_2.role
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }
}

# Wallet Private Subnet 1
resource "aws_subnet" "wallet_private_subnet_1" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.WALLET_PRIVATE_SUBNET_1.cidr_block
  map_public_ip_on_launch = var.WALLET_PRIVATE_SUBNET_1.mpiol
  availability_zone       = format("%s%s", var.AWS_REGION, "a")

  tags = {
    Name        = format("%s-%s-%s", "ifx", var.ENVIRONMENT, "wallet-private-subnet-1")
    Role        = var.WALLET_PRIVATE_SUBNET_1.role
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }
}

# Wallet Private Subnet 2
resource "aws_subnet" "wallet_private_subnet_2" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.WALLET_PRIVATE_SUBNET_2.cidr_block
  map_public_ip_on_launch = var.WALLET_PRIVATE_SUBNET_2.mpiol
  availability_zone       = format("%s%s", var.AWS_REGION, "b")

  tags = {
    Name        = format("%s-%s-%s", "ifx", var.ENVIRONMENT, "wallet-private-subnet-2")
    Role        = var.WALLET_PRIVATE_SUBNET_2.role
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }
}

##############################
# Internet Gateway
##############################
resource "aws_internet_gateway" "internet_gw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name        = format("%s-%s-%s", "ifx", var.ENVIRONMENT, "internet-gw")
    Role        = "ifx-internet-gw"
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }
}

##############################
# Elastic IP for NAT
##############################
resource "aws_eip" "eip" {
  domain = "vpc"

  tags = {
    Name        = format("%s-%s-%s", "ifx", var.ENVIRONMENT, "eip")
    Role        = "ifx-elastic-ip"
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }
}

##############################
# NAT Gateway
##############################
resource "aws_nat_gateway" "nat_gateway" {
  allocation_id = aws_eip.eip.id
  subnet_id     = aws_subnet.public_subnet_1.id

  tags = {
    Name        = format("%s-%s-%s", "ifx", var.ENVIRONMENT, "nat-gateway")
    Role        = "ifx-nat-gateway"
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }
}

##############################
# Route Tables
##############################
# Public Route Table
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name        = format("%s-%s-%s", "ifx", var.ENVIRONMENT, "public-rt")
    Role        = "ifx-public-rt"
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }
}

# Private Route Table
resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name        = format("%s-%s-%s", "ifx", var.ENVIRONMENT, "private-rt")
    Role        = "ifx-private-rt"
    Creator     = var.TAGS["creator"]
    Project     = var.TAGS["project"]
    Environment = var.ENVIRONMENT
  }
}

##############################
# Routes
##############################
# Public Route
resource "aws_route" "public_route" {
  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.internet_gw.id
}

# Private Route
resource "aws_route" "private_route" {
  route_table_id         = aws_route_table.private_rt.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat_gateway.id
}

##############################
# Route Table Associations
##############################
# Public Subnets → Public RT
resource "aws_route_table_association" "public_rt_1_assoc" {
  subnet_id      = aws_subnet.public_subnet_1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_rt_2_assoc" {
  subnet_id      = aws_subnet.public_subnet_2.id
  route_table_id = aws_route_table.public_rt.id
}

# Token Private Subnets → Private RT
resource "aws_route_table_association" "token_private_rt_1_assoc" {
  subnet_id      = aws_subnet.token_private_subnet_1.id
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_route_table_association" "token_private_rt_2_assoc" {
  subnet_id      = aws_subnet.token_private_subnet_2.id
  route_table_id = aws_route_table.private_rt.id
}

# Wallet Private Subnets → Private RT
resource "aws_route_table_association" "wallet_private_rt_1_assoc" {
  subnet_id      = aws_subnet.wallet_private_subnet_1.id
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_route_table_association" "wallet_private_rt_2_assoc" {
  subnet_id      = aws_subnet.wallet_private_subnet_2.id
  route_table_id = aws_route_table.private_rt.id
}
