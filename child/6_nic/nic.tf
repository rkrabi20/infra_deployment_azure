resource "azurerm_network_interface" "nic" {
    for_each = var.child_nic
  name                = each.value.nic_name
  location            = each.value.nic_location
  resource_group_name = each.value.rg_name

  dynamic "ip_configuration" {
    for_each = each.value.ip_config
    content {
        name                          = ip_configuration.value.ip_config_name
    subnet_id                     = data.azurerm_subnet.subnet1[each.key].id
    public_ip_address_id          = data.azurerm_public_ip.pip1[each.key].id
    private_ip_address_allocation = ip_configuration.value.private_ip_address_allocation
    }
    
  }
}
resource "azurerm_network_interface_security_group_association" "nic1" {
  for_each = var.child_nic
  network_interface_id      = azurerm_network_interface.nic[each.key].id
  network_security_group_id = data.azurerm_network_security_group.nsg2[each.key].id
}
data "azurerm_public_ip" "pip1" {
    for_each = var.child_nic
  name                = each.value.pip_name
  resource_group_name = each.value.rg_name
}
data "azurerm_subnet" "subnet1" {
    for_each = var.child_nic
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}

data "azurerm_network_security_group" "nsg2" {
    for_each = var.child_nic
  name                = each.value.nsg_name
  resource_group_name = each.value.rg_name
}