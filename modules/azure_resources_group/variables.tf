variable "location" {
  description = "The Azure location where resources will be deployed"
}

variable "suffix_name" {
  description = "Suffix name to differentiate resources"
}

variable "global_tags" {
  description = "Global tags to apply to all resources"
  default     = {}
}