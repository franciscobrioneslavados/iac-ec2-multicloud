resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

locals {
  custom_name = "${var.global_tags["Environment"]}-${var.global_tags["ProjectName"]}-${random_string.suffix.result}"
  suffix_name = var.suffix_name != null ? var.suffix_name : random_string.suffix.result
}

resource "tls_private_key" "this" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_file" "this" {
  content              = tls_private_key.this.private_key_pem
  filename             = "${path.root}/azure-${local.custom_name}.pem"
  file_permission      = "0400"
  directory_permission = "0700"
}

resource "azurerm_linux_virtual_machine" "vm" {
  name                  = "vm-${local.custom_name}-${local.suffix_name}"
  resource_group_name   = var.resource_group_name
  location              = var.location
  size                  = var.size           # "Standard_B1s" o "Standard_DS1_v2" # cual es gratis ? r: https://azure.microsoft.com/en-us/pricing/details/virtual-machines/linux/ 
  admin_username        = var.admin_username # "azureuser"
  computer_name         = "vm-${local.custom_name}-${local.suffix_name}"
  network_interface_ids = var.network_interface_ids # [azurerm_network_interface.nic.id]
  admin_ssh_key {
    username   = var.admin_username
    public_key = tls_private_key.this.public_key_openssh
  }
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy" # "UbuntuServer" or "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  custom_data = var.custom_data

  tags = merge(var.global_tags, {
    Name = "vm-${local.custom_name}-${local.suffix_name}"
  })
}
