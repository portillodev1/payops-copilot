# docs/adr/ — decisões (repo + Notion)

Três tipos de registro. **Todos vão para o repo E para o Notion**, com a mesma Ref.

| Tipo | Ref | Quando | Onde no repo |
|---|---|---|---|
| Problemática | `PROB-NNN` | Um problema/dor que motiva trabalho | `docs/problem*.md` |
| Decisão | `AD-NNN` | Escolha de projeto difícil de reverter, com trade-off real | `.specs/STATE.md` → `## Decisions` |
| ADR | `ADR-NNNN` | Decisão de arquitetura ou dependência nova | `docs/adr/ADR-NNNN-<slug>.md` |

Regra prática: se envolve **arquitetura ou pacote novo** → ADR. Se é convenção
de projeto que outra fase precisa conhecer → AD. Escolha fácil de reverter → nada.

## Procedimento
1. **Pesquise antes** e anote as fontes (vai para "O que pesquisei").
2. **Escreva no repo**: ADR a partir de [ADR.template.md](ADR.template.md), ou
   entrada `AD-NNN` no STATE. Números são sequenciais e nunca reutilizados.
3. **Espelhe no Notion**, base *Decisões & ADRs — PayOps Copilot*
   (dentro da página PayOps Copilot), preenchendo:
   - Título, Ref, Tipo, Status, Fase, Data
   - Arquivo no repo (caminho)
   - O que pesquisei (fontes, conceitos)
   - Corpo da página: resumo de Contexto / Decisão / Alternativas / Consequências
4. ADR é imutável depois de aceito. Para mudar: novo ADR que "substitui ADR-NNNN";
   o antigo vira **Substituído** no repo e no Notion.

## Para o agente
- O humano escreve o conteúdo da decisão (`rules/mentor-mode.md`). O agente pode
  criar a linha no Notion a partir do arquivo já escrito, quando pedido.
- Base Notion (data source): `collection://4307a8a8-ea35-81d3-b476-000b1000d06a`

## Status
`Em aberto` (problema sem resposta) → `Proposto` → `Aceito` → `Substituído` / `Descontinuado`.
