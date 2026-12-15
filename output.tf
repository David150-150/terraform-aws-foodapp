
# EC2 Instance ID

output "instance_id" {
  description = "FoodApp EC2 Instance ID"
  value       = aws_instance.FoodApp.id
}

# Public IP Address

output "public_ip" {
  description = "FoodApp EC2 Public IP Address"
  value       = aws_instance.FoodApp.public_ip
}

# Private IP Address

output "private_ip" {
  description = "FoodApp EC2 Private IP Address"
  value       = aws_instance.FoodApp.private_ip
}

# Instance Type

output "instance_type" {
  description = "Selected EC2 Instance Type"
  value       = aws_instance.FoodApp.instance_type
}

# Security Group ID

output "security_group_id" {
  description = "FoodApp Security Group ID"
  value       = aws_security_group.foodapp_sg.id
}
