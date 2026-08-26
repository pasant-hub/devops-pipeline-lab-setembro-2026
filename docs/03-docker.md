# Docker — Aplicação conteinerizada com Nginx

## Objetivo

Criar uma aplicação web para representar visualmente o projeto DevOps Pipeline Lab e executá-la em um contêiner Docker reproduzível.

Esta aplicação será utilizada nas próximas etapas para demonstrar:

- Build de imagem
- Configuração do Nginx
- Publicação de porta
- Healthcheck
- Docker Compose
- Logs
- Testes automatizados
- Build executado pelo Jenkins

## Arquitetura

```text
Navegador
   |
   | http://localhost:8081
   v
Docker Desktop
   |
   v
Contêiner devops-portfolio-app
   |
   v
Nginx :80
   |
   v
Aplicação HTML
```

## Estrutura

```text
app/
├── Dockerfile
├── index.html
└── nginx.conf

docker-compose.yml
```

## Aplicação

O arquivo `app/index.html` contém uma página responsiva que apresenta:

- Objetivo do projeto
- Tecnologias utilizadas
- Fluxo do pipeline
- Infraestrutura como código
- Contêineres
- Jenkins
- Qualidade e segurança

A aplicação utiliza apenas HTML e CSS, sem dependências externas. Isso mantém a imagem simples e reduz a superfície de ataque.

## Servidor Nginx

O arquivo `app/nginx.conf` configura o servidor web.

Configuração principal:

```nginx
server {
    listen 80;
    server_name _;

    root /usr/share/nginx/html;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }

    location = /health {
        access_log off;
        add_header Content-Type text/plain;
        return 200 "healthy\n";
    }

    location ~ /\. {
        deny all;
    }
}
```

### Endpoint principal

```text
http://localhost:8081
```

### Endpoint de saúde

```text
http://localhost:8081/health
```

Resultado esperado:

```text
healthy
```

O endpoint de saúde permite que Docker, Jenkins e futuras ferramentas de orquestração confirmem se a aplicação está respondendo.

## Dockerfile

A imagem utiliza a versão estável Alpine do Nginx:

```dockerfile
FROM nginx:1.30.4-alpine3.24
```

A variante Alpine foi escolhida por possuir uma base reduzida e adequada para uma aplicação estática.

Metadados OCI foram adicionados:

```dockerfile
LABEL org.opencontainers.image.title="DevOps Pipeline Lab"
LABEL org.opencontainers.image.description="Aplicação de portfólio para demonstração de pipeline CI/CD"
LABEL org.opencontainers.image.authors="pasanthub"
```

A configuração padrão do Nginx é substituída:

```dockerfile
RUN rm /etc/nginx/conf.d/default.conf

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html
```

A porta utilizada pelo contêiner é documentada:

```dockerfile
EXPOSE 80
```

O healthcheck é executado dentro do contêiner:

```dockerfile
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q --spider http://127.0.0.1/health || exit 1
```

## Docker Compose

O arquivo `docker-compose.yml` define a execução local da aplicação:

```yaml
services:
  app:
    build:
      context: ./app
      dockerfile: Dockerfile

    image: pasanthub/devops-pipeline-lab:local
    container_name: devops-portfolio-app

    ports:
      - "8081:80"

    restart: unless-stopped

    networks:
      - devops-lab

networks:
  devops-lab:
    name: devops-lab
```

A porta `8081` foi selecionada para evitar conflito com o Jenkins, que utiliza a porta `8080`.

## Validação do Compose

```bash
docker compose config
```

Esse comando processa e valida a estrutura do arquivo antes da execução.

## Construção da imagem

```bash
docker compose build
```

Listar a imagem:

```bash
docker images pasanthub/devops-pipeline-lab
```

## Inicialização da aplicação

```bash
docker compose up -d
```

A opção `-d` mantém o contêiner em execução em segundo plano.

## Verificação

```bash
docker compose ps
```

Resultado obtido:

```text
NAME                   IMAGE                                 STATUS
devops-portfolio-app   pasanthub/devops-pipeline-lab:local   Up (healthy)
```

## Teste do endpoint principal

```bash
curl -fsS http://localhost:8081
```

## Teste do healthcheck

```bash
curl -fsS http://localhost:8081/health
```

Resultado:

```text
healthy
```

## Inspeção do healthcheck

```bash
docker inspect \
  --format='{{.State.Health.Status}}' \
  devops-portfolio-app
```

Resultado:

```text
healthy
```

## Logs

```bash
docker compose logs --tail 30 app
```

Acompanhar logs em tempo real:

```bash
docker compose logs -f app
```

Para sair da visualização dos logs:

```text
Ctrl+C
```

Isso não encerra o contêiner.

## Encerramento

Parar e remover os recursos criados pelo Compose:

```bash
docker compose down
```

A imagem permanece armazenada localmente.

Iniciar novamente:

```bash
docker compose up -d
```

## Diferença entre imagem e contêiner

### Imagem

Modelo imutável utilizado para criar contêineres:

```bash
docker images
```

### Contêiner

Instância em execução de uma imagem:

```bash
docker ps
```

Neste projeto:

```text
Imagem:     pasanthub/devops-pipeline-lab:local
Contêiner:  devops-portfolio-app
```

## Boas práticas demonstradas

- Uso de imagem oficial
- Base Alpine reduzida
- Versão da imagem explicitamente definida
- Metadados OCI
- Configuração Nginx dedicada
- Endpoint de saúde
- Healthcheck na imagem
- Execução declarativa com Docker Compose
- Rede dedicada
- Aplicação sem dependências externas
- Separação entre aplicação e infraestrutura

## Segurança

- Arquivos ocultos são bloqueados pelo Nginx.
- Nenhuma credencial é copiada para a imagem.
- A aplicação não possui dependências JavaScript externas.
- A imagem utiliza apenas os arquivos necessários.
- O healthcheck não registra acessos desnecessários.
- A porta do contêiner é publicada explicitamente.

## Próximas melhorias

- Executar Hadolint no Dockerfile
- Analisar a imagem com Trivy
- Adicionar headers HTTP de segurança
- Gerar tag usando o hash do commit
- Construir a imagem pelo Jenkins
- Publicar a imagem em um registry
- Executar teste automatizado do endpoint `/health`

## Evidência

A aplicação foi executada localmente com o seguinte estado:

```text
Up (healthy)
```

Endpoint validado:

```text
http://localhost:8081/health
```

Resultado:

```text
healthy
```

## Referências

- [Dockerfile reference](https://docs.docker.com/reference/dockerfile/)
- [Docker Compose](https://docs.docker.com/compose/)
- [Imagem oficial do Nginx](https://hub.docker.com/_/nginx)
- [Docker HEALTHCHECK](https://docs.docker.com/reference/dockerfile/#healthcheck)


