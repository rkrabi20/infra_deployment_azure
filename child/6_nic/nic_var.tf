variable "child_nic" {
    type = map(object({
        nic_name          = string        
        nic_location      = string
        rg_name           = string
        subnet_name = string
        vnet_name = string
        pip_name = string
        ip_config = map(object({
            ip_config_name                 = string            
            private_ip_address_allocation  = string
        }))
       nsg_name = string
        
    }))
}