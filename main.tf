

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "terraform_ec2" {
  ami           = "ami-0fc046003f946a104"
  instance_type = "t2.micro"

  tags = {
    Name        = "Terraform-EC2"
    Environment = "Dev"
    CreatedBy   = "GitHub-Actions"
  }
}

output "ec2_instance_id" {
  value = aws_instance.terraform_ec2.id
}

output "ec2_public_ip" {
  value = aws_instance.terraform_ec2.public_ip
}
