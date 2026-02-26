module "network" {
  source                = "./modules/network"
  rg_name               = "rg-${local.name_suffix}"
  location              = var.location
  vnet_name             = "vnet-${local.name_suffix}"
  vnet_address_space    = local.vnet_address_space
  subnet_name           = "snet-${local.name_suffix}"
  subnet_address_prefix = local.subnet_address_prefix
  vm_name               = local.vm_name
  tags                  = local.tags
}

module "compute" {
  source         = "./modules/compute"
  vm_name        = local.vm_name
  rg_name        = module.network.rg_name
  location       = var.location
  vm_size        = local.vm_size
  admin_username = var.admin_username
  nic_id         = module.network.nic_id
  ssh_public_key = var.ssh_key
  tags           = local.tags
  disk_type      = var.disk_type
}