
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket = "pixprocoder-terraform-state"
    key    = "book_review/terraform.sfstate"
    region = "eu-north-1"
  }
}

provider "aws" {
  region = var.aws_region
}


# Data source - fetch the existing EC@ instance by it's Elastic IP
data "aws_instance" "book_review" {
  instance_id = var.instance_id
}


# Ubuntu AMI lookup
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Security group
resource "aws_security_group" "book_review_sg" {
  name        = "${var.project_name}-sg"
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

# new ec2 instance create
# resource "aws_instance" "book_review" {
#   ami           = data.aws_ami.ubuntu.id
#   instance_type = var.instance_type
#
#   vpc_security_group_ids = [aws_security_group.book_review_sg.id]
#
#   tags = {
#     Name      = "${var.project_name}-server"
#     Project   = var.project_name
#     ManagedBy = "terraform"
#   }
# }


## stroring to s3 bucket
resource "aws_s3_bucket" "terraform_state" {
  bucket = "pixprocoder-terraform-state"


  tags = {
    Name     = "terraform-state"
    ManageBy = "terraform"
  }
}

resource "aws_s3_bucket_versioning" "terraform_sate" {
  bucket = aws_s3_bucket.terraform_state.id

  versioning_configuration {
    status = "Enabled"
  }

}

resource "aws_s3_bucket_server_side_encryption_configuration" "terraform_sate" {
  bucket = aws_s3_bucket.terraform_state.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
