provider "aws" {
  region = "us-east-2"
}

data "aws_ami" "amazon-linux" {
  most_recent = true

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }

  owners = ["amazon"]
}

resource "aws_instance" "app_server" {
  ami                    = data.aws_ami.amazon-linux.id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  tags = {
    Name = "imanage-ec2"
  }

  # install + start Nginx
  user_data                   = <<-EOF
    #!/bin/bash
    dnf install -y nginx
    systemctl enable --now nginx
  EOF
  user_data_replace_on_change = true
}

resource "aws_security_group" "web_sg" {
  name        = "web_sg"
  description = "Allow HTTP traffic"
}

resource "aws_vpc_security_group_ingress_rule" "allow_my_ip" {
  security_group_id = aws_security_group.web_sg.id
  description       = "Allow HTTP from 209.141.164.109 only"
  cidr_ipv4         = "209.141.164.109/32"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_egress_rule" "allow_all" {
  security_group_id = aws_security_group.web_sg.id
  description       = "Allow all outbound traffic"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # all protocols -> all ports
}

