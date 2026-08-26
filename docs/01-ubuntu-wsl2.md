# Configuração do Ubuntu 22.04 no WSL 2

## Objetivo

Configurar um ambiente Linux no Windows para executar ferramentas de DevOps, incluindo Git, Terraform, Docker CLI e comandos utilizados pelos pipelines.

O Windows Subsystem for Linux 2 permite executar uma distribuição Linux com kernel real, sem a necessidade de dual boot ou de uma máquina virtual tradicional.

## Arquitetura local

```text
Windows
  |
  +-- WSL 2
        |
        +-- Ubuntu 22.04
              |
              +-- Git
              +-- Terraform
              +-- Docker CLI
```

## Pré-requisitos

- Windows 10 ou Windows 11 compatível com WSL 2
- Virtualização habilitada
- PowerShell com permissões administrativas
- Acesso à internet
- Ubuntu 22.04 instalado

## Instalação do Ubuntu

> Os comandos desta seção devem ser executados no PowerShell do Windows como administrador.

Listar distribuições disponíveis:

```powershell
wsl --list --online
```

Instalar o Ubuntu 22.04:

```powershell
wsl --install -d Ubuntu-22.04
```

Atualizar o WSL:

```powershell
wsl --update
```

Definir o WSL 2 como padrão:

```powershell
wsl --set-default-version 2
```

Verificar distribuições instaladas:

```powershell
wsl --list --verbose
```

Resultado esperado:

```text
NAME             STATE      VERSION
Ubuntu-22.04     Running    2
```

Se o Ubuntu estiver usando WSL 1, converter com:

```powershell
wsl --set-version Ubuntu-22.04 2
```

## Iniciar o Ubuntu

No PowerShell:

```powershell
wsl -d Ubuntu-22.04
```

Também é possível abrir `Ubuntu 22.04` pelo menu Iniciar do Windows.

Quando o terminal mostrar algo semelhante a:

```text
usuario@computador:~$
```

o usuário já está dentro do Ubuntu.

## Diferença entre os terminais

### PowerShell do Windows

Exemplo de prompt:

```text
PS C:\Users\usuario>
```

Comandos utilizados:

```powershell
wsl --list --verbose
wsl --update
wsl -d Ubuntu-22.04
wsl --shutdown
```

### Terminal do Ubuntu

Exemplo de prompt:

```text
usuario@computador:~$
```

Comandos utilizados:

```bash
terraform version
docker version
git status
sudo apt update
```

> O comando `wsl` pertence ao Windows. Ele não deve ser instalado ou executado como um pacote Linux dentro do Ubuntu.

## Preparação do Ubuntu

Atualizar o catálogo de pacotes:

```bash
sudo apt update
```

Atualizar os pacotes instalados:

```bash
sudo apt upgrade -y
```

Instalar ferramentas básicas:

```bash
sudo apt install -y \
  git \
  curl \
  wget \
  unzip \
  ca-certificates \
  gnupg \
  lsb-release
```

Verificar o sistema:

```bash
cat /etc/os-release
uname -a
```

## Configuração do Git

Verificar a instalação:

```bash
git --version
```

Configurar o nome:

```bash
git config --global user.name "SEU NOME"
```

Configurar o e-mail utilizado no GitHub:

```bash
git config --global user.email "SEU_EMAIL_DO_GITHUB"
```

Definir `main` como branch inicial:

```bash
git config --global init.defaultBranch main
```

Conferir:

```bash
git config --global --list
```

## Organização dos projetos

Os projetos são armazenados no sistema de arquivos do Ubuntu:

```bash
mkdir -p ~/projetos
```

Projeto deste laboratório:

```bash
mkdir -p ~/projetos/devops-pipeline-lab-setembro-2026
cd ~/projetos/devops-pipeline-lab-setembro-2026
```

Verificar o diretório atual:

```bash
pwd
```

Resultado esperado:

```text
/home/usuario/projetos/devops-pipeline-lab-setembro-2026
```

Manter os projetos dentro do sistema de arquivos Linux oferece melhor compatibilidade e desempenho para ferramentas executadas no WSL.

## Encerrar o ambiente

Sair do terminal Ubuntu:

```bash
exit
```

Desligar todas as distribuições WSL pelo PowerShell:

```powershell
wsl --shutdown
```

O desligamento completo normalmente não é necessário. O WSL encerra recursos automaticamente quando não está sendo utilizado.

## Validação da etapa

Os seguintes comandos devem funcionar dentro do Ubuntu:

```bash
git --version
terraform version
docker version
```

Checklist:

- [x] Ubuntu 22.04 instalado
- [x] Distribuição usando WSL 2
- [x] Git instalado e configurado
- [x] Terraform instalado
- [x] Docker Desktop integrado ao Ubuntu
- [x] Projeto armazenado em `~/projetos`

## Problema encontrado

### `Command 'wsl' not found`

Mensagem recebida:

```text
Command 'wsl' not found, but can be installed with:
sudo apt install wsl
```

### Causa

O comando `wsl` foi executado dentro do Ubuntu. Esse comando é fornecido pelo Windows e deve ser utilizado no PowerShell ou no Prompt de Comando.

### Solução

Não instalar o pacote sugerido pelo Ubuntu.

Sair do Ubuntu:

```bash
exit
```

Executar no PowerShell:

```powershell
wsl --list --verbose
```

## Aprendizados

- WSL e Ubuntu representam camadas diferentes do ambiente.
- Comandos do Windows e comandos Linux devem ser executados nos terminais corretos.
- Projetos Linux devem preferencialmente permanecer dentro do sistema de arquivos do Ubuntu.
- O WSL 2 permite integrar ferramentas Windows, Linux e Docker em um único ambiente de desenvolvimento.

## Referências

- [Instalação do WSL](https://learn.microsoft.com/windows/wsl/install)
- [Documentação do WSL](https://learn.microsoft.com/windows/wsl/)
- [Docker Desktop com WSL 2](https://docs.docker.com/desktop/features/wsl/)


