variable "child_nsg" {
  type = map(object({
    nsg_name = string
    location = string
    rg_name  = string
    tag      = map(string)
    s_rule = map(object({
        name                       = string
        priority                   = number
        direction                  = string
        access                     = string
        protocol                   = string
        source_port_range          = string
        destination_port_range     = string
        source_address_prefix      = string
        destination_address_prefix = string
      }))
    
  }))
}
