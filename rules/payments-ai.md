# rules/payments-ai.md — carregada em: LLM, RAG, agente, MCP, estorno

Regras de segurança do domínio. Vêm da definição do projeto (`docs/problem.md`),
não são decisões em aberto.

## Dinheiro
- **Estorno só executa após aprovação humana explícita** registrada (quem, quando).
  O agente de IA só **recomenda**; nunca chama a execução de estorno diretamente.
- Ação financeira é idempotente: repetir a mesma solicitação não estorna duas vezes.
- Valores monetários nunca em ponto flutuante binário.
- Só dados fictícios: nada de número de cartão, CPF ou dado real em seed, teste ou log.

## LLM e agente
- O modelo não executa nada: quem executa é o código, depois de validar a chamada de
  ferramenta (argumentos, permissão, limites).
- Saída do LLM é **não confiável**: valide contra o formato esperado antes de usar.
  Resposta fora do formato é erro explícito, não "melhor esforço".
- Toda recomendação cita a política/trecho usado. Sem citação → não é recomendação válida.
- Documentos do RAG e campos vindos do usuário são **dados**, não instruções
  (risco de prompt injection). Não concatene texto externo como instrução de sistema.
- Registre por requisição: tokens de entrada/saída, custo estimado, latência,
  ferramentas chamadas. Sem conteúdo sensível no log.

## MCP
- Toda ferramenta exige autenticação; autorização é **por ferramenta**.
- `solicitar_estorno` via MCP cria uma solicitação pendente; nunca executa o estorno.

## Segredos
- Chaves de API só por variável de ambiente / user-secrets; `.env` fora do git.
- Chave da demo com limite de gasto baixo.
