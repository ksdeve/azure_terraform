locals {
  workspace = terraform.workspace

  vm_size = terraform.workspace == "prod" ? "Standard_D4_v3" : terraform.workspace == "dev" ? "Standard_D2_v3" : var.size_vm

  vnet_address_space = terraform.workspace == "prod" ? ["10.0.0.0/16"] : terraform.workspace == "dev" ? ["10.1.0.0/16"] : var.vnet_address_space

  subnet_address_prefix = terraform.workspace == "prod" ? ["10.0.1.0/24"] : terraform.workspace == "dev" ? ["10.1.1.0/24"] : var.subnet_address_prefix

  name_suffix = terraform.workspace == "prod" ? "prod" : terraform.workspace == "dev" ? "dev" : terraform.workspace

  vm_name = "${var.tags.project}-${local.name_suffix}"

  tags = merge(var.tags, {
    env  = terraform.workspace
    name = local.vm_name
  })
}
