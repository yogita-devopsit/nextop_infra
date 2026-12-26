module "rgs" {
  source = "../../child_module/resource_group"
  rgs    = var.rgs

}
module "vnets" {
  source     = "../../child_module/virtual_network"
  vnets      = var.vnets
  depends_on = [module.rgs]
}

module "subnets" {
  source     = "../../child_module/subnet"
  subnets    = var.subnets
  depends_on = [module.vnets]
}

module "pips" {
  source     = "../../child_module/public_ip"
  pips       = var.pips
  depends_on = [module.rgs, module.subnets]
}

#  module "azurerm_nic" {
#   source = "../../child_module/virtual_machine"
#   vms = var.vms
#   nics = var.nics
#   depends_on = [module.azurerm_subnet, module.azurerm_public_ip]
# }

module "nsgs" {
  source     = "../../child_module/nsg"
  nsgs       = var.nsgs
  depends_on = [module.subnets]
}

module "vms" {
  source     = "../../child_module/virtual_machine"
  vms        = var.vms
  nics       = var.nics
  depends_on = [module.subnets, module.pips, module.nsgs]

}
