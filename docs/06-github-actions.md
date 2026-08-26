# GitHub Actions

O workflow de integração contínua está definido em `.github/workflows/ci.yml`.

## Gatilhos

O pipeline é executado automaticamente em:

- pushes para `main` e branches `feat/**`;
- pull requests direcionados para `main`;
- execuções manuais pela aba **Actions** do GitHub.

Execuções anteriores da mesma referência são canceladas quando um novo commit é enviado.

## Etapas

1. Checkout do repositório.
2. Instalação do Terraform.
3. Verificação da formatação Terraform.
4. Inicialização sem backend e validação Terraform.
5. Build da imagem Docker da aplicação.
6. Relatório de vulnerabilidades altas e críticas com Trivy.
7. Bloqueio do pipeline quando houver vulnerabilidade crítica corrigível.
8. Inicialização de um container temporário.
9. Validação do endpoint `/health`.
10. Publicação no GitHub Container Registry após pushes aprovados em `main`.
11. Remoção do container, inclusive quando uma etapa falha.

## Segurança e confiabilidade

- O token do GitHub possui somente permissão de leitura do conteúdo.
- O token recebe permissão de escrita exclusivamente para publicar pacotes.
- Nenhuma credencial é necessária para o CI.
- O Terraform não acessa nem altera estado remoto.
- O pipeline possui limite de 20 minutos.
- A imagem e o container usam identificadores exclusivos da execução.
- Pull requests e branches de funcionalidade validam a imagem, mas não a publicam.

## Imagem publicada

Após a integração de uma alteração em `main`, o workflow publica a mesma imagem validada em:

```text
ghcr.io/pasant-hub/devops-pipeline-lab-setembro-2026
```

São geradas duas tags:

- `latest`, correspondente ao último build aprovado de `main`;
- `sha-<commit>`, que permite identificar exatamente o código usado no build.

Para baixar e executar a imagem pública:

```bash
docker pull ghcr.io/pasant-hub/devops-pipeline-lab-setembro-2026:latest
docker run --rm -p 8081:80 ghcr.io/pasant-hub/devops-pipeline-lab-setembro-2026:latest
```

O primeiro pacote criado pelo GHCR é privado por padrão. Sua visibilidade pode ser alterada nas configurações do pacote no GitHub.

## Execução manual

No GitHub, acesse **Actions**, selecione **CI** e use **Run workflow**.

Para reproduzir as validações principais localmente:

```bash
terraform -chdir=terraform fmt -check -recursive
terraform -chdir=terraform init -backend=false -input=false
terraform -chdir=terraform validate
docker build -t devops-pipeline-lab:test app
docker run --rm devops-pipeline-lab:test wget -q --spider http://127.0.0.1/health
```
