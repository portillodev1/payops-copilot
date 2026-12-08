# AGENTS.md

> Índice/roteador para agentes de código. Regra detalhada mora em `rules/` e é
> carregada **sob demanda**. `docs/` é para **humanos**: referencie, não copie.

## BOUNDARIES (prioridade máxima — leia sempre)

**MODO MENTOR — ESTE PROJETO É DE APRENDIZADO.** Leia `rules/mentor-mode.md` antes
de qualquer tarefa. O agente **guia**; o humano **implementa e decide**.

**SEMPRE FAÇA**
- **PROGRESSIVE LOADING — NÃO LEIA TUDO.** Carregue só o que o pedido exige (Quick reference).
- Mantenha cada doc/rule/spec com **30–70 linhas (ideal), ≤100 (teto)**. Passou → quebre + índice.
- Rode tarefas repetíveis por `scripts/`, nunca montando o comando na mão.
- Antes de dizer "pronto", rode `scripts/verify.sh`; só conclua se sair 0.
- Registre problemática/decisão/ADR **no repo E no Notion** (`docs/adr/README.md`).

**PERGUNTE QUANDO**
- For commitar (padrão: NÃO commitar sem aprovação).
- For escrever código de produção ou dar a resposta de uma task (só se o humano pedir).
- For apagar/renomear spec, design ou doc; alterar migração; mudar contrato público.
- Surgir dependência nova ou decisão de arquitetura → o humano escreve o ADR.

**NUNCA FAÇA**
- Ler o repo/documentação inteiros de uma vez.
- Tomar decisão técnica pelo humano ou entregar solução não pedida.
- Commitar sem aprovação; `git push` sem pedido explícito.
- Executar estorno sem aprovação humana (nem em teste manual).
- Editar migração aplicada, código gerado ou segredos (`.env`, chaves de API).
- Publicar arquivos de ambiente (`appsettings`, `.env`).
- Se colocar como author ou co-author de um commit.

## Projeto
- **PayOps Copilot**: copiloto de IA para operações de pagamentos. Analisa disputas de
  chargeback, consulta transações e recomenda ações citando a regra; o estorno só ocorre
  com aprovação humana. Problema: `docs/problem.md`.
- Alvo: portfólio (vagas júnior/pleno de IA e back-end .NET com IA). Roda via Docker Compose.
- Stack: .NET (ASP.NET Core) · Microsoft.Extensions.AI · Microsoft Agent Framework ·
  MCP C# SDK · PostgreSQL + pgvector · Ollama (dev) / OpenAI ou Anthropic (demo) ·
  .NET Aspire + OpenTelemetry · React.
- Arquitetura: monolito modular — divisão de módulos em `<ADR-0001 pendente>`.

## Comandos → use os scripts
| Preciso… | Rode |
|---|---|
| Build | `scripts/build.sh` |
| Testar | `scripts/test.sh [--filter <padrão>]` |
| Lint/format | `scripts/lint.sh [--fix]` |
| Gate final | `scripts/verify.sh` |

## Quick reference — o que carregar por tipo de tarefa
> Carregue **só** a linha que casa com o pedido atual.

| Tarefa | Carregue | Skill |
|---|---|---|
| Qualquer tarefa (sempre) | `rules/mentor-mode.md` | — |
| Onde estamos / próxima fase | `.specs/STATE.md` (Handoff) + `.specs/ROADMAP.md` | `agentic-delivery` |
| Especificar uma fase do roadmap | `.specs/ROADMAP.md` (só a fase) | `tlc-spec-driven` |
| Revisar código de feature | `rules/implementation.md` | `tlc-spec-driven` |
| Revisar testes | `rules/tests.md` | `harness-engineering` |
| Banco / entidades / migração | `rules/database-entities.md` | — |
| LLM, agente, MCP, estorno | `rules/payments-ai.md` | — |
| Registrar decisão / ADR | `docs/adr/README.md` | — |
| Gates e sensores | `HARNESS.md` | `harness-engineering` |
| Doc atual de lib | context7 MCP `<decisão pendente>` | — |

## Harness
- Manifesto: `HARNESS.md`. Gate 0/1: `scripts/verify.sh`. Memória: `.specs/STATE.md`.
- Loop autônomo (`loop-engineering`) **desligado**: quem executa é o humano.

## Política de commit e limpeza
- Commit só com aprovação; Conventional Commits; uma task = um commit.
- Após aprovação, remova efêmeros (`tasks.md`, logs). Preserve `spec.md`, `design.md`,
  `AGENTS.md`, `rules/`, `docs/`, `HARNESS.md`, `.specs/STATE.md`, `.specs/ROADMAP.md`.

## Mapa de arquivos
| Caminho | Papel | Público |
|---|---|---|
| `AGENTS.md`, `rules/*.md` | Índice e regras testáveis | IA |
| `scripts/*` | Comandos executáveis | IA |
| `docs/**`, `docs/adr/*` | Contexto e decisões | Humano |
| `.specs/` | Estado, roadmap, specs por feature | IA + Humano |
