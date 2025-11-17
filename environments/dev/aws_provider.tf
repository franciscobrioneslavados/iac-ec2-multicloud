provider "aws" {
  region  = "us-east-1"
  profile = "personal"
  default_tags {
    tags = {
      "Environment" = var.environment
      "ManagedBy"   = var.managed_by
      "OwnerName"   = var.owner_name
      "ProjectName" = var.project_name
    }
  }
}

terraform {
  backend "s3" {
    bucket = "s3-613608381466-terraform-state"
    key    = "iac-ec2-multicloud.tfstate"
    region = "us-east-1"
    # dynamodb_table = "terraform-locks"
    encrypt = false
    # use_lockfile = true # Native s3 locking
  }
}
