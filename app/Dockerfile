FROM nginx:1.30.4-alpine3.24

LABEL org.opencontainers.image.title="DevOps Pipeline Lab"
LABEL org.opencontainers.image.description="Aplicação de portfólio para demonstração de pipeline CI/CD"
LABEL org.opencontainers.image.authors="pasanthub"
LABEL org.opencontainers.image.source="https://github.com/pasant-hub/devops-pipeline-lab-setembro-2026"

RUN rm /etc/nginx/conf.d/default.conf

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q --spider http://127.0.0.1/health || exit 1

