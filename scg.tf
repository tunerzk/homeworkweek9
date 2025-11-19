resource "aws_security_group" "amgscg01" {
  name        ="amgscg01"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.amgvpc.id

  tags = {
    Name ="amgscg01"
  }
}

resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.amgscg01.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         =80
  ip_protocol       = "tcp"
  to_port           =80
}

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.amgscg01.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         =22
  ip_protocol       = "tcp"
  to_port           =22
}

resource "aws_vpc_security_group_egress_rule" "egress" {
  security_group_id = aws_security_group.amgscg01.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv6" {
  security_group_id = aws_security_group.amgscg01.id
  cidr_ipv6         = "::/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}