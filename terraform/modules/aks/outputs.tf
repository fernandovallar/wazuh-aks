output "cluster_id" {
  description = "AKS cluster resource ID."
  value       = azurerm_kubernetes_cluster.wazuh_aks.id
}

output "cluster_name" {
  description = "AKS cluster name."
  value       = azurerm_kubernetes_cluster.wazuh_aks.name
}

output "resource_group_name" {
  description = "AKS cluster resource group name."
  value       = azurerm_kubernetes_cluster.wazuh_aks.resource_group_name
}
