resource "azurerm_linux_virtual_machine" "myvm" {
    for_each = var.child_vm
  name                = each.value.vm_name
  resource_group_name = each.value.rg_name
  location            = each.value.vm_location
  size                = each.value.vm_size
  admin_username      = each.value.admin_username
  admin_password = each.value.admin_password
  disable_password_authentication = false
  network_interface_ids = [
    data.azurerm_network_interface.nic1[each.key].id,
    ]

  os_disk {
    caching              = each.value.caching
    storage_account_type = each.value.storage_account_type
  }

  source_image_reference {
    publisher = each.value.publisher
    offer     = each.value.offer
    sku       = each.value.sku
    version   = each.value.version
  }
}

data "azurerm_network_interface" "nic1" {
    for_each = var.child_vm
  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
}