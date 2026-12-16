module "vpc" {
  source = "./network(vpc)"
  vpc_name = var.vpc_name
  vpc_cidr = var.vpc_cidr
  vpc_tags = var.vpc_tags
  igw_name = var.igw_name
  availability_zones = var.availability_zones
  public_subnet_cidr = var.public_subnet_cidr
  public_subnet_name = var.public_subnet_name
  private_subnet_cidr = var.private_subnet_cidr
  private_subnet_name = var.private_subnet_name
  route_table_name = var.route_table_name
  private_route_table_name = var.private_route_table_name
  elastic_ip_name = var.elastic_ip_name
  nat_gateway_name = var.nat_gateway_name
  security_group_name = var.security_group_name
  ssh_allowed_ip = var.ssh_allowed_ip
}
