resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.amgvpc.id

  tags = {
    Name    = "amgvpc_IG"
    Service = "application1"
    Owner   = "Luke"
    Planet  = "Musafar"
  }
}