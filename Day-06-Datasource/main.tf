data "aws_vpc" "dev" {
  tags = {
    Name = "default-vpc"
    Env  = "dev"
  }
}


data "aws_subnet" "public" {
  vpc_id = data.aws_vpc.dev.id
  tags = {
    Name = "default-subnet-1"
    Env  = "dev"
  }
}

data "aws_security_group" "dev" {
  vpc_id = data.aws_vpc.dev.id
  tags = {
    Name = "Custom-Sg"
    Env  = "dev"
  }
}


data "aws_ami" "web" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}


resource "aws_instance" "name" {
  subnet_id = data.aws_subnet.public.id
  vpc_security_group_ids = [data.aws_security_group.dev.id]
  ami = data.aws_ami.web.id
  instance_type = var.instance_type
  tags = {
    Name = var.instance_name
    Env = var.env
  }
}
