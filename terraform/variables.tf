variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-north-1"
}

variable "instance_id" {
  description = "EC2 instance ID for book review backend"
  type        = string
  default     = "i-014c862ad9c2b5965"
}

variable "project_name" {
  description = "Project name used for tagging"
  type        = string
  default     = "book-review"
}


## new ec2 instance 
# variable "instance_type" {
#   description = "EC2 instance type"
#   type        = string
#   default     = "t3.micro"
# }


