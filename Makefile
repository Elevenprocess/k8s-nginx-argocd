IMAGE ?= k8s-demo-web
TAG   ?= 1.1.0

build:            ## Construit l'image Docker de la page web
	docker build -t $(IMAGE):$(TAG) web

run:              ## Teste l'image seule sur http://localhost:8081
	docker run --rm -p 8081:80 $(IMAGE):$(TAG)

deploy:           ## Crée/actualise l'Application ArgoCD (sync auto ensuite)
	kubectl apply -f argocd/application.yaml

status:           ## État des ressources dans le namespace demo
	kubectl get deploy,pods,svc,ingress -n demo

.PHONY: build run deploy status
