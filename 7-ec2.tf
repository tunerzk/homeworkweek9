resource "aws_instance" "web_server" {
  ami                         = "ami-00e15f0027b9bf02b"
  associate_public_ip_address = true
  instance_type               = "t3.micro"
  # key_name = 
  vpc_security_group_ids = [aws_security_group.amgscg01.id]
  subnet_id              = aws_subnet.public-us-west-2a.id

  user_data = file("user_data.sh")

  tags = {
    Name = "web_server"
  }
}