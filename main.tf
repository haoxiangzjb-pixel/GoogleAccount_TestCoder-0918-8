terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

# Generate a random ID for the filename
resource "random_id" "filename" {
  byte_length = 8
}

# Simulate a resource with a public IP (using random string to simulate)
resource "random_string" "public_ip" {
  length  = 15
  special = false
  upper   = false
}

# Define output for the public IP
output "public_ip_address" {
  value = random_string.public_ip.result
}

# Local provisioner to save the public IP to a file with random name
resource "null_resource" "save_ip" {
  triggers = {
    public_ip = random_string.public_ip.result
    filename  = random_id.filename.hex
  }

  provisioner "local-exec" {
    command = "echo '${random_string.public_ip.result}' > 'public_ip_${random_id.filename.hex}.txt'"
  }
}