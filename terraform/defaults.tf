locals {
  name_prefix        = lower(var.project_name)
  environment_suffix = trimspace(var.environment) == "" ? "" : "-${lower(trimspace(var.environment))}"

  resource_group_name      = "rg-${local.name_prefix}${local.environment_suffix}"
  node_resource_group_name = "rg-${local.name_prefix}-nodes${local.environment_suffix}"
}
