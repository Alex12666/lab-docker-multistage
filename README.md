# Node.js API - Docker Multi-stage Build 🚀

Este projeto demonstra a containerização de uma aplicação Node.js utilizando a técnica de **Multi-stage Build**. O objetivo principal é a otimização do tamanho da imagem final e o aumento da segurança, separando o ambiente de compilação do ambiente de execução.

## 🛠️ Tecnologias Utilizadas
* **Node.js**: Runtime da aplicação.
* **Docker**: Containerização.
* **Multi-stage Build**: Técnica de otimização de imagem.

## 📦 Estrutura do Dockerfile
O Dockerfile deste projeto está dividido em dois estágios principais:

1. **Estágio de Build (Builder):** Utiliza uma imagem completa do Node para instalar dependências e preparar o ambiente.
2. **Estágio Final (Runner):** Utiliza uma imagem leve (Alpine/Slim), copiando apenas os arquivos necessários para rodar a aplicação.

[Image of Docker multi-stage build workflow showing builder and runner stages]

## 🚀 Como Rodar o Projeto

### 1. Build da Imagem
No terminal, dentro da pasta do projeto, execute:
```bash
docker build -t node-multistage-app .
