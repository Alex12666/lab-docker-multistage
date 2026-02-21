# ESTÁGIO 1: Builder
FROM node:18 AS builder
WORKDIR /app

# Como você está na pasta 'src', o package.json está "aqui" (.)
COPY package.json ./

# Instala as dependências
RUN npm install

# Copia o index.js e o resto que estiver na pasta
COPY . .

# ESTÁGIO 2: Final (O que vai para a AWS - Leve e Seguro)
FROM node:18-alpine
WORKDIR /app

# Copia apenas o necessário do builder
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app .

EXPOSE 3000

# Comando para iniciar
CMD ["node", "index.js"]
