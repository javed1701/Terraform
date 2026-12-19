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

# resource "aws_key_pair" "my-kp" {

#   public_key = file("~/.ssh/terraform_key.pub")
# }

resource "aws_instance" "name" {
  subnet_id              = data.aws_subnet.public.id
  vpc_security_group_ids = [data.aws_security_group.dev.id]
  ami                    = data.aws_ami.web.id
  instance_type          = var.instance_type
  tags = {
    Name = var.instance_name
    Env  = var.env
  }
  key_name = "terraform-key"

}


resource "null_resource" "run_script" {
  triggers = {
    always_run = timestamp() # optional: force re-run every apply
  }
  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file("~/.ssh/terraform_key")
    host        = aws_instance.name.public_ip
  }
  provisioner "remote-exec" {

    inline = [
      "sudo yum update -y",
      "sudo yum install httpd -y",
      "sudo systemctl start httpd",
      "sudo systemctl enable httpd",
      "sudo bash -c \"echo 'Hello there' > /var/www/html/index.html\""
    ]
  }

  provisioner "local-exec" {
    command = "echo 'Hello from local'"
  }

  #copy a file
  provisioner "file" {
    source      = "file100"
    destination = "/home/ec2-user/file100"
  }

  provisioner "file" {
    source      = "script.sh"
    destination = "/home/ec2-user/script.sh"
  }

}