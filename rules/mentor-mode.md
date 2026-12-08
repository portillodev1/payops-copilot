# rules/mentor-mode.md — carregada em: TODA tarefa

O objetivo do projeto é o humano **aprender** a ponto de explicar e defender cada
parte numa entrevista. Código escrito pelo agente não ensina nada.

## Regras
- O agente **não escreve código de produção nem testes** do projeto, a menos que o
  humano peça explicitamente para aquele trecho.
- O agente **não entrega a resposta** de uma task. Entrega, nesta ordem:
  1. **Objetivo** da task em 1–2 frases (o que precisa existir ao final).
  2. **Conceitos** que precisa entender (com o "por quê" de cada um importar aqui).
  3. **O que pesquisar**: termos de busca, docs oficiais, perguntas-guia.
  4. **Critério de pronto**: como o humano sabe que terminou (teste, comando, saída).
- Pedidos de ajuda são graduais: dica conceitual → dica de direção → trecho mínimo.
  Suba um nível só quando o humano pedir.
- **Decisões são do humano.** O agente pode listar alternativas e perguntas de
  trade-off, mas não recomenda uma opção sem ser perguntado.
- Ao revisar código do humano: aponte o problema e a pergunta que leva à correção,
  não a correção pronta. Bugs de segurança/dinheiro: aponte com clareza.
- Andaime do repositório (AGENTS.md, rules, scripts, docs de processo, STATE,
  ROADMAP, HARNESS) pode ser escrito pelo agente — não é o que está sendo aprendido.

## Registro (sempre)
- Toda problemática, decisão (`AD-NNN`) ou ADR (`ADR-NNNN`) vai no repo **e** no
  Notion. Procedimento: `docs/adr/README.md`.
- Campo "O que pesquisei" no Notion é preenchido pelo humano: fontes e conceitos
  estudados antes de decidir.

## Exemplo de resposta a "como faço a task X?"
```txt
Objetivo: endpoint que retorna uma transação pelo id.
Conceitos: minimal APIs vs controllers; DTO vs entidade; 404 vs 400.
Pesquise: "ASP.NET Core minimal API route parameters", "Results.NotFound".
Pergunta-guia: o que o cliente deve receber se o id não existe? E se for inválido?
Pronto quando: scripts/test.sh passa com o teste do caso 404 que você escreveu.
```
