
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-north-1"
}


# Data source - fetch the existing EC@ instance by it's Elastic IP
data "aws_instance" "book_review" {
  instance_id = "i-014c862ad9c2b5965"
}

output "instance_id" {
  value = data.aws_instance.book_review.id
}

output "instance_type" {
  value = data.aws_instance.book_review.instance_type
}

output "public_ip" {
  value = data.aws_instance.book_review.public_ip
}


resource "aws_security_group" "book_review_sg" {
  name        = "book-review-sg"
  description = "Security group for book review backend"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name      = "book-review-sg"
    Project   = "book-review"
    ManagedBy = "terraform"
  }

}


