# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - this would need to be configured based on your cloud provider
    # For example, AWS, Azure, GCP, etc.
  }
}

# Example virtual machine resource (using AWS as an example)
resource "aws_instance" "example_vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }
}

# Output the public IP of the instance
output "instance_public_ip" {
  value = aws_instance.example_vm.public_ip
}