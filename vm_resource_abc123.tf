# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - this would depend on your cloud provider
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Define variables
variable "instance_type" {
  description = "The type of instance to provision"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "The AMI ID to use for the instance"
  type        = string
  default     = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI
}

# Virtual Machine resource (AWS EC2 Instance example)
resource "aws_instance" "vm" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "terraform-vm"
  }

  # Optional: Add key pair for SSH access
  # key_name = "your-key-pair"

  # Optional: Add security group
  # vpc_security_group_ids = [aws_security_group.vm_sg.id]
}

# Optional: Security group for the VM
resource "aws_security_group" "vm_sg" {
  name        = "terraform-vm-sg"
  description = "Security group for Terraform VM"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}