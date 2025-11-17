output "vm_computer_name" {
  value = azurerm_linux_virtual_machine.vm.computer_name
}

output "vm_id" {
  value = azurerm_linux_virtual_machine.vm.id
}

output "vm_name" {
  value = azurerm_linux_virtual_machine.vm.name
}

output "vm_virtual_machine_id" {
  value = azurerm_linux_virtual_machine.vm.virtual_machine_id
}

output "vm_public_ip_address" {
  value = azurerm_linux_virtual_machine.vm.public_ip_address
}

output "ssh_private_key_pem" {
  value     = tls_private_key.this.private_key_pem
  sensitive = true
}

output "ssh_public_key_pem" {
  value = tls_private_key.this.public_key_pem
}

output "ssh_public_key_openssh" {
  value = tls_private_key.this.public_key_openssh
}

output "ssh_private_key_openssh" {
  value     = tls_private_key.this.private_key_openssh
  sensitive = true
}

output "local_pem_file" {
  value       = local_file.this.filename
  description = "Path to the PEM file containing the private key."
}
