location    = "East US"
environment = "dev"

tags = {
  project     = "bhumi"
  environment = "dev"
}

resource_group = {
  name = "bhumi-dev-rg"
}

network = {
  vnet_name        = "bhumi-dev-vnet"
  subnet_name      = "bhumi-dev-subnet"
  address_space    = ["10.0.0.0/16"]
  subnet_prefixes  = ["10.0.1.0/24"]
  nsg_name         = "bhumi-dev-nsg"
  enable_public_ip = true
}

storage = {
  account_name   = "bhumidevsassssss"
  container_name = "vhds"
}

key_vault = {
  name = "bhumi-dev-kv"
  sku  = "standard"
}

vm_image = {
  publisher = "Canonical"
  offer     = "0001-com-ubuntu-server-jammy"
  sku        = "22_04-lts"
  version    = "latest"
}

virtual_machines = {

  vm01 = {
    name                   = "bhumi-dev-vm01"
    size                   = "Standard_D2als_v7"
    admin_username         = "adminuser"
    admin_password         = "sunadmin@123"
    public_ip_name         = "bhumi-dev-vm01-pip"
    network_interface_name = "bhumi-dev-vm01-nic"

    os_disk = {
      type = "Standard_LRS"
      size = 30
    }
  }

  vm02 = {
    name                   = "bhumi-dev-vm02"
    size                   = "Standard_D2als_v7"
    admin_username         = "adminuser"
    admin_password         = "sunadmin@1234"
    public_ip_name         = "bhumi-dev-vm02-pip"
    network_interface_name = "bhumi-dev-vm02-nic"

    os_disk = {
      type = "Standard_LRS"
      size = 30
    }
  }

}