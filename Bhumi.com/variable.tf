variable "location" {
  type = string
}

variable "environment" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "resource_group" {
  type = object({
    name = string
  })
}

variable "network" {
  type = object({
    vnet_name        = string
    subnet_name      = string
    address_space    = list(string)
    subnet_prefixes  = list(string)
    nsg_name         = string
    enable_public_ip = bool
  })
}

variable "storage" {
  type = object({
    account_name   = string
    container_name = string
    account_tier   = optional(string, "Standard")
    replication    = optional(string, "LRS")
  })
}

variable "key_vault" {
  type = object({
    name = string
    sku  = string
  })
}

variable "vm_image" {
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
}

variable "virtual_machines" {
  type = map(object({
    name                   = string
    size                   = string
    admin_username         = string
    admin_password         = string
    public_ip_name         = string
    network_interface_name = string

    os_disk = object({
      type = string
      size = number
    })
  }))
}