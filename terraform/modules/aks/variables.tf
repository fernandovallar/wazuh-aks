variable "name_prefix" {
  description = "Prefix used to derive AKS resource names when explicit names are not provided."
  type        = string
}

variable "cluster_name" {
  description = "Optional explicit AKS cluster name."
  type        = string
  default     = null
}

variable "location" {
  description = "Azure region where the AKS cluster will be created."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name where the AKS cluster will be created."
  type        = string
}

variable "node_resource_group_name" {
  description = "Resource group name AKS will use for node and load balancer backing resources."
  type        = string
}

variable "dns_prefix" {
  description = "DNS prefix used by the managed AKS cluster."
  type        = string
}

variable "kubernetes_version" {
  description = "AKS Kubernetes version. Use null to let Azure choose the default version."
  type        = string
  nullable    = true
}

variable "aks_subnet_id" {
  description = "Subnet ID where AKS node pools will be attached."
  type        = string
}

variable "service_cidr" {
  description = "Kubernetes service CIDR. Must not overlap with VNet or subnet ranges."
  type        = string
}

variable "dns_service_ip" {
  description = "Kubernetes DNS service IP. Must be inside service_cidr."
  type        = string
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
