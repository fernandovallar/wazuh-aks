resource "azurerm_resource_group" "this" {
  name     = local.resource_group_name
  location = var.location
}

module "networking" {
  source = "./modules/networking"

  name_prefix                 = local.name_prefix
  location                    = azurerm_resource_group.this.location
  resource_group_name         = azurerm_resource_group.this.name
  address_space               = var.vnet_address_space
  aks_subnet_address_prefixes = var.aks_subnet_address_prefixes
}

module "aks" {
  source = "./modules/aks"

  name_prefix              = local.name_prefix
  location                 = azurerm_resource_group.this.location
  resource_group_name      = azurerm_resource_group.this.name
  node_resource_group_name = local.node_resource_group_name
  dns_prefix               = var.aks_dns_prefix
  kubernetes_version       = var.kubernetes_version
  aks_subnet_id            = module.networking.aks_subnet_id
  service_cidr             = var.aks_service_cidr
  dns_service_ip           = var.aks_dns_service_ip
  system_node_pool_name    = var.system_node_pool_name
  system_node_count        = var.system_node_count
  system_node_vm_size      = var.system_node_vm_size
  indexer_node_count       = var.indexer_node_count
  indexer_node_vm_size     = var.indexer_node_vm_size
  wazuh_node_count         = var.wazuh_node_count
  wazuh_node_vm_size       = var.wazuh_node_vm_size
}
