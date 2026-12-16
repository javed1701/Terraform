resource "aws_vpc" "my_vpc" {
  cidr_block = var.vpc_cidr
  tags       = merge(var.vpc_tags, { Name = var.vpc_name })
}

resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.my_vpc.id
  tags   = { Name = var.igw_name }
}

resource "aws_subnet" "public_subnet" {
    count                   = length(var.public_subnet_cidr)
    vpc_id                  = aws_vpc.my_vpc.id
    cidr_block              = var.public_subnet_cidr[count.index]
    availability_zone       = var.availability_zones[count.index]
    map_public_ip_on_launch = true
    tags                    = { Name = var.public_subnet_name[count.index] }
}

resource "aws_subnet" "private_subnet" {
    count                   = length(var.private_subnet_cidr)
    vpc_id                  = aws_vpc.my_vpc.id
    cidr_block              = var.private_subnet_cidr[count.index]
    availability_zone       = var.availability_zones[count.index]
    tags                    = { Name = var.private_subnet_name[count.index] }
    map_public_ip_on_launch = false
}

resource "aws_route_table" "public_route_table" {
    vpc_id = aws_vpc.my_vpc.id
    tags   = { Name = var.route_table_name }
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.my_igw.id
    }
}

resource "aws_route_table_association" "public_route_table_association" {
    route_table_id = aws_route_table.public_route_table.id
    count          = length(var.public_subnet_cidr)
    subnet_id      = aws_subnet.public_subnet[count.index].id
}

resource "aws_eip" "elastic_ip" {
  domain = "vpc"
  tags   = { Name = var.elastic_ip_name }
}

resource "aws_nat_gateway" "nat_gateway" {
    allocation_id    = aws_eip.elastic_ip.id
    subnet_id        = aws_subnet.public_subnet[0].id
    tags             = { Name = var.nat_gateway_name }
    depends_on       = [aws_internet_gateway.my_igw]
}

resource "aws_route_table" "private_route_table" {
    vpc_id = aws_vpc.my_vpc.id
    tags   = { Name = var.private_route_table_name }
    route {
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = aws_nat_gateway.nat_gateway.id
    }
}

resource "aws_route_table_association" "private_route_table_association" {
    route_table_id = aws_route_table.private_route_table.id
    count = length(var.private_subnet_cidr)
    subnet_id = aws_subnet.private_subnet[count.index].id
}

resource "aws_security_group" "vpc_sg" {
  name        = var.security_group_name
  description = "Security group for VPC"
  vpc_id      = aws_vpc.my_vpc.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP"
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.ssh_allowed_ip   # single string
    description = "SSH"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = var.security_group_name }
}   
