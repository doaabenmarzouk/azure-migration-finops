
# Azure AKS Observability

This folder contains version-controlled observability configuration.

## Components

- Prometheus: metrics collection and recording/alerting rules.
- Grafana: dashboards for AKS infrastructure and microservices.
- ServiceMonitor: application metrics discovery through Prometheus Operator.

## Existing Helm releases

- Prometheus stack: `monitoring`
- Grafana: `grafana`
- Namespace: `azure-migration-monitoring`

## Before applying

1. Inspect Services and labels:
   `kubectl get svc -A --show-labels`
2. Inspect current targets:
   `kubectl get servicemonitor,podmonitor -A`
3. Verify that applications expose Prometheus-compatible metrics.
4. Update namespace, Service labels, port name and metrics path in
   `prometheus/servicemonitors.yaml`.
5. Confirm that Prometheus selects the `release: monitoring` label.
6. Confirm metric names in Prometheus before activating alert rules or
   importing dashboards.

## Apply after adapting

```bash
kubectl apply -f observability/prometheus/servicemonitors.yaml
kubectl apply -f observability/prometheus/prometheus-rules.yaml
kubectl apply -f observability/alerts/alerting-rules.yaml
```

## Import Grafana dashboards

In Grafana, select Dashboards -> New -> Import and import the JSON files
in `grafana/dashboards/`. Choose the Prometheus data source if required.

## Security

Never commit passwords, tokens or Kubernetes Secrets to Git.
Azure Key Vault integration is configured separately from these files.
