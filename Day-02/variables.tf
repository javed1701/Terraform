variable "ami_id" {
    description = "The AMI ID to use for the EC2 instance"
    type        = string
}

variable "instance_type" {
    description = "The type of instance to use"
    type        = string
}

variable "name_tag" {
    description = "The Name tag for the EC2 instance"
    type = string
}
