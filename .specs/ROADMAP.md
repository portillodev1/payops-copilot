# ROADMAP — PayOps Copilot (MVP, 14 dias)

Cada fase vira uma feature em `.specs/features/<slug>/` quando começar (spec → tasks).
"Decisões esperadas" são **perguntas** que você responde com pesquisa (ADR/AD) — não respostas.
Status: ⬜ não iniciada · 🟨 em andamento · ✅ concluída

| # | Fase | Dias | Slug | Status |
|---|---|---|---|---|
| 0 | Bootstrap | 1 | `bootstrap` | 🟨 |
| 1 | Núcleo do gateway | 1–2 | `gateway-core` | ⬜ |
| 2 | RAG sobre políticas | 3–5 | `policy-rag` | ⬜ |
| 3 | Servidor MCP | 6–7 | `mcp-server` | ⬜ |
| 4 | Agente de disputas + HITL | 8–10 | `dispute-agent` | ⬜ |
| 5 | Front-end React | 8–10 | `web-ui` | ⬜ |
| 6 | Evals | 11–12 | `evals` | ⬜ |
| 7 | Observabilidade | 11–12 | `observability` | ⬜ |
| 8 | Infra e publicação | 13–14 | `release` | ⬜ |

## 0 — Bootstrap
- Decisões: #1 divisão do monolito (ADR-0001) · #2 framework de testes + banco nos testes ·
  #3 lint/format/analyzers · #4 ferramenta de migração · context7 sim/não.
- Pronto quando: `scripts/verify.sh` roda os três passos com comandos reais; ADRs no repo e no Notion.

## 1 — Núcleo do gateway
- Entrega: entidades Merchant, Transação, Estorno, Chargeback; API REST (consultar transação,
  listar chargebacks, solicitar estorno); seed fictício.
- Decisões: como representar dinheiro? quais estados um chargeback percorre e quem muda?
  como a API comunica erro de negócio? estorno parcial existe?
- Pronto quando: testes da API passam contra o banco real; seed sobe com um comando.

## 2 — RAG sobre políticas
- Entrega: você escreve as políticas fictícias; ingestão → chunking → embeddings → pgvector;
  busca híbrida; resposta com citação.
- Decisões: tamanho/sobreposição de chunk (meça, não chute); modelo de embedding e dimensão;
  como combinar busca vetorial e full-text (pesquise "reciprocal rank fusion"); formato da citação.
- Pronto quando: para 5 perguntas conhecidas, o trecho certo vem no top-3.

## 3 — Servidor MCP
- Entrega: 4 ferramentas; auth por token; autorização por ferramenta; demo no Claude Desktop.
- Decisões: transporte (pesquise stdio vs HTTP no MCP); como `solicitar_estorno` fica seguro.
- Pronto quando: Claude Desktop lista e chama as ferramentas; token inválido é recusado.

## 4 — Agente de disputas + human-in-the-loop
- Entrega: chargeback → transação → políticas → recomendação estruturada com regras citadas.
- Decisões: agente ou fluxo fixo (justifique); esquema da saída estruturada; onde a aprovação
  fica registrada; o que acontece se o LLM responder fora do formato.
- Pronto quando: nenhum caminho de código executa estorno sem aprovação (provado por teste).

## 5 — Front-end React
- Entrega: lista de chargebacks; tela de análise (ferramentas, documentos, recomendação);
  aprovar/rejeitar; streaming.
- Decisões: protocolo de streaming (pesquise SSE vs WebSocket); como mostrar o raciocínio.

## 6 — Evals
- Entrega: 20–30 casos com resultado esperado; acerto, citação correta, formato; um comando.
- Decisões: como medir algo não determinístico; usar ou não LLM como juiz; onde o eval roda.
- Pronto quando: taxa de acerto documentada no README.

## 7 — Observabilidade
- Entrega: Aspire + OpenTelemetry; por requisição: tokens, custo, latência, ferramentas.
- Decisões: como calcular custo estimado; o que nunca pode ir para o trace.

## 8 — Infra e publicação
- Entrega: `docker compose up` sem passos manuais; README com diagrama, decisões, evals;
  vídeo 3–5 min.
