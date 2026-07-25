output "instance_id" {
  value = data.aws_instance.book_review.id
}

output "instance_type" {
  value = data.aws_instance.book_review.instance_type
}

output "public_ip" {
  value = data.aws_instance.book_review.public_ip
}

output "security_group_id" {
  description = "Security group ID created by Terraform"
  value       = aws_security_group.book_review_sg.id
}
