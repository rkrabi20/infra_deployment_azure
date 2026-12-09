environment_rg = {
  "rg1" = {
    rg_name     = "project1_rg"
    rg_location = "Central India"
  }
}
environment_nsg = {
  "nsg1" = {
    nsg_name = "my_nsg"
    location = "Central India"
    rg_name  = "project1_rg"
    tag = {
      creator = "Rabi Khuntia"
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
    vnet_name     = "my_vnet"
    vnet_location = "Central India"
    rg_name       = "project1_rg"
    address_space = ["10.0.0.0/16"]
  }
}
environment_subnet = {
  "subnet1" = {
    subnet_name      = "my_subnet"
    rg_name          = "project1_rg"
    vnet_name        = "my_vnet"
    address_prefixes = ["10.0.1.0/24"]
  }
}
environment_pip = {
  "pip1" = {
    pip_name          = "my_pip"
    rg_name           = "project1_rg"
    pip_location      = "Central India"
    allocation_method = "Static"
    tag = {
      creator = "Rabi Khuntia"
      date    = "02-12-2026"
    }
  }
}
environment_nic = {
  "nic1" = {
    nic_name     = "my_nic"
    nic_location = "Central India"
    rg_name      = "project1_rg"
    subnet_name  = "my_subnet"
    vnet_name    = "my_vnet"
    pip_name     = "my_pip"
    ip_config = {
      "ip1" = {
        ip_config_name                = "my_ipconfig"
        private_ip_address_allocation = "Dynamic"
      }
    }
    nsg_name = "my_nsg"
  }
}
environment_vm = {
  "myvm1" = {
    vm_name              = "my-vm"
    vm_location          = "Central India"
    rg_name              = "project1_rg"
    vm_size              = "Standard_D2s_v5"
    admin_username       = "rkrabi20"
    admin_password       = "Gudu@12345"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-jammy"
    sku                  = "22_04-lts"
    version              = "latest"
    nic_name             = "my_nic"
  }
}

