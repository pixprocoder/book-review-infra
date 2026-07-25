output "instance_id" {
  value = data.aws_instance.book_review.id
}

output "instance_type" {
  value = data.aws_instance.book_review.instance_type
}

output "public_ip" {
  value = data.aws_instance.book_review.public_ip
}

output "ubuntu_ami_id" {
  description = "Latest Ubuntu 24.04 AMI"
  value       = data.aws_ami.ubuntu.id
}

output "security_group_id" {
  description = "Security group ID created by Terraform"
  value       = aws_security_group.book_review_sg.id
}


# new instance
# output "new_instance_id" {
#   description = "New EC2 instance ID created by Terraform"
#   value       = aws_instance.book_review.id
# }
#
# output "new_instance_public_ip" {
#   description = "New EC2 public IP"
#   value       = aws_instance.book_review.public_ip
# }
