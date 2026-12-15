
# AWS Region

variable "aws_region" {
  type    = string
  default = "us-east-1"
}

# AMI ID

variable "ami_id" {
  type = string
}

# EC2 Instance Type

variable "instance_type" {
  type    = list(string)
  default = ["t2.micro", "t3.micro", "t3.small"]
}

# List Variable - Allowed Ports

variable "allowed_ports" {
  type    = list(number)
  default = [80, 443]
}

# Map Variable - Instance Tags

variable "instance_tags" {
  type = map(string)

  default = {
    Name        = "FoodServer"
    Environment = "Development"
    ManagedBy   = "Terraform"
    Project     = "FoodApp"
  }
}



