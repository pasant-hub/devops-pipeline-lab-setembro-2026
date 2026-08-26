# DevOps Pipeline Lab

Laboratório DevSecOps desenvolvido para demonstrar automação de pipelines, infraestrutura como código, conteinerização, validação e análise de segurança.

> Projeto de portfólio voltado para oportunidades em DevOps, Cloud e Infraestrutura.

## Status

**MVP concluído e funcional.**

- [x] Ubuntu 22.04 no WSL 2
- [x] Terraform
- [x] Aplicação web com Nginx
- [x] Docker e Docker Compose
- [x] Jenkins em container
- [x] Agente Jenkins dedicado
- [x] Pipeline como código
- [x] Validação do Terraform
- [x] Build da imagem Docker
- [x] Teste automatizado do container
- [x] Análise de vulnerabilidades com Trivy
- [x] Limpeza automática dos recursos de teste
- [x] GitHub Actions
- [ ] Deploy demonstrativo em nuvem

## Objetivo

Construir um ambiente local e reproduzível capaz de:

1. Obter o código-fonte do GitHub.
2. Verificar a formatação dos arquivos Terraform.
3. Inicializar e validar a configuração Terraform.
4. Construir uma imagem Docker da aplicação.
5. Analisar vulnerabilidades com Trivy.
6. Executar um container temporário.
7. Validar a aplicação por meio de health check.
8. Remover os recursos temporários mesmo em caso de falha.

## Arquitetura

```text
Windows
├── Docker Desktop
│   ├── Jenkins Controller
│   ├── Jenkins Agent
│   └── Containers da aplicação
│
└── WSL 2
    └── Ubuntu 22.04
        ├── Git
        ├── Terraform
        ├── Docker CLI
        └── Repositório do projeto
                │
                v
             GitHub
                │
                v
             Jenkins
                │
                v
          docker-agent
                │
                ├── Terraform fmt
                ├── Terraform init
                ├── Terraform validate
                ├── Docker build
                ├── Trivy scan
                ├── Container test
                └── Limpeza automática
```

Mais detalhes em [docs/architecture.md](docs/architecture.md).

## Tecnologias

- Windows e WSL 2
- Ubuntu 22.04
- Git e GitHub
- Terraform
- Docker
- Docker Compose
- Jenkins
- Jenkins Pipeline
- GitHub Actions
- GitHub Container Registry
- Nginx
- Trivy
- Shell Script

## Fluxo do pipeline

```text
Checkout
   |
   v
Terraform Format
   |
   v
Terraform Init
   |
   v
Terraform Validate
   |
   v
Docker Build
   |
   v
Security Scan
   |
   v
Container Test
   |
   v
Cleanup
```

O pipeline utiliza um agente Jenkins dedicado com Java, Git, Terraform e Docker CLI.

A imagem construída recebe uma identificação baseada no número da execução. O container de teste não publica portas e é removido automaticamente ao final.

O workflow complementar do GitHub Actions executa as mesmas validações em pushes para `main` e `feat/**`, em pull requests para `main` e sob demanda.

Após uma execução aprovada em `main`, a imagem validada é publicada no GitHub Container Registry com as tags `latest` e `sha-<commit>`.

## Segurança

O projeto implementa as seguintes práticas:

- Credenciais não são armazenadas no repositório.
- A publicação no GHCR usa o `GITHUB_TOKEN`, sem token pessoal armazenado.
- Tokens e senhas não são escritos no `Jenkinsfile`.
- Arquivos `terraform.tfstate` são ignorados pelo Git.
- O controlador Jenkins não executa diretamente as etapas do pipeline.
- O build é realizado em um agente dedicado.
- A imagem Docker é analisada com Trivy.
- Vulnerabilidades críticas corrigíveis bloqueiam o pipeline.
- Containers temporários são removidos mesmo em caso de falha.
- A aplicação permanente não é afetada pelos testes do pipeline.

Resultado inicial da análise:

```text
Target: pasanthub/devops-pipeline-lab:local
Operating System: Alpine Linux
HIGH: 0
CRITICAL: 0
```

## Estrutura do repositório

```text
.
├── app/
│   ├── Dockerfile
│   ├── index.html
│   └── nginx.conf
├── docs/
│   ├── 01-ubuntu-wsl2.md
│   ├── 02-terraform.md
│   ├── 03-docker.md
│   ├── 04-jenkins.md
│   ├── 05-pipeline.md
│   ├── 06-github-actions.md
│   ├── architecture.md
│   └── troubleshooting.md
├── jenkins-agent/
│   └── Dockerfile
├── terraform/
│   ├── main.tf
│   ├── outputs.tf
│   ├── variables.tf
│   └── versions.tf
├── .gitignore
├── .github/workflows/ci.yml
├── docker-compose.yml
├── Jenkinsfile
└── README.md
```

## Executando a aplicação

### Pré-requisitos

- Docker Desktop
- Docker Compose
- Ubuntu no WSL 2
- Git
- Terraform

Clone o repositório:

```bash
git clone https://github.com/pasant-hub/devops-pipeline-lab-setembro-2026.git
cd devops-pipeline-lab-setembro-2026
```

Valide o Terraform:

```bash
terraform -chdir=terraform init
terraform -chdir=terraform fmt -check
terraform -chdir=terraform validate
```

Construa e inicie a aplicação:

```bash
docker compose up -d --build
```

Verifique o container:

```bash
docker compose ps
```

Teste:

```bash
curl -I http://localhost:8081
```

A aplicação estará disponível em:

```text
http://localhost:8081
```

Para encerrar:

```bash
docker compose down
```

## Pipeline Jenkins

O Jenkins obtém o pipeline diretamente deste repositório:

```text
Definition: Pipeline script from SCM
SCM: Git
Branch: */main
Script Path: Jenkinsfile
Agent: docker-agent
```

As instruções completas estão disponíveis em:

- [Configuração do Jenkins](docs/04-jenkins.md)
- [Execução do pipeline](docs/05-pipeline.md)
- [Solução de problemas](docs/troubleshooting.md)

## Pipeline GitHub Actions

O workflow de CI valida o Terraform, constrói e analisa a imagem Docker e testa o endpoint de saúde da aplicação em um container temporário.

As instruções completas estão disponíveis em [GitHub Actions](docs/06-github-actions.md).

## Resultados alcançados

- Pipeline executado a partir de código versionado.
- Integração entre GitHub e Jenkins.
- Agente Jenkins conteinerizado.
- Validação automática de infraestrutura como código.
- Build reproduzível da aplicação.
- Análise de vulnerabilidades da imagem.
- Health check automatizado.
- Limpeza segura dos recursos de teste.
- Histórico Git organizado com commits semânticos.

## Evidências

### Pipeline Jenkins

Execução automatizada dos estágios de validação, build, segurança e teste:

![Estágios do pipeline Jenkins](docs/images/jenkins-pipeline-stages.png)

### Pipeline concluído

Execução finalizada com sucesso:

![Pipeline Jenkins executado com sucesso](docs/images/jenkins-pipeline-success.png)

### Análise de segurança

Análise da imagem Docker com Trivy:

![Análise de vulnerabilidades com Trivy](docs/images/trivy-security-scan.png)

## Desafios documentados

Durante o projeto foram diagnosticados e corrigidos problemas como:

- Uso do comando `wsl` dentro do terminal errado.
- Terraform sem arquivos de configuração ou estado.
- Autenticação do GitHub via HTTPS.
- Configuração incorreta da branch `master` no Jenkins.
- Repositório duplicado na configuração SCM.
- Agente Jenkins reiniciando por secret incorreto.
- Resolução de nomes entre containers Docker.
- Integração do agente Jenkins com o Docker Desktop.

Consulte [docs/troubleshooting.md](docs/troubleshooting.md).

## Imagem publicada

A imagem Docker validada pelo pipeline está disponível no GitHub Container Registry:

- [GitHub Container Registry](https://github.com/pasant-hub/devops-pipeline-lab-setembro-2026/pkgs/container/devops-pipeline-lab-setembro-2026)

Baixe a imagem:

```bash
docker pull ghcr.io/pasant-hub/devops-pipeline-lab-setembro-2026:latest
```

Execute a aplicação:

```bash
docker run --rm -p 8081:80 \
  ghcr.io/pasant-hub/devops-pipeline-lab-setembro-2026:latest
```

Em outro terminal, valide o endpoint de saúde:

```bash
curl -f http://localhost:8081/health
```

A aplicação estará disponível em `http://localhost:8081`.

## Próximas melhorias

- Adicionar Hadolint para análise do Dockerfile.
- Publicar relatórios de segurança como artefatos.
- Configurar aprovação manual para deploy.
- Implementar deploy demonstrativo no Azure Container Apps ou AWS ECS/Fargate em uma fase futura, condicionado à disponibilidade de uma assinatura cloud.
- Adicionar monitoramento e observabilidade.
- Implementar backend remoto para o estado Terraform.

## Autor

Desenvolvido por [pasant-hub](https://github.com/pasant-hub) como projeto de portfólio DevOps.

## Licença

Projeto desenvolvido para fins educacionais e demonstração de conhecimentos técnicos.
