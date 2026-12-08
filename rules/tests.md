# rules/tests.md — carregada em: escrever/revisar testes

Quem decide "pronto" é o gate (`scripts/verify.sh`), não a autoavaliação.

## Regras
- Todo comportamento novo/alterado tem teste antes de concluir a task.
- O teste nasce do critério de aceite da spec — não espelha a implementação.
- Nome por comportamento: `<Unidade>_<Condição>_<ResultadoEsperado>`.
- Um comportamento por teste. Bug corrigido entra com teste de regressão.
- Testes de unidade não usam rede, relógio ou disco reais.
- Nunca enfraqueça, pule ou apague teste para o gate passar.
- Rode via `scripts/test.sh`; nunca monte o runner na mão.

## Convenções do projeto
<!-- Preencher após a decisão do bootstrap. -->
- Framework de testes: `<decisão pendente — bootstrap #2>`
- Testes de integração com Postgres/pgvector: `<decisão pendente — bootstrap #2>`
- Evals do agente (não determinísticos): `<a decidir na fase Evals>` — não entram
  no gate de unidade; têm script próprio.
