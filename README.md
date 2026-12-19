# Sistema de Triagem Odontologica (triagem-odonto)

Sistema municipal de triagem odontologica, classificacao de risco por pontuacao, emissao de guia com QR Code e regulacao de encaminhamentos.

## Pilha Tecnologica

| Camada | Tecnologias |
|---|---|
| Backend | Java 25 LTS, Spring Boot 4.2, Spring Security/JWT, Flyway |
| Banco de Dados | MySQL 9.7 LTS (modelo 3FN + AES-256-GCM / HMAC-SHA-256) |
| Frontend | React 19, TypeScript, Vite |
| Infraestrutura | Docker Compose, Nginx (TLS 1.2/1.3), Ubuntu Server |

## Estrutura do Monorepo

```text
triagem-odonto/
├── docs/      # Requisitos, diagramas UML, esquema SQL 3FN e contratos REST
├── backend/   # API REST em Java 25 + Spring Boot 4
├── client/    # SPA em React 19 + TypeScript
├── nginx/     # Proxy reverso e terminacao HTTPS
└── scripts/   # Rotinas de backup e certificados
```

