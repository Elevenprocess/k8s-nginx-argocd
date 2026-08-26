# k8s-nginx-argocd

Démo : une page web packagée avec **Docker**, déployée sur **Kubernetes** (4 réplicas)
et exposée par un **Ingress** NGINX, le tout synchronisé par ArgoCD (GitOps).

## Contenu

- `web/` — la page web (`site/index.html`), sa config NGINX (`nginx/default.conf`) et le `Dockerfile`
- `manifests/` — Deployment `web` (4 pods), Service ClusterIP, Ingress (host `demo.localtest.me`)
- `argocd/application.yaml` — Application ArgoCD qui synchronise `manifests/` vers le namespace `demo`
- `Makefile` — raccourcis `build` / `run` / `deploy` / `status`

## 1. Construire l'image Docker

```sh
make build            # docker build -t k8s-demo-web:1.1.0 web
make run              # test rapide : http://localhost:8081
```

Le cluster local (Colima, runtime docker) voit directement les images Docker :
pas besoin de registre. Sur un autre cluster, pousser l'image dans un registre
et adapter `image:` dans `manifests/deployment.yaml`.

## 2. Déployer sur Kubernetes

```sh
make deploy           # kubectl apply -f argocd/application.yaml
make status
```

ArgoCD synchronise automatiquement (prune + selfHeal) : toute modification poussée
sur `main` dans `manifests/` est appliquée au cluster.

Pour changer la page : modifier `web/site/`, rebuild avec un nouveau `TAG`,
mettre à jour `image:` dans le Deployment, commit + push.

## 3. Accès

`demo.localtest.me` résout vers 127.0.0.1 : http://demo.localtest.me (via l'ingress NGINX local).

Endpoints utiles : `/healthz` (sonde) et `/api/info` (JSON avec le nom du pod qui a répondu —
la page l'utilise pour montrer la répartition de charge entre les 4 réplicas).
