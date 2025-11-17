variable "global_tags" {
  description = "Global tags to apply to all resources"
  default     = {}
}

variable "suffix_name" {
  description = "Suffix name to differentiate resources"
}

variable "location" {
  description = "The Azure location where resources will be deployed"
}

variable "resource_group_name" {
  description = "The name of the resource group where the network will be deployed"
}

variable "resource_group_id" {
  description = "The ID of the resource group where the virtual machine will be deployed"
}

variable "size" {
  description = "The size of the virtual machine"
}

variable "admin_username" {
  description = "The admin username for the virtual machine"
  default     = "azureuser"
}

variable "network_interface_ids" {
  description = "List of network interface IDs to associate with the virtual machine"
  type        = list(string)
}

variable "custom_data" {
  description = "Custom data to configure the virtual machine on launch"
}
