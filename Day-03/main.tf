resource "aws_instance" "dev" {
    ami = var.ami_id
    instance_type = var.instance_type
    tags = {
        Name = var.name
    }
}

resource "aws_vpc" "dev" {
    cidr_block = var.vpc_cidr
    tags = {
        Name = var.vpc_name
    }
}
