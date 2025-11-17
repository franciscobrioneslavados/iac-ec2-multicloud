
variable "project_name" {
  description = "Nombre del proyecto para tagging"
  type        = string
}

variable "environment" {
  description = "aws environment"
  type        = string
  default     = "development"
}

variable "managed_by" {
  description = "value for the ManagedBy tag"
  type        = string
  default     = "Terraform"
}

variable "owner_name" {
  description = "value for the Owner tag"
  type        = string
}

variable "aws_region" {
  default = "us-east-1"
}

variable "aws_vpc_id" {
  description = "VPC existing in AWS"
}

variable "aws_cidr_block" {
  description = "CIDR block for AWS VPC"
}

variable "aws_public_subnet_ids" {
  description = "List of public subnet IDs for resource deployment"
}

variable "aws_private_subnet_ids" {
  description = "List of private subnet IDs for resource deployment"
}

variable "aws_instance_type" {
  default = "t2.micro"
}

variable "ssh_allowed_cidr" {
  description = "List of CIDR blocks allowed to SSH into instances"
}

variable "azure_location" {
  default = "eastus"
}
