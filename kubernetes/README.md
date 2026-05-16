# Kubernetes

This folder contains the Wazuh Kubernetes deployment assets.

## Layout

```text
kubernetes/
├── vendor/
│   └── wazuh-kubernetes/
│       Official Wazuh Kubernetes repository snapshot used as reference.
│
└── charts/
    └── wazuh/
        Local Helm chart adapted from the official manifests.
```

The deployable chart is:

```text
kubernetes/charts/wazuh
```

The `vendor/` folder is not deployed directly. It exists so you can compare our chart against the official upstream manifests.

## Day-To-Day Commands

Render the chart:

```bash
helm template wazuh kubernetes/charts/wazuh --namespace wazuh
```

Lint the chart:

```bash
helm lint kubernetes/charts/wazuh
```

Install or upgrade:

```bash
helm upgrade --install wazuh kubernetes/charts/wazuh \
  --namespace wazuh \
  --create-namespace
```

The chart does not create the namespace by default; Helm creates it through `--create-namespace`.

Uninstall:

```bash
helm uninstall wazuh -n wazuh
```

Inspect Wazuh:

```bash
kubectl get pods -n wazuh
kubectl get pvc -n wazuh
kubectl get svc -n wazuh
kubectl describe pod -n wazuh <pod-name>
kubectl logs -n wazuh <pod-name>
```

## Change Wazuh Version

Edit:

```text
kubernetes/charts/wazuh/values.yaml
```

Change:

```yaml
wazuhVersion: 4.14.5
```

The chart uses that tag for:

```text
wazuh/wazuh-indexer
wazuh/wazuh-manager
wazuh/wazuh-dashboard
```

## Change Number Of Pods

Edit `values.yaml`:

```yaml
indexer:
  replicas: 1

manager:
  master:
    replicas: 1
  worker:
    replicas: 1

dashboard:
  replicas: 1
```

For the current Terraform study cluster, keep these small. Terraform creates one indexer node and one Wazuh node.

## Add Custom Rules

Edit:

```text
kubernetes/charts/wazuh/files/rules/local_rules.xml
```

Then upgrade:

```bash
helm upgrade wazuh kubernetes/charts/wazuh -n wazuh
```

## Add Custom Decoders

Edit:

```text
kubernetes/charts/wazuh/files/decoders/local_decoder.xml
```

Then upgrade:

```bash
helm upgrade wazuh kubernetes/charts/wazuh -n wazuh
```

## Edit Wazuh Manager Config

Master config:

```text
kubernetes/charts/wazuh/files/ossec/master.conf
```

Worker config:

```text
kubernetes/charts/wazuh/files/ossec/worker.conf
```

These files are mounted through ConfigMaps. The chart renders them through Helm `tpl`, so they can use Helm values if needed, but prefer plain config unless templating is clearly useful.

## Storage

The chart creates a Kubernetes `StorageClass` for Azure Disk CSI:

```yaml
storageClass:
  provisioner: disk.csi.azure.com
  parameters:
    skuName: StandardSSD_LRS
```

Helm does not create Azure disks directly. Helm creates Kubernetes storage objects, Kubernetes creates PVCs, and the Azure Disk CSI driver provisions Azure Managed Disks.

For EKS, this chart is not plug-and-play as-is because the storage class is Azure-specific. You would need to change the storage class to use the EBS CSI driver or reference an existing EKS storage class.

Example EKS direction with the EBS CSI driver:

```yaml
storageClass:
  provisioner: ebs.csi.aws.com
  parameters:
    type: gp3
    encrypted: "true"
```
