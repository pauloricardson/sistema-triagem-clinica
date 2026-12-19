# Decisoes de Modelagem UML
23
1. Casos de Uso: foco 100% operacional (sem home institucional); emissao de
4 guia inclui obrigatoriamente (`<<include>>`) o calculo de classificacao.
5 2. Classes de Dominio: entidades mutaveis herdam `id`, `createdAt` e `updatedAt`
6 de `BaseEntity`; `Auditoria` e append-only (sem `updatedAt`).
7 3. Composicao vs. Agregacao: `Usuario` agrega-se a `Unidade` (sobrevive sem ela);
8 `RespostaTriagem` (com snapshot historico) e `Agendamento` compoem `Encaminhamento`.
9 4. Sequencia de Login: `LoginRateLimiter` (5 falhas / 15 min por CPF+IP) executa
10 antes do banco e do BCrypt para impedir sobrecarga por forca bruta.