vpc_name = "my-vpc-module"
vpc_cidr = "10.0.0.0/16"
vpc_tags = {
  Environment = "Development"
  Project     = "TerraformModule"
}
igw_name = "my-igw-module"
availability_zones = ["us-east-1a", "us-east-1b"]
public_subnet_cidr = ["10.0.0.0/24", "10.0.1.0/24"]
public_subnet_name = ["my-public-subnet-1", "my-public-subnet-2"]
private_subnet_cidr = ["10.0.100.0/24", "10.0.101.0/24"]
private_subnet_name = ["my-private-subnet-1", "my-private-subnet-2"]
route_table_name = "my-public-route-table"
private_route_table_name = "my-private-route-table"
elastic_ip_name = "my-elastic-ip"
nat_gateway_name = "my-nat-gateway"
security_group_name = "my-security-group"
ssh_allowed_ip = ["0.0.0.0/0"]