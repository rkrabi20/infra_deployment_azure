resource "azurerm_public_ip" "pip" {
    for_each = var.child_pip
  name                = each.value.pip_name
  resource_group_name = each.value.rg_name
  location            = each.value.pip_location
  allocation_method   = each.value.allocation_method
  tags = each.value.tag
}

output "public_ips" {
  description = "Public IPs exposed from the pip module"
  value       = { for pip in azurerm_public_ip.pip : pip.name => pip.ip_address }
}
