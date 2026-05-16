locals {
  vnet_name       = coalesce(var.vnet_name, "vnet-${var.name_prefix}")
  aks_subnet_name = coalesce(var.aks_subnet_name, "snet-${var.name_prefix}-aks")
  nsg_name        = coalesce(var.nsg_name, "nsg-${var.name_prefix}-aks")
}
