## Regras Gerais

- **Prefixo:** `/api`
- **Formato:** JSON (`application/json`)
- **Erros:** `ProblemDetail` (RFC 7807)
- **Fronteira:** Controllers usam apenas DTOs (`record`), nunca Entidades JPA.

## Principais Grupos de Rotas

| Metodo | Rota | Respostas | Observacao |
|---|---|---|---|
| GET | `/api/health` | 200 OK | Saude da API |
| POST | `/api/auth/login` | 200 OK, 401 Invalido, 429 Bloqueado | |
| POST | `/api/auth/logout` | 204 No Content | Revoga `jti` |
| GET | `/api/auth/me` | 200 OK, 401 Nao autenticado | |
| POST | `/api/auth/alterar-senha` | 204 No Content, 400 Senha invalida | |
| POST | `/api/auth/confirmar-admin` | 200 OK, 403 | JWT modo seguro (15 min) |
| GET | `/api/validacao/{codigo}` | 200 OK, 404 | Dados minimos (RN07) |
| POST | `/api/dentista/pacientes` | 201 Created, 400 CPF, 409 Duplicado | |
| POST | `/api/dentista/encaminhamentos` | 201 Created | Calcula RN02 + RN03 |
| PATCH | `/api/gestor/encaminhamentos/{id}/agendar` | 200 OK | Transicao RN04 |