# Wazuh Helm Chart

This chart is adapted from the official Wazuh Kubernetes manifests:

- https://github.com/wazuh/wazuh-kubernetes
- https://documentation.wazuh.com/current/deployment-options/deploying-with-kubernetes/kubernetes-deployment.html

It keeps the official component layout:

- Wazuh indexer StatefulSet
- Wazuh manager master StatefulSet
- Wazuh manager worker StatefulSet
- Wazuh dashboard Deployment
- LoadBalancer services for dashboard, indexer API, manager API/authd, and worker agent events
- Azure Disk CSI StorageClass

## Layout

```text
Chart.yaml
values.yaml
templates/
  base/
  config/
  secrets/
  indexer/
  manager/
  dashboard/
files/
  ossec/
    master.conf
    worker.conf
  indexer/
    opensearch.yml
    internal_users.yml
  dashboard/
    opensearch_dashboards.yml
  certs/
    indexer_cluster/
    dashboard_http/
  rules/
    local_rules.xml
  decoders/
    local_decoder.xml
```

## Config Files

Files under `files/` are mounted through ConfigMaps.

The ConfigMap templates use Helm `tpl`, so these files may use Helm expressions later if needed.

Example:

```xml
<host>{{ .Values.someFutureValue }}</host>
```

Keep this restrained. Plain config files are easier to review than heavily templated XML/YAML.

## Wazuh Version

The Wazuh image tag is controlled in one place:

```yaml
wazuhVersion: 4.14.5
```

The chart combines that value with the component repositories:

```yaml
indexer.image.repository: wazuh/wazuh-indexer
manager.image.repository: wazuh/wazuh-manager
dashboard.image.repository: wazuh/wazuh-dashboard
```

## StorageClass

The default StorageClass is for AKS with Azure Disk CSI:

```yaml
storageClass:
  provisioner: disk.csi.azure.com
  parameters:
    skuName: StandardSSD_LRS
```

For another Kubernetes provider, change `provisioner` and `parameters` to match that CSI driver.

## Certificates

Before installing, generate study certificates:

```bash
cd kubernetes/charts/wazuh/files/certs/indexer_cluster
chmod +x generate_certs.sh
./generate_certs.sh

cd ../dashboard_http
chmod +x generate_certs.sh
./generate_certs.sh
```

The chart expects these files to exist:

```text
files/certs/indexer_cluster/root-ca.pem
files/certs/indexer_cluster/node.pem
files/certs/indexer_cluster/node-key.pem
files/certs/indexer_cluster/dashboard.pem
files/certs/indexer_cluster/dashboard-key.pem
files/certs/indexer_cluster/admin.pem
files/certs/indexer_cluster/admin-key.pem
files/certs/indexer_cluster/filebeat.pem
files/certs/indexer_cluster/filebeat-key.pem
files/certs/dashboard_http/cert.pem
files/certs/dashboard_http/key.pem
```

Do not commit real production private keys.

## Render

```bash
helm template wazuh kubernetes/charts/wazuh --namespace wazuh
```

## Lint

```bash
helm lint kubernetes/charts/wazuh
```

## Install

After AKS exists and `kubectl` points to it:

```bash
helm upgrade --install wazuh kubernetes/charts/wazuh \
  --namespace wazuh \
  --create-namespace
```

The chart does not create the namespace by default. `--create-namespace` lets Helm create it as release setup instead.

Watch the deployment:

```bash
kubectl get pods -n wazuh -w
kubectl get pvc -n wazuh
kubectl get svc -n wazuh
```

## Node Placement

The default values expect the Terraform node pools to use these labels:

```text
workload=wazuh-indexer
workload=wazuh
```

Indexer pods target `workload=wazuh-indexer`.

Manager and dashboard pods target `workload=wazuh`.
