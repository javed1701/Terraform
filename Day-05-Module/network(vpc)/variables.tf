variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
  default     = ""
} 

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = ""
}

variable "vpc_tags" {
  description = "Tags for the VPC"
  type        = map(string)
  default     = {}
}

variable "igw_name" {
  description = "Name of the Internet Gateway"
  type        = string
  default     = ""
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
  default     = []
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = list(string)
  default     = []
}


variable "public_subnet_name" {
  description = "Name of the public subnet"
  type        = list(string)
  default     = []
}

variable "private_subnet_cidr" {
  description = "CIDR block for private subnet"
  type = list(string)
  default = []
}

variable "private_subnet_name" {
  description = "Name of the private subnet"
  type        = list(string)
  default     = []
}



variable "internet_gateway_name" {
  description = "Name of the Internet Gateway"
  type        = string
  default     = ""
}

variable "route_table_name" {
  description = "Name of the Route Table"
  type        = string
  default     = ""
}

variable "route_table_association_name" {
  description = "Name of the Route Table Association"
  type        = string
  default     = ""
}

variable "elastic_ip_name" {
  description = "Name of the Elastic IP"
  type        = string
  default     = ""
}

variable "nat_gateway_name" {
  description = "Name of the NAT Gateway"
  type        = string
  default     = ""
}

variable "private_route_table_name" {
    description = "Name of the private route table"
    type        = string
    default     = ""
}

variable "security_group_name" {
    description = "Name of the security group"
    type        = string
    default     = ""
}

variable "ssh_allowed_ip" {
    description = "Allowed IP for SSH access"
    type        = list(string)
    default     = []
}

