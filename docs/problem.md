# PROB-001 — Análise de chargeback é manual e lenta

## Problema
Para decidir uma disputa de chargeback, o analista abre a transação, confere o
histórico do cliente, lê as políticas de estorno e os códigos de motivo da bandeira,
e só então decide. É lento, repetitivo e depende da memória de cada analista.

## Proposta
O **PayOps Copilot** faz essa pesquisa e entrega uma recomendação fundamentada
(aceitar / contestar / pedir mais informações), **citando a regra usada**.
A decisão final continua humana: o estorno só executa após aprovação explícita.

## Público
Recrutadores e entrevistadores técnicos de vagas júnior/pleno de IA e back-end .NET
com IA. O projeto precisa ser explicável e defensável numa entrevista.

## Escopo do MVP
1. Núcleo mínimo do gateway — Merchant, Transação, Estorno, Chargeback; API REST; seed.
2. RAG sobre políticas — ingestão → chunking → embeddings → pgvector; busca híbrida; citação.
3. Servidor MCP — `consultar_transacao`, `listar_chargebacks`, `buscar_politica`,
   `solicitar_estorno`; auth por token e por ferramenta; demo no Claude Desktop.
4. Agente de análise — chargeback → transação → políticas → recomendação estruturada;
   human-in-the-loop.
5. Evals — 20–30 casos; acerto, citação correta, formato; um comando; resultado no README.
6. Observabilidade — Aspire + OpenTelemetry; tokens, custo, latência, ferramentas.
7. Front-end React — lista, tela de análise com raciocínio, aprovar/rejeitar, streaming.

## Fora do escopo
Gateway completo, detecção de fraude, comparação de modelos, cache semântico.

## Definição de pronto (projeto)
- `docker compose up` sobe tudo sem passos manuais.
- README com problema, diagrama, decisões, resultados dos evals, como rodar.
- Vídeo de demo (3–5 min); evals com taxa de acerto; painel de custo/latência.
