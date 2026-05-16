# Terraform

This folder creates the Azure side of the study environment.

## What It Creates

```text
azurerm_resource_group

modules/networking
  azurerm_virtual_network
  azurerm_subnet
  azurerm_network_security_group
  azurerm_subnet_network_security_group_association

modules/aks
  azurerm_kubernetes_cluster
  azurerm_kubernetes_cluster_node_pool.indexer
  azurerm_kubernetes_cluster_node_pool.wazuh
```

## Module Responsibilities

`modules/networking` creates a simple standalone network:

```text
VNet
AKS subnet
NSG attached to the subnet
```

`modules/aks` creates:

```text
AKS cluster
required default/system node pool
user node pool for Wazuh indexer
user node pool for Wazuh manager/dashboard
```

The root module composes both modules. The networking module outputs the AKS subnet ID, and the AKS module consumes it:

```hcl
aks_subnet_id = module.networking.aks_subnet_id
```

## Naming

`project_name` controls the base name.

`environment` is optional. If it is an empty string, no environment suffix is appended.

Current study values:

```hcl
project_name = "wazuh-aks"
environment  = ""
```

This produces:

```text
rg-wazuh-aks
rg-wazuh-aks-nodes
aks-wazuh-aks
vnet-wazuh-aks
snet-wazuh-aks-aks
nsg-wazuh-aks-aks
```

If `environment = "prod"`, resource groups become:

```text
rg-wazuh-aks-prod
rg-wazuh-aks-nodes-prod
```

## Deploy

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

Connect to AKS:

```bash
az aks get-credentials \
  --resource-group rg-wazuh-aks \
  --name aks-wazuh-aks \
  --overwrite-existing
```

## Destroy

```bash
terraform destroy
```

## Missing For Production

This is the hardening backlog before treating the cluster as production:

- plug into an existing hub-spoke network instead of creating a standalone VNet
- private AKS API server or restricted authorized IP ranges
- controlled outbound egress through Azure Firewall or NAT Gateway
- no broad public LoadBalancer exposure for dashboard/indexer/API
- Application Gateway WAF or another controlled ingress layer
- Azure Key Vault for Wazuh passwords, TLS material, and integration secrets
- Secrets Store CSI Driver or External Secrets
- cert-manager or a formal certificate lifecycle process
- Log Analytics / Azure Monitor or central observability integration
- NetworkPolicies
- PodDisruptionBudgets
- zone-aware node pools
- autoscaling policy
- explicit OS disk sizing for user node pools
- production VM sizes for indexer and manager workloads
- Wazuh indexer snapshot/backup/restore strategy
- tested upgrade and rollback process
- remote Terraform backend and state locking
- CI checks for `terraform fmt`, `terraform validate`, and plan review

Key Vault is especially important later because the current study chart still keeps placeholder secrets in Helm values.
