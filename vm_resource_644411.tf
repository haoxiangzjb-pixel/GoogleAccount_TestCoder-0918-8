# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - in real usage, you would specify your cloud provider
    # such as aws, azure, google, etc.
  }
}

# Example virtual machine resource (using null_resource as a placeholder)
# In a real scenario, you would use provider-specific resources like:
# - aws_instance for AWS
# - azurerm_virtual_machine for Azure
# - google_compute_instance for GCP

resource "null_resource" "virtual_machine" {
  # This is a placeholder - actual VM configuration would depend on your provider
  triggers = {
    name = "example-vm"
  }
  
  provisioner "local-exec" {
    command = "echo 'Provisioning virtual machine...'"
  }
}

# Output the VM details
output "vm_name" {
  value = null_resource.virtual_machine.triggers.name
  description = "Name of the virtual machine"
}