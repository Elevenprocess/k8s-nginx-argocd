# Image de la page web : NGINX Alpine + fichiers statiques + config custom
FROM nginx:1.29-alpine

COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY site/ /usr/share/nginx/html/

EXPOSE 80
HEALTHCHECK --interval=10s --timeout=2s CMD wget -qO- http://127.0.0.1/healthz || exit 1
