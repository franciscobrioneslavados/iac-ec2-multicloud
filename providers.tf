terraform {
  required_version = ">= 0.13"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6" #6.21.0
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4" #4.53.0
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3" #3.7.2
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3" #3.2.4
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4" #4.1.0
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2" #2.5.3
    }
    cloudinit = {
      source  = "hashicorp/cloudinit"
      version = "~> 2" #2.3.7   
    }
  }
}
