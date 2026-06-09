provider "aws" {
  region = "us-east-1"
}

#1. Firewall
resource "aws_security_group" "allow_ssh" {
  name         = "allow_ssh"
  description  = "Allow SSH inbound traffic"

  ingress {
   from_port   = 22
   to_port     = 22
   protocol    = "tcp"
   cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
   from_port   = 0
   to_port     = 0
   protocol    = "-1"
   cidr_blocks = ["0.0.0.0/0"]
  }
}

# Server

resource "aws_instance" "my_server" {
  ami		= "ami-01816d07b1128cd2d" #Amazon Linux 2023
  instance_type = "t3.micro"
  key_name      = "my-terraform-key"
  
  vpc_security_group_ids =["sg-04f9a1cfd19592e07"]

  user_data = <<-EOF
             #!/bin/bash
             sudo dnf update -y
             sudo dnf install -y nginx
             sudo systemctl start nginx
             sudo systemctl enable nginx
             EOF
	
  tags = {
    Name = "MyFirstServer"
  }
}


