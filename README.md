# Migration Cloud, Observabilité & Gouvernance FinOps d'une Architecture Microservices

> Projet personnel — préparation PFE DevOps/Cloud
> Auteur : Doaa Ben Marzouk

## 🎯 Objectif du projet

Concevoir, déployer et gouverner une infrastructure Cloud sur **Microsoft Azure** hébergeant une architecture microservices, en appliquant les bonnes pratiques DevOps de bout en bout :

- **Infrastructure as Code** avec Terraform (100 % automatisé, aucune action manuelle sur le portail Azure)
- **Orchestration** des microservices via Kubernetes (AKS) et Helm
- **Sécurisation** des accès via Azure RBAC et Azure Key Vault
- **Observabilité** en temps réel avec Prometheus et Grafana
- **Gouvernance FinOps** avec KubeCost pour l'analyse et l'optimisation des coûts Cloud

Ce projet illustre une démarche de migration d'une charge de travail conteneurisée vers un cloud public managé, avec une attention particulière portée à la maîtrise du budget Cloud — un axe encore rarement traité dans les projets étudiants.

## 🏗️ Architecture

```mermaid
graph TD
    subgraph Azure["Azure Subscription"]
        subgraph VNet["VNet isolé"]
            subgraph AKS["AKS Cluster"]
                A[Frontend Service]
                B[Worker Service]
                C[Result Service]
                D[(Redis)]
                E[(Database)]
            end
            subgraph Observability["Namespace: observability"]
                P[Prometheus]
                G[Grafana]
                K[KubeCost]
            end
        end
        ACR[Azure Container Registry]
        KV[Azure Key Vault]
    end
    ACR -->|pull images| AKS
    KV -->|secrets| AKS
    P -->|scrape metrics| AKS
    G -->|dashboards| P
    K -->|cost analysis| AKS
```

## 🛠️ Stack technique

| Catégorie | Outils |
|---|---|
| Cloud | Azure (AKS, ACR, Key Vault) |
| Infrastructure as Code | Terraform |
| Orchestration | Kubernetes, Helm |
| Conteneurisation | Docker |
| Observabilité | Prometheus, Grafana |
| FinOps | KubeCost |
| Sécurité | Azure RBAC, Azure Key Vault |

## 📁 Structure du projet

```
migration-cloud-finops/
├── terraform/
│   ├── modules/
│   │   ├── network/          # VNet, Subnet, NSG
│   │   ├── aks/               # Cluster AKS, node pool, autoscaler
│   │   ├── acr/                # Registre Docker
│   │   └── keyvault/          # Secrets
│   └── environments/
│       └── dev/                # Point d'entrée assemblant les modules
├── microservices/               # Code source / Dockerfiles des services
├── kubernetes/
│   ├── manifests/               # Deployments, Services, ConfigMaps
│   └── helm-charts/
├── observability/
│   ├── prometheus/
│   ├── grafana/dashboards/
│   └── alerts/
├── finops/                      # Configuration KubeCost
├── docs/                        # Architecture, captures, rapport de coûts
└── scripts/                     # Scripts utilitaires (deploy, destroy, stop-cluster)
```

## 🚀 Démarrage rapide

### Prérequis

- [Azure CLI](https://learn.microsoft.com/cli/azure/install-azure-cli)
- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.5
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [Helm](https://helm.sh/docs/intro/install/)
- Un abonnement Azure actif (ce projet utilise Azure for Students)

### Déploiement de l'infrastructure

```bash
az login
cd terraform/environments/dev
terraform init
terraform plan
terraform apply
```

### Nettoyage (pour éviter toute facturation résiduelle)

```bash
terraform destroy
```

ou, pour une pause temporaire sans tout supprimer :

```bash
./scripts/stop-cluster.sh
```

## 💰 Maîtrise des coûts

Ce projet est développé avec un budget limité (crédit Azure for Students). Les pratiques suivantes sont appliquées systématiquement :

- Utilisation de VM de type `Standard_B2s` (burstable, économique)
- Cluster AKS en tier **Free** (control plane gratuit)
- Arrêt du cluster (`az aks stop`) entre chaque session de travail
- Aucun Load Balancer Azure (utilisation de NodePort / Ingress)
- Alertes de budget configurées dans Azure Cost Management

## 📊 Résultats et captures

*(À compléter au fur et à mesure de l'avancement : dashboards Grafana, rapports de coûts KubeCost, schéma d'architecture final)*

## 🗺️ Feuille de route

- [x] Provisionnement de l'infrastructure (Resource Group, VNet, AKS, ACR)
- [ ] Conteneurisation et déploiement des microservices
- [ ] Sécurisation des accès (RBAC, Key Vault)
- [ ] Mise en place de l'observabilité (Prometheus/Grafana)
- [ ] Intégration KubeCost et optimisation FinOps
- [ ] Documentation finale et retour d'expérience

## 📄 Licence

Projet personnel à but pédagogique.