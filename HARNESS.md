# HARNESS.md — Manifesto de Harness

> Manifesto vivo. Atualize ao adicionar/alterar um controle (skill `harness-engineering`).
> Modo do projeto: **mentor** — os sensores avaliam o código que o humano escreve.

## 1. Harnessability
- Linguagem/tipagem: C# fortemente tipado → compilador já é um sensor grátis.
  TypeScript no front-end `<a confirmar na fase Front-end>`.
- Fronteiras de módulo: `<definidas pelo ADR-0001>`.
- Greenfield: tudo nasce com gate; prioridade é ter build + lint + test verdes cedo.
- Ponto não determinístico: saída do LLM → coberta por evals, não por testes de unidade.

## 2. Controles por categoria

### Manutenibilidade
| Controle | Direção | Execução | Onde roda | Estado |
|---|---|---|---|---|
| Compilador (`scripts/build.sh`) | sensor | computacional | local/gate | ativo |
| Lint/format (`scripts/lint.sh`) | sensor | computacional | local/gate | **pendente #3** |
| `AGENTS.md` + `rules/` | guia | inferencial | antes da tarefa | ativo |

### Fitness de arquitetura
| Controle | Direção | Execução | Onde roda | Estado |
|---|---|---|---|---|
| Teste de fronteira entre módulos | sensor | computacional | gate | após ADR-0001 |

### Comportamento
| Controle | Direção | Execução | Onde roda | Estado |
|---|---|---|---|---|
| Spec por fase (`.specs/features/`) | guia | inferencial | antes de codar | por fase |
| Testes (`scripts/test.sh`) | sensor | computacional | gate | **pendente #2** |
| Teste "sem estorno sem aprovação" | sensor | computacional | gate | fase 4 |
| Evals do agente | sensor | computacional + inferencial | script próprio | fase 6 |

## 3. Ciclo de vida
- Pré-commit: `scripts/verify.sh` `<hook git a decidir>`.
- Pipeline: CI no GitHub `<fase 8>`.
- Contínuo: painel de custo/latência (fase 7).

## 4. Loop de autocorreção
- Loop autônomo **desligado** (o humano executa). Gate exposto: `scripts/verify.sh`.

## 5. Steering log
| Data | Problema recorrente | Controle criado/ajustado |
|---|---|---|
| | | |
