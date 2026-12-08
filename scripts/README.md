# scripts/ — comandos repetíveis

Todo comando que se repete vira script. O agente (e você) roda o script, não monta o
comando: padroniza flags e dá saída 0/1 estável para o gate.

| Script | Faz | Flags | Estado |
|---|---|---|---|
| `build.sh` | `dotnet build` da solução | — | pronto (falha até existir a solução) |
| `test.sh` | `dotnet test` | `--filter <expr>` | pronto (falha até existir projeto de teste) |
| `lint.sh` | Lint + format check | `--fix` | **pendente: decisão #3 do bootstrap** |
| `verify.sh` | Gate: build + lint + test | — | verde só quando os três passarem |

Scripts a criar quando as fases chegarem:
- migração local (após a decisão #4), subir dependências (Docker Compose), rodar evals.
