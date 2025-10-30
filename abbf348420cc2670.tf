# Terraform configuration for a virtual machine
terraform {
  required_providers {
    # Example provider - this would depend on your cloud provider
    # For example, AWS, Azure, Google Cloud, etc.
  }
}

# Example virtual machine resource (using null_resource as a placeholder)
# In a real scenario, this would be something like aws_instance, azurerm_virtual_machine, etc.
resource "null_resource" "virtual_machine" {
  # This is a placeholder - actual VM configuration would go here
  # depending on your cloud provider
  triggers = {
    always_run = "${timestamp()}"
  }
  
  provisioner "local-exec" {
    command = "echo 'Virtual machine configuration created'"
  }
}

# Output the resource ID
output "vm_id" {
  value = null_resource.virtual_machine.id
  description = "The ID of the virtual machine"
}