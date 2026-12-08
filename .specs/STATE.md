# STATE

## Decisions

<!-- Append-only. Formato e critério (difícil de reverter + surpreendente + trade-off real):
     skill tlc-spec-driven, references/memory.md. Toda entrada AD-NNN também vai para o Notion
     (docs/adr/README.md). Nenhuma decisão registrada ainda. -->

## Handoff

- **Feature**: bootstrap do repositório
- **Phase / Task**: Fase 0 — Bootstrap / decisões iniciais
- **Completed**: estrutura base (AGENTS.md, rules/, scripts/, docs/, .specs/, HARNESS.md)
- **In-progress**: humano pesquisando as 4 decisões do bootstrap (ver `.specs/ROADMAP.md`, Fase 0)
- **Next step**: humano escreve ADR-0001 (divisão do monolito modular) e responde #2–#4
- **Blockers**: `scripts/lint.sh` sai 1 até a decisão #3; `verify.sh` fica vermelho até lá
- **Uncommitted files**: todos os do bootstrap (aguardando aprovação de commit)
- **Branch**: chore/bootstrap
