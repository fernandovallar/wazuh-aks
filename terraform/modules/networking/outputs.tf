output "vnet_id" {
  description = "Virtual network resource ID."
  value       = azurerm_virtual_network.wazuh_aks_vnet.id
}

output "vnet_name" {
  description = "Virtual network name."
  value       = azurerm_virtual_network.wazuh_aks_vnet.name
}

output "aks_subnet_id" {
  description = "AKS subnet resource ID."
  value       = azurerm_subnet.wazuh_aks_subnet.id
}

output "aks_subnet_name" {
  description = "AKS subnet name."
  value       = azurerm_subnet.wazuh_aks_subnet.name
}

output "nsg_id" {
  description = "Network security group resource ID."
  value       = azurerm_network_security_group.wazuh_aks_nsg.id
}

output "nsg_name" {
  description = "Network security group name."
  value       = azurerm_network_security_group.wazuh_aks_nsg.name
}
