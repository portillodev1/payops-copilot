# rules/implementation.md — carregada em: revisar/implementar feature

Lembrete: em modo mentor o humano implementa; o agente usa estas regras para
**revisar** e para montar o roteiro da task (`rules/mentor-mode.md`).

## Regras
- Uma task = um comportamento = um commit. Sem "one-shot hero".
- Respeite a fronteira dos módulos definida no ADR-0001 `<pendente>`: um módulo
  não acessa o interior de outro.
- Entrada externa (HTTP, MCP, saída de LLM) é validada na borda.
- Erro de negócio esperado é explícito no contrato; não é `null` silencioso.
- Estilo e formatação: quem decide é o linter (`scripts/lint.sh`), não esta rule.
- Sem TODO nem código morto no que entra no commit. `scripts/verify.sh` sai 0.
- Dependência nova (pacote NuGet/npm) ou decisão de arquitetura → PARE; o humano
  registra ADR em `docs/adr/` e no Notion.
- Comportamento novo começa pela spec da fase (`.specs/features/<fase>/spec.md`).

## Convenções do projeto
<!-- Preencher conforme as decisões forem tomadas. Cada item aponta para o ADR. -->
- Estrutura da solução: `<ADR-0001>`
- Padrão de erro/resultado: `<a decidir na fase Núcleo do gateway>`
