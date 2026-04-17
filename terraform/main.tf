terraform {
  required_providers {
    one = {
      source  = "OpenNebula/one"
      version = "~> 0.3.1"
    }
  }
}

provider "one" {
  endpoint = "http://your-one-endpoint:2633"
  username = "your-username"
  password = "your-password"
}


resource "one_virtual_machine" "example" {
  name        = "oneai-vllm-vm"
  template_id = 1 # Replace with your desired template ID
  # Example NIC configuration
 # nic = [
   # {
    #  network_id = 1 # Replace with your network ID
   # }
  #]

  # Context variables - These need to be adjusted for automatic dependency installation and scripts
  context = {
    "SSH_PUBLIC_KEY" = "ssh-rsa AAAAB3NzaC... user@example.com"
    "INSTALL_VLLM"   = "true" # Placeholder - needs further script implementation
    "INSTALL_UNSLOTH" = "true"  # Placeholder - needs further script implementation
  }

}

output "vm_id" {
  value = one_virtual_machine.example.id
}

# Note: This is a basic example.  Adapt to your specific OpenNebula setup.