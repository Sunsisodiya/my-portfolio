resource "azurerm_resource_group" "rg" {
  name     = var.resource_group.name
  location = var.location
  tags     = var.tags
}
