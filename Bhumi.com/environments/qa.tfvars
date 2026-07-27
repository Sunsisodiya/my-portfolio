location    = "Japan East"
environment = "qa"

tags = {
  project     = "bhumi"
  environment = "qa"
}

resource_group = {
  name = "bhumi-qa-rg"
}

network = {
  vnet_name        = "bhumi-qa-vnet"
  subnet_name      = "bhumi-qa-subnet"
  address_space    = ["10.2.0.0/16"]
  subnet_prefixes  = ["10.2.1.0/24"]
  nsg_name         = "bhumi-qa-nsg"
  enable_public_ip = true
}

storage = {
  account_name   = "bhumiqasassss"
  container_name = "vhds"
}

key_vault = {
  name = "bhumi-qa-kv"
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
    name                   = "bhumi-qa-vm01"
    size                   = "Standard_D2s_v3"
    admin_username         = "adminuser"
    admin_password         = "sunadmin@123"
    public_ip_name         = "bhumi-qa-vm01-pip"
    network_interface_name = "bhumi-qa-vm01-nic"

    os_disk = {
      type = "Standard_LRS"
      size = 30
    }
  }

  vm02 = {
    name                   = "bhumi-qa-vm02"
    size                   = "Standard_D2s_v3"
    admin_username         = "adminuser"
    admin_password         = "sunadmin@123"
    public_ip_name         = "bhumi-qa-vm02-pip"
    network_interface_name = "bhumi-qa-vm02-nic"

    os_disk = {
      type = "Standard_LRS"
      size = 30
    }
  }
}
