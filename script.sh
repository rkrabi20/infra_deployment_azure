mkdir environment child
cd environment
touch main.tf provider.tf variable.tf terraform.tfvars
cd ..
cd child
mkdir 1_rg 2_nsg 3_vnet 4_subnet 5_pip 6_nic 7_vm
cd 1_rg
touch rg.tf rg_var.tf
cd ..
cd 2_nsg
touch nsg.tf nsg_var.tf
cd ..
cd 3_vnet
touch vnet.tf vnet_var.tf
cd ..
cd 4_subnet
touch subnet.tf subnet_var.tf
cd ..
cd 5_pip
touch pip.tf pip_var.tf
cd ..
cd 6_nic
touch nic.tf nic_var.tf
cd ..
cd 7_vm
touch vm.tf vm_var.tf
cd ..
