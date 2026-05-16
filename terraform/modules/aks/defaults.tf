locals {
  cluster_name = coalesce(var.cluster_name, "aks-${var.name_prefix}")
}
