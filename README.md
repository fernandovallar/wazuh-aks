# Wazuh on AKS Study Repo

This repository is a study implementation for running Wazuh on Azure Kubernetes Service.

It has two main parts:

```text
terraform/
  Creates the Azure infrastructure:
  - resource group
  - standalone VNet and AKS subnet
  - subnet NSG
  - AKS cluster
  - system node pool
  - indexer node pool
  - Wazuh manager/dashboard node pool

kubernetes/
  Contains Kubernetes/Wazuh deployment material:
  - official Wazuh Kubernetes repo snapshot under vendor/
  - local Helm chart under charts/wazuh/
  - raw Wazuh config files, custom rules, decoders, and chart templates
```

This is intentionally not production-ready yet. It is designed to make the AKS and Helm pieces visible while keeping the first deployment small.

## Deploy Infrastructure

Authenticate with Azure:

```bash
az login
```

Apply Terraform:

```bash
cd terraform
terraform init
terraform validate
terraform plan
terraform apply
```

Connect kubectl:

```bash
az aks get-credentials \
  --resource-group rg-wazuh-aks \
  --name aks-wazuh-aks \
  --overwrite-existing
```

Check the cluster:

```bash
kubectl get nodes
kubectl get pods -A
```

## Deploy Wazuh With Helm

Generate study certificates before installing the chart:

```bash
cd kubernetes/charts/wazuh/files/certs/indexer_cluster
chmod +x generate_certs.sh
./generate_certs.sh

cd ../dashboard_http
chmod +x generate_certs.sh
./generate_certs.sh
```

From the repo root, render and lint:

```bash
helm template wazuh kubernetes/charts/wazuh --namespace wazuh
helm lint kubernetes/charts/wazuh
```

Install:

```bash
helm upgrade --install wazuh kubernetes/charts/wazuh \
  --namespace wazuh \
  --create-namespace
```

Watch:

```bash
kubectl get pods -n wazuh -w
kubectl get pvc -n wazuh
kubectl get svc -n wazuh
```

## Destroy

Remove Wazuh first:

```bash
helm uninstall wazuh -n wazuh
```

Then destroy Azure resources:

```bash
cd terraform
terraform destroy
```

## Current Study Defaults

Terraform creates a small cluster:

```text
system node pool: 1 x Standard_B2s
indexer node pool: 1 x Standard_B2s
wazuh node pool: 1 x Standard_B2s
```

The Helm chart defaults match that footprint:

```text
indexer replicas: 1
manager master replicas: 1
manager worker replicas: 1
dashboard replicas: 1
```

This is only for proving the deployment shape. Real Wazuh sizing depends on agent count, event volume, retention, and indexer storage performance.
