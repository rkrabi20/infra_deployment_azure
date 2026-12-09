environment_rg = {
  "rg1" = {
    rg_name     = "gudu_rg"
    rg_location = "Central India"
  }
}
environment_nsg = {
  "nsg1" = {
    nsg_name = "gudu_nsg"
    location = "Central India"
    rg_name  = "gudu_rg"
    tag = {
      creator = "gudu"
      date    = "02-12-2026"
    }
    s_rule = {
      "rule1" = {
        name                       = "AllowSSH"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
}
environment_vnet = {
  "vnet1" = {
    vnet_name     = "gudu_vnet"
    vnet_location = "Central India"
    rg_name       = "gudu_rg"
    address_space = ["10.0.0.0/16"]
  }
}
environment_subnet = {
  "subnet1" = {
    subnet_name      = "gudu_subnet"
    rg_name          = "gudu_rg"
    vnet_name        = "gudu_vnet"
    address_prefixes = ["10.0.1.0/24"]
  }
}
environment_pip = {
  "pip1" = {
    pip_name          = "gudu_pip"
    rg_name           = "gudu_rg"
    pip_location      = "Central India"
    allocation_method = "Static"
    tag = {
      creator = "gudu"
      date    = "02-12-2026"
    }
  }
}
environment_nic = {
  "nic1" = {
    nic_name     = "gudu_nic"
    nic_location = "Central India"
    rg_name      = "gudu_rg"
    subnet_name  = "gudu_subnet"
    vnet_name    = "gudu_vnet"
    pip_name     = "gudu_pip"
    ip_config = {
      "ip1" = {
        ip_config_name                = "gudu_ipconfig"
        private_ip_address_allocation = "Dynamic"
      }
    }
    nsg_name = "gudu_nsg"
  }
}
environment_vm = {
  "myvm1" = {
    vm_name              = "gudu-vm"
    vm_location          = "Central India"
    rg_name              = "gudu_rg"
    vm_size              = "Standard_D2s_v5"
    admin_username       = "rkrabi20"
    admin_password       = "Gudu@12345"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-jammy"
    sku                  = "22_04-lts"
    version              = "latest"
    nic_name             = "gudu_nic"
  }
}

