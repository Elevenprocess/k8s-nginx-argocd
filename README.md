# k8s-nginx-argocd

Démo GitOps : NGINX (4 replicas) exposé via Ingress, déployé par ArgoCD.

## Contenu

- `manifests/` — Deployment NGINX (4 pods), Service, Ingress (host `demo.localtest.me`)
- `argocd/application.yaml` — Application ArgoCD qui synchronise `manifests/` vers le namespace `demo`

## Déploiement

```sh
kubectl apply -f argocd/application.yaml
```

ArgoCD synchronise automatiquement (prune + selfHeal). Toute modification poussée
sur `main` dans `manifests/` est appliquée au cluster.

## Accès

`demo.localtest.me` résout vers 127.0.0.1 : http://demo.localtest.me (via l'ingress NGINX local).
