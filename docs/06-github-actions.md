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
10. Remoção do container, inclusive quando uma etapa falha.

## Segurança e confiabilidade

- O token do GitHub possui somente permissão de leitura do conteúdo.
- Nenhuma credencial é necessária para o CI.
- O Terraform não acessa nem altera estado remoto.
- O pipeline possui limite de 20 minutos.
- A imagem e o container usam identificadores exclusivos da execução.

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
