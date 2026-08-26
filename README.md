# DevOps Pipeline Lab

Laboratório prático de DevOps criado para demonstrar automação, infraestrutura como código, contêineres e pipelines CI/CD em um ambiente local com Windows, Ubuntu/WSL 2, Terraform, Docker e Jenkins.

> Projeto desenvolvido como parte do meu portfólio profissional para oportunidades nas áreas de DevOps, Cloud e Infraestrutura.

## Status do projeto

> Em desenvolvimento

- [x] Ambiente Ubuntu 22.04 no WSL 2
- [x] Instalação do Terraform
- [x] Docker Desktop integrado ao WSL 2
- [x] Jenkins executado em contêiner
- [ ] Configuração Terraform do laboratório
- [ ] Aplicação web conteinerizada
- [ ] Orquestração com Docker Compose
- [ ] Pipeline como código com Jenkins
- [ ] Validações de qualidade e segurança
- [ ] Automação complementar com GitHub Actions
- [ ] Documentação e evidências finais

## Objetivo

Construir um pipeline local e reproduzível que seja capaz de:

1. Validar arquivos Terraform.
2. Verificar formatação e qualidade do código.
3. Construir uma aplicação em imagem Docker.
4. Executar testes e verificações de segurança.
5. Controlar as etapas pelo Jenkins.
6. Exigir aprovação antes de operações sensíveis.
7. Documentar decisões, erros encontrados e soluções aplicadas.

## Arquitetura

```text
Windows
  |
  +-- Docker Desktop
  |
  +-- Ubuntu 22.04 no WSL 2
        |
        +-- Git
        +-- Terraform
        +-- Docker CLI
        |
        +-- Projeto DevOps Pipeline Lab
              |
              +-- Código Terraform
              +-- Aplicação web
              +-- Dockerfile
              +-- Docker Compose
              +-- Jenkinsfile
              |
              +-- Jenkins em contêiner
                    |
                    +-- Formatação
                    +-- Validação
                    +-- Testes
                    +-- Build Docker
                    +-- Análise de segurança
                    +-- Aprovação


Tecnologias
- Windows e WSL 2
- Ubuntu 22.04
- Git e GitHub
- Terraform
- Docker
- Docker Compose
- Jenkins
- Nginx
- GitHub Actions
- TFLint
- Checkov ou Trivy
- Hadolint


Estrutura do repositório
.
├── .github/
│   └── workflows/
├── app/
├── docs/
├── terraform/
├── .gitignore
├── docker-compose.yml
├── Jenkinsfile
└── README.md


Fluxo planejado do pipeline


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
Security Scan
   |
   v
Docker Build
   |
   v
Container Test
   |
   v
Manual Approval
   |
   v
Controlled Deployment


Como executar
As instruções completas serão adicionadas progressivamente na pasta [`docs`](docs/)

Documentos planejados:

- 01-ubuntu-wsl2.md
- 02-terraform.md
- 03-docker.md
- 04-jenkins.md
- 05-pipeline.md
- architecture.md
- troubleshooting.md

Segurança

Este projeto segue os seguintes princípios:

- Credenciais não são armazenadas no repositório.
- Arquivos de estado do Terraform não são versionados.
- O plano Terraform deve ser revisado antes de qualquer aplicação.
- Operações sensíveis devem exigir aprovação.
- O controlador Jenkins não deve executar pipelines privilegiados diretamente.
- Imagens e dependências devem passar por verificações de segurança.

Desafios documentados

Durante o desenvolvimento, os problemas encontrados e suas soluções serão registrados em docs/troubleshooting.md.

Exemplos já identificados:

- Diferença entre comandos do PowerShell e do Ubuntu.
- Uso do comando wsl no terminal errado.
- Projeto Terraform sem arquivos de configuração.
- Configuração da branch principal do Git.
- Integração entre Docker Desktop e Ubuntu/WSL 2.

Roadmap

- Criar configuração Terraform segura para testes locais
- Desenvolver aplicação web para demonstração
- Criar imagem Docker otimizada
- Configurar Docker Compose
- Criar pipeline declarativo no Jenkins
- Adicionar análise de segurança
- Adicionar workflow no GitHub Actions
- Publicar evidências e capturas de tela
- Criar versão demonstrativa em nuvem

Autor

Desenvolvido por pasanthub como projeto de portfólio DevOps.

Licença

Este projeto será disponibilizado para fins educacionais e de portfólio.


