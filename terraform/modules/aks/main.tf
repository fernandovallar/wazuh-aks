resource "azurerm_kubernetes_cluster" "wazuh_aks" {
  name                = local.cluster_name
  location            = var.location
  resource_group_name = var.resource_group_name
  node_resource_group = var.node_resource_group_name
  dns_prefix          = var.dns_prefix
  kubernetes_version  = var.kubernetes_version

  default_node_pool {
    name            = var.system_node_pool_name
    node_count      = var.system_node_count
    vm_size         = var.system_node_vm_size
    vnet_subnet_id  = var.aks_subnet_id
    os_disk_size_gb = 64
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin = "azure"
    service_cidr   = var.service_cidr
    dns_service_ip = var.dns_service_ip
  }
}

resource "azurerm_kubernetes_cluster_node_pool" "indexer" {
  name                  = "indexer"
  kubernetes_cluster_id = azurerm_kubernetes_cluster.wazuh_aks.id
  mode                  = "User"
  node_count            = var.indexer_node_count
  vm_size               = var.indexer_node_vm_size
  vnet_subnet_id        = var.aks_subnet_id

  node_labels = {
    workload = "wazuh-indexer"
  }
}

resource "azurerm_kubernetes_cluster_node_pool" "wazuh" {
  name                  = "wazuh"
  kubernetes_cluster_id = azurerm_kubernetes_cluster.wazuh_aks.id
  mode                  = "User"
  node_count            = var.wazuh_node_count
  vm_size               = var.wazuh_node_vm_size
  vnet_subnet_id        = var.aks_subnet_id

  node_labels = {
    workload = "wazuh"
  }
}
