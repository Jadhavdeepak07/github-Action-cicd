# craetion of ec2 server github action
provider "aws" {
  region = "ap-south-1"
}
resource "aws_instance" "my_ec2" {
  ami           = "ami-0fc046003f946a104"
  instance_type = "t2.micro"
  tags = {
    Name = "MyEC2Instance"
  }
}
