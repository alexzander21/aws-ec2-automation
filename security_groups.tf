# Create the security Group "Container"
resource "aws_security_group" "web_server_sg" {
   name           = "web-server-sg"
   description    = "Security group for my web server"
   

   tags = {
     Name = "web-server-sg"
   }
}

# Create the "Doorway" (Ingress Rule) for SSH
resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.web_server_sg.id
  cidr_ipv4         = "170.150.29.104/32"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
  description       = "Allow SSH from my home"
}

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
    security_group_id = aws_security_group.web_server_sg.id
    cidr_ipv4         = "0.0.0.0/0" # This IP is universal anyone can visit my website.
    from_port         = 80
    ip_protocol       ="tcp"
    to_port           = 80
    description       = "Allow HTTP traffic from the internet"
}
 
