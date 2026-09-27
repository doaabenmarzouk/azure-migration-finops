output "aks_id" {
  description = "ID Azure du cluster AKS"
  value       = azurerm_kubernetes_cluster.aks.id
}

output "aks_name" {
  description = "Nom du cluster AKS"
  value       = azurerm_kubernetes_cluster.aks.name
}

output "aks_location" {
  description = "Région Azure du cluster AKS"
  value       = azurerm_kubernetes_cluster.aks.location
}

output "aks_fqdn" {
  description = "Nom DNS complet du cluster AKS"
  value       = azurerm_kubernetes_cluster.aks.fqdn
}

output "aks_kubernetes_version" {
  description = "Version Kubernetes utilisée par AKS"
  value       = azurerm_kubernetes_cluster.aks.kubernetes_version
}

output "aks_principal_id" {
  description = "Object ID de l'identité managée système du cluster AKS"
  value       = azurerm_kubernetes_cluster.aks.identity[0].principal_id
}

output "aks_tenant_id" {
  description = "Tenant ID associé à l'identité du cluster AKS"
  value       = azurerm_kubernetes_cluster.aks.identity[0].tenant_id
}

output "kubelet_identity_object_id" {
  description = "Object ID de l'identité kubelet utilisée par les nœuds AKS"
  value       = azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id
}

output "kubelet_identity_client_id" {
  description = "Client ID de l'identité kubelet"
  value       = azurerm_kubernetes_cluster.aks.kubelet_identity[0].client_id
}

output "oidc_issuer_url" {
  description = "URL OIDC utilisée par Azure Workload Identity"
  value       = azurerm_kubernetes_cluster.aks.oidc_issuer_url
}

output "kube_config_raw" {
  description = "Configuration Kubernetes complète du cluster AKS"
  value       = azurerm_kubernetes_cluster.aks.kube_config_raw
  sensitive   = true
}

output "client_certificate" {
  description = "Certificat client Kubernetes"
  value       = azurerm_kubernetes_cluster.aks.kube_config[0].client_certificate
  sensitive   = true
}

output "client_key" {
  description = "Clé privée client Kubernetes"
  value       = azurerm_kubernetes_cluster.aks.kube_config[0].client_key
  sensitive   = true
}

output "cluster_ca_certificate" {
  description = "Certificat de l'autorité de certification Kubernetes"
  value       = azurerm_kubernetes_cluster.aks.kube_config[0].cluster_ca_certificate
  sensitive   = true
}

output "host" {
  description = "Adresse du serveur Kubernetes"
  value       = azurerm_kubernetes_cluster.aks.kube_config[0].host
  sensitive   = true
}
