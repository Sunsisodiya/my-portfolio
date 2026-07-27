location    = "central India"
environment = "prod"

tags = {
  project     = "bhumi"
  environment = "prod"
}

resource_group = {
  name = "bhumi-prod-rg"
}

network = {
  vnet_name        = "bhumi-prod-vnet"
  subnet_name      = "bhumi-prod-subnet"
  address_space    = ["10.1.0.0/16"]
  subnet_prefixes  = ["10.1.1.0/24"]
  nsg_name         = "bhumi-prod-nsg"
  enable_public_ip = true
}

storage = {
  account_name   = "bhumiprodsa123"
  container_name = "vhds"
}

key_vault = {
  name = "bhumi-prod-kv12"
  sku  = "standard"
}

vm_image = {
  publisher = "Canonical"
  offer     = "0001-com-ubuntu-server-jammy"
  sku       = "22_04-lts"
  version   = "latest"
}

virtual_machines = {
  vm01 = {
    name                   = "bhumi-prod-vm01"
    size                   = "Standard_D2s_v3"
    admin_username         = "adminuser"
    admin_password         = "sunadmin@123"
    public_ip_name         = "bhumi-prod-vm01-pip"
    network_interface_name = "bhumi-prod-vm01-nic"

    os_disk = {
      type = "Standard_LRS"
      size = 30
    }
  }

  vm02 = {
    name                   = "bhumi-prod-vm02"
    size                   = "Standard_D2s_v3"
    admin_username         = "adminuser"
    admin_password         = "sunadmin@123"
    public_ip_name         = "bhumi-prod-vm02-pip"
    network_interface_name = "bhumi-prod-vm02-nic"

    os_disk = {
      type = "Standard_LRS"
      size = 30
    }
  }
}
