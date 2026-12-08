# rules/database-entities.md — carregada em: banco / entidades / migração

## Regras
- Toda mudança de schema é migração versionada. **Nunca** edite migração já
  aplicada: crie uma nova.
- Entidade protege as próprias invariantes; não existe entidade em estado inválido.
- Entidade de persistência não vaza para a borda (API/MCP): use contrato/DTO.
- Campo usado em filtro ou join frequente tem índice. Cuidado com N+1.
- Seed só com dados fictícios (~200 transações, ~30 chargebacks variados).
- Dado sensível não vai para log.

## Entidades do domínio (do escopo do MVP)
- Merchant, Transação, Estorno, Chargeback.
- Documentos de política + chunks com embedding (pgvector) — fase RAG.

## Convenções do projeto
<!-- Preencher após a decisão do bootstrap. -->
- Ferramenta de migração: `<decisão pendente — bootstrap #4>`
- Como aplicar migração local: `<script a criar após a decisão>`
