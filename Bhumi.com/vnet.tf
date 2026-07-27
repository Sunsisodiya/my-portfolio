resource "azurerm_virtual_network" "vnet" {
  name                = var.network.vnet_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space       = var.network.address_space
  tags                = var.tags

  depends_on = [
    azurerm_resource_group.rg,
  ]
}
