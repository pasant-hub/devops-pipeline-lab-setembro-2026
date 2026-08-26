FROM jenkins/inbound-agent:latest-jdk21

LABEL org.opencontainers.image.title="DevOps Pipeline Lab Jenkins Agent"
LABEL org.opencontainers.image.description="Jenkins agent with Terraform, Docker CLI and Git"
LABEL org.opencontainers.image.authors="pasanthub"

USER root

RUN apt-get update \
    && apt-get install -y \
        ca-certificates \
        curl \
        git \
        gnupg \
        lsb-release \
    && rm -rf /var/lib/apt/lists/*

# Repositório oficial da HashiCorp
RUN curl -fsSL https://apt.releases.hashicorp.com/gpg \
    | gpg --dearmor \
    -o /usr/share/keyrings/hashicorp-archive-keyring.gpg \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(. /etc/os-release && echo $VERSION_CODENAME) main" \
    > /etc/apt/sources.list.d/hashicorp.list

# Repositório oficial do Docker
RUN install -m 0755 -d /etc/apt/keyrings \
    && curl -fsSL https://download.docker.com/linux/debian/gpg \
    -o /etc/apt/keyrings/docker.asc \
    && chmod a+r /etc/apt/keyrings/docker.asc \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian $(. /etc/os-release && echo $VERSION_CODENAME) stable" \
    > /etc/apt/sources.list.d/docker.list

RUN apt-get update \
    && apt-get install -y \
        docker-ce-cli \
        terraform \
    && rm -rf /var/lib/apt/lists/*

USER jenkins

WORKDIR /home/jenkins/agent

