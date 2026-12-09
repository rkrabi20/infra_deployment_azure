variable "child_vm" {
  type = map(object({
    vm_name     = string
    vm_location = string
    rg_name     = string
    vm_size     = string
    admin_username = string
    admin_password = string
    caching = string
    storage_account_type = string
    publisher = string
    offer     = string
    sku       = string
    version   = string
    nic_name = string
  }))
}