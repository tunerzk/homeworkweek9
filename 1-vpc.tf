# VPC resource
# This creates the virtual private cloud
resource "aws_vpc" "amgvpc" {
  
  # region = "us-west-2"
  
  cidr_block           = "10.105.0.0/16"
  
  tags = {
    Name = "amgvpc"
  }

}