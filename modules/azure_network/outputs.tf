output "azurerm_subnet_id" {
  description = "The ID of the subnet."
  value       = azurerm_subnet.this.id
}

output "subnet_name" {
  description = "The name of the subnet."
  value       = azurerm_subnet.this.name
}

output "subnet_vnet_name" {
  description = "The name of the virtual network the subnet is associated with."
  value       = azurerm_subnet.this.virtual_network_name
}

output "public_ip_address" {
  description = "The public IP address assigned."
  value       = azurerm_public_ip.this.ip_address
}

output "network_interface_id" {
  description = "The ID of the network interface."
  value       = azurerm_network_interface.this.id
}

output "ni_vm_id" {
  description = "The ID of the virtual machine associated with the network interface."
  value       = azurerm_network_interface.this.virtual_machine_id
}
