
# Terraform Settings Block

terraform {
  required_version = "~> 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 3.0"
    }
  }
}

# AWS Terraform Provider Block

provider "aws" {
  profile = "default"
  region  = var.aws_region
}

# Security Group Resource

resource "aws_security_group" "foodapp_sg" {
  name        = "FoodApp-SG"
  description = "Security group for FoodApp EC2"

  dynamic "ingress" {                       //This tells Terraform that you want to generate ingress rules dynamically rather than writing each ingress block manually.//
    for_each = toset(var.allowed_ports) #Remember your list in variable.tf : toset() converts that list into a set, which Terraform can iterate over using for_each.

    content {
      from_port   = ingress.value
      to_port     = ingress.value
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"] #This means traffic from any IPv4 address is allowed.
    }
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" #This means all protocols.
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = var.instance_tags
}

# EC2 Instance Resource

resource "aws_instance" "FoodApp" {
  ami                         = var.ami_id
  instance_type               = var.instance_type[1]
  vpc_security_group_ids      = [aws_security_group.foodapp_sg.id] #Attach the Security Group we just created to this EC2 instance.
  associate_public_ip_address = true

  tags = var.instance_tags
}
