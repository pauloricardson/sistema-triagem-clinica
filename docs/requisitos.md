# Especificacao de Requisitos e Regras de Negocio

## Atores (RBAC)

| Ator | Responsabilidades |
|---|---|
| ADMIN | Gere gestores e identidade institucional (exige modo seguro de 15 min). |
| GESTOR | Gere unidades, especialidades, dentistas, protocolo e regulacao. |
| DENTISTA | Cadastra pacientes e emite guias (isolado aos proprios registros). |
| PUBLICO | Valida autenticidade da guia por codigo/QR e consulta andamento. |

## Regras de Negocio Centrais

| Codigo | Regra |
|---|---|
| RN01 | CPF validado por modulo 11 e unico via indice em `cpf_hmac`. |
| RN02 | Classificacao decrescente por pontuacao (tabela abaixo). |
| RN03 | Codigo verificador aleatorio (`SecureRandom`), formato `XXXX-XXXX-XXXX-XXXX`. |
| RN04 | Estados: AGUARDANDO -> AGENDADO -> CONCLUIDO (ou CANCELADO). |
| RN05 | Dentista exige conta ativa vinculada a unidade ativa. |
| RN06 | Dentista visualiza apenas encaminhamentos emitidos por ele mesmo. |
| RN07 | Validacao publica exibe apenas dados minimos (sem CPF, telefone ou CID). |

### Classificacao de risco (RN02)

| Pontuacao | Nivel | Fila |
|---|---|---|
| 64 | Emergencia | 1 |
| 32 | Muito Urgente | 2 |
| 16 | Urgente | 3 |
| 4 | Pouco Urgente | 4 |
| 0 | Nao Urgente | 5 |