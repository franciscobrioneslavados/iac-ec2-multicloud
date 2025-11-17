variable "global_tags" {
  description = "Global tags to apply to all resources"
  default     = {}
}

variable "ami_id" {
  description = "The AMI ID to use for the EC2 instance"
}

variable "aws_subnet_id" {
  description = "The subnet ID where the EC2 instance will be deployed"
}

variable "security_group_ids" {
  description = "List of security group IDs to associate with the EC2 instance"
}

variable "instance_type" {
  description = "The type of instance to deploy"
}

variable "user_data_script" {
  description = "User data script to configure the instance on launch"
}
