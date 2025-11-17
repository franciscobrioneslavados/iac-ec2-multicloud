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

variable "ssh_allowed_cidr" {
  description = "List of CIDR blocks allowed to access via SSH"
}