resource "azurerm_storage_account" "storage" {
  name                            = var.storage.account_name
  resource_group_name             = azurerm_resource_group.rg.name
  location                        = azurerm_resource_group.rg.location
  account_tier                    = var.storage.account_tier
  account_replication_type        = var.storage.replication
  allow_nested_items_to_be_public = false
  tags                            = var.tags
}

resource "azurerm_storage_container" "vhds" {
  depends_on            = [azurerm_storage_account.storage]
  name                  = var.storage.container_name
  storage_account_name  = azurerm_storage_account.storage.name
  container_access_type = "private"
}
