resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

locals {
  custom_name = "${var.global_tags["Environment"]}-${var.global_tags["ProjectName"]}-${random_string.suffix.result}"
  suffix_name = var.suffix_name != null ? var.suffix_name : random_string.suffix.result
}

resource "azurerm_virtual_network" "this" {
  name                = "vnet-${local.custom_name}"
  address_space       = ["10.10.0.0/22"] #/24 = 256 /20 = 4096 /22 = 1024 /23 = 512
  location            = var.location
  resource_group_name = var.resource_group_name

  tags = merge(var.global_tags, {
    Name = "vnet-${local.custom_name}"
  })
}

resource "azurerm_subnet" "this" {
  name                 = "subnet-${local.custom_name}"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = ["10.10.1.0/24"]
  # Calcular la cantidad de IPs necesarias para los recursos a desplegar si la vm es /22 entonces la subnet debe ser /23 o mayor
  # vm_networ = /22 = 1024 IPs
  # subnet_1 = /24 = 256 IPs
  # subnet_2 = /24 = 256 IPs
  # subnet_3 = /24 = 256 IPs
  # subnet_4 = /24 = 256 IPs
  # total = 1024 IPs
}

resource "azurerm_public_ip" "this" {
  name                = "public-ip-${local.custom_name}-${local.suffix_name}"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags = merge(var.global_tags, {
    Name = "pubic-ip-${local.custom_name}-${local.suffix_name}"
  })
}

resource "azurerm_network_security_group" "this" {
  name                = "sg-${local.custom_name}-${local.suffix_name}"
  location            = var.location
  resource_group_name = var.resource_group_name

  # SSH
  dynamic "security_rule" {
    for_each = var.ssh_allowed_cidr
    content {
      name                       = "SSH-${replace(security_rule.value, "/", "-")}"
      priority                   = 3000 + index(var.ssh_allowed_cidr, security_rule.value)
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "22"
      source_address_prefix      = security_rule.value
      destination_address_prefix = "*"
    }
  }

  // HTTP
  security_rule {
    name                       = "HTTP"
    priority                   = 1002
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  # HTTPS
  security_rule {
    name                       = "HTTPS"
    priority                   = 2002
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = merge(var.global_tags, {
    Name = "sg-${local.custom_name}-${local.suffix_name}"
  })
}

resource "azurerm_network_interface" "this" {
  name                = "nic-${local.custom_name}-${local.suffix_name}"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "ipconfig"
    subnet_id                     = azurerm_subnet.this.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.this.id
  }

  tags = merge(var.global_tags, {
    Name = "nic-${local.custom_name}-${local.suffix_name}"
  })
}

resource "azurerm_network_interface_security_group_association" "this" {
  network_interface_id      = azurerm_network_interface.this.id
  network_security_group_id = azurerm_network_security_group.this.id
}
