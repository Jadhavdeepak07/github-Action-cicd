
provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "my_ec2" {
  ami                         = "ami-0fc046003f946a104"
  instance_type               = "t2.micro"
  subnet_id                   = "subnet-07a1b04028081083e"
  associate_public_ip_address = true

  tags = {
    Name = "GitHub-Actions-EC2"
  }
}

output "ec2_instance_id" {
  value = aws_instance.my_ec2.id
}

output "ec2_public_ip" {
  value = aws_instance.my_ec2.public_ip
}
