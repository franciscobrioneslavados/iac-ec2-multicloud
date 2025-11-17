resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

locals {
  custom_name = "${var.global_tags["Environment"]}-${var.global_tags["ProjectName"]}-${random_string.suffix.result}"
  suffix_name = var.suffix_name != null ? var.suffix_name : random_string.suffix.result

}

resource "azurerm_resource_group" "this" {
  name     = "rg-${local.custom_name}-${local.suffix_name}"
  location = var.location

  tags = merge(var.global_tags, {
    Name = "rg-${local.custom_name}-${local.suffix_name}"
  })
}
