output "vpc_id" {
  description = "Printing vpc id"
  value       = data.aws_vpc.dev.id
}

output "subnet_id" {
  description = "Printing subnet id"
  value       = data.aws_subnet.public.id
}

output "security_grp" {
  description = "Security group id"
  value       = data.aws_security_group.dev.id
}

output "ami_id" {
  description = "ami id for server"
  value       = data.aws_ami.web.id
}