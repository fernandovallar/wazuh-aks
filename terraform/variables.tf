variable "project_name" {
  description = "Short project name used to build resource names."
  type        = string
}

variable "environment" {
  description = "Environment or workspace name used to build resource names."
  type        = string
}

variable "location" {
  description = "Azure region where networking resources will be created."
  type        = string
}

variable "vnet_address_space" {
  description = "Address space for the standalone AKS virtual network."
  type        = list(string)
}

variable "aks_subnet_address_prefixes" {
  description = "Address prefixes for the AKS subnet."
  type        = list(string)
}

variable "aks_service_cidr" {
  description = "Kubernetes service CIDR. Must not overlap with VNet or subnet ranges."
  type        = string
}

variable "aks_dns_service_ip" {
  description = "Kubernetes DNS service IP. Must be inside aks_service_cidr."
  type        = string
}

variable "aks_dns_prefix" {
  description = "DNS prefix used by the managed AKS cluster."
  type        = string
}

variable "kubernetes_version" {
  description = "AKS Kubernetes version. Use null to let Azure choose the default version."
  type        = string
  nullable    = true
}

variable "system_node_pool_name" {
  description = "Name for the required AKS default/system node pool."
  type        = string
}

variable "system_node_count" {
  description = "Node count for the required AKS default/system node pool."
  type        = number
}

variable "system_node_vm_size" {
  description = "VM size for the required AKS default/system node pool."
  type        = string
}

variable "indexer_node_count" {
  description = "Node count for the Wazuh indexer user node pool."
  type        = number
}

variable "indexer_node_vm_size" {
  description = "VM size for the Wazuh indexer user node pool."
  type        = string
}

variable "wazuh_node_count" {
  description = "Node count for the Wazuh manager, worker, and dashboard user node pool."
  type        = number
}

variable "wazuh_node_vm_size" {
  description = "VM size for the Wazuh manager, worker, and dashboard user node pool."
  type        = string
}
