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
  ami           = data.aws_ami.amazon-linux.id
  instance_type = "t3.micro"

  tags = {
    Name = "imanage-ec2"
  }
}

