
variable "ami_id" {
    type = string
    description = "The AMI ID to use for the instance"
}

variable "instance_type" {
    type = string
    description = "The instance type to use for the instance"
}

variable "name" {
    type = string
    description = "The name to assign to the instance"
}

variable "vpc_cidr" {
    type = string
    description = "The CIDR block for the VPC"
}

variable "vpc_name" {
    type = string
    description = "The name to assign to the VPC"
}