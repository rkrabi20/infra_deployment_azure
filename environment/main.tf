module "environment_rg" {
  source   = "../child/1_rg"
  child_rg = var.environment_rg
}
module "environment_nsg" {
  depends_on = [module.environment_rg]
  source     = "../child/2_nsg"
  child_nsg  = var.environment_nsg
}
module "environment_vnet" {
  depends_on = [module.environment_nsg]
  source     = "../child/3_vnet"
  child_vnet = var.environment_vnet
}
module "environment_subnet" {
  depends_on   = [module.environment_vnet]
  source       = "../child/4_subnet"
  child_subnet = var.environment_subnet
}
module "environment_pip" {
  depends_on = [module.environment_subnet]
  source     = "../child/5_pip"
  child_pip  = var.environment_pip
}
module "environment_nic" {
  depends_on = [module.environment_pip]
  source     = "../child/6_nic"
  child_nic  = var.environment_nic
}
module "environment_vm" {
  depends_on = [module.environment_nic]
  source     = "../child/7_vm"
  child_vm   = var.environment_vm
}
