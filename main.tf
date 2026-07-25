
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
