variable "name_prefix" {
  description = "Prefix used to derive resource names when explicit names are not provided."
  type        = string
}

variable "location" {
  description = "Azure region where networking resources will be created."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group that will contain the networking resources."
  type        = string
}

variable "vnet_name" {
  description = "Optional explicit virtual network name."
  type        = string
  default     = null
}

variable "aks_subnet_name" {
  description = "Optional explicit AKS subnet name."
  type        = string
  default     = null
}

variable "nsg_name" {
  description = "Optional explicit network security group name."
  type        = string
  default     = null
}

variable "address_space" {
  description = "Address space for the virtual network."
  type        = list(string)
}

variable "aks_subnet_address_prefixes" {
  description = "Address prefixes for the AKS subnet."
  type        = list(string)
}
