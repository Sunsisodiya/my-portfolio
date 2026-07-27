resource "azurerm_public_ip" "vm_pip" {
  for_each = var.network.enable_public_ip ? var.virtual_machines : {}

  name                = each.value.public_ip_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags

  depends_on = [
    azurerm_resource_group.rg,
  ]
}

resource "azurerm_network_interface" "vm_nic" {
  for_each = var.virtual_machines

  name                = each.value.network_interface_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.network.enable_public_ip ? azurerm_public_ip.vm_pip[each.key].id : null
  }

  depends_on = [
    azurerm_resource_group.rg,
    azurerm_subnet.subnet,
    azurerm_public_ip.vm_pip,
  ]
}

resource "azurerm_linux_virtual_machine" "vm" {
  for_each = var.virtual_machines

  name                            = each.value.name
  resource_group_name             = azurerm_resource_group.rg.name
  location                        = azurerm_resource_group.rg.location
  size                            = each.value.size
  admin_username                  = each.value.admin_username
  admin_password                  = each.value.admin_password
  disable_password_authentication = false
  network_interface_ids = [
    azurerm_network_interface.vm_nic[each.key].id,
  ]

  depends_on = [
    azurerm_network_interface.vm_nic,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = each.value.os_disk.type
    disk_size_gb         = each.value.os_disk.size
  }

  source_image_reference {
    publisher = var.vm_image.publisher
    offer     = var.vm_image.offer
    sku       = var.vm_image.sku
    version   = var.vm_image.version
  }

  tags = var.tags
}