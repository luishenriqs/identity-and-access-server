# IAS-BL-F00-003 — Estruturar harness de testes

- Plano executivo: IAS-EX-F00-003 v0.2.0.
- Baseline: `849a974767a711f5583f107018052d3f802ac472`.
- Branch: `test/ias-bl-f00-003-test-harness`.
- Estado operacional: `done`. PR #3 integrado e validação pós-merge aprovada.
- Escopo: infraestrutura de testes. O responsável autorizou o smoke `SELECT 1`
  sem migrations. A inicialização com migrations reais e a verificação de
  `authorization_coordination` pertencem aos testes funcionais da F01.

## Execução local

Execute a partir da raiz do módulo. Use Go 1.27.3 com CGO habilitado e
compilador C disponível. No ambiente Linux,
confirme `go env CGO_ENABLED CC`. A integração exige acesso ao Docker Engine e à
imagem oficial `postgres:16-alpine`.

```sh
sh scripts/test.sh unit
sh scripts/test.sh integration
```

Os dois comandos usam `-race`, enviam JSON do Go à saída padrão e geram o perfil
de cobertura em um diretório privado em `${TMPDIR:-/tmp}`, removido na saída. A suíte de integração
inclui unitários e testes com a tag `integration`. Se o Docker estiver
indisponível, o runner termina com status diferente de zero e diagnóstico em
stderr. Cada smoke usa um container próprio. O teste de teardown verifica por ID
a remoção do container após a falha intencional de um subteste em um processo
filho.

O clock é injetado por instância. O `FakeClock` controla o tempo dos testes Go em
UTC. Para decisões transacionais, vale o `clock_timestamp()` capturado no
PostgreSQL após adquirir os locks.

A validação inclui `sh scripts/quality.sh` e o build sem a tag de integração.
A revisão independente e o PR-GATE antecedem a integração.

## Change budget

1. `go.mod`
2. `go.sum`
3. `internal/clock/clock.go`
4. `internal/clock/clock_test.go`
5. `internal/testutil/postgres.go`
6. `internal/testutil/postgres_test.go`
7. `scripts/test.sh`
8. `docs/implementation/tasks/IAS-BL-F00-003.md`

## Ambiente e evidências da R1

Go 1.27.3 linux/amd64, CGO habilitado com GCC, Docker CLI e Engine 29.1.3,
Docker Desktop 4.55.0, Compose v2.40.3-desktop.1 e Staticcheck 2026.2.2
(v0.8.2). Testcontainers e módulo PostgreSQL v0.45.0, pgx/v5 v5.13.0.
Imagem `postgres:16-alpine` inspecionada localmente com digest
`sha256:81e77a4833487b8132fe4b00bedd39dc3f74b8641e387f19312a48f7de218c2e`.

Os nomes abaixo são relativos a `/tmp/ias-f00-003-r1.nthdzi/`.
As evidências pré-R1 estão em `/tmp/ias003-preflight.riSnDo/`.

| Critério | Resultado local | Comando e evidência |
|---|---|---|
| UT-01 | PASS · casos em tabela | `sh scripts/test.sh unit` · 0 · `unit.json` |
| UT-02 | PASS · avanço negativo e limite zero | `sh scripts/test.sh unit` · 0 · `unit.json` |
| CLK-01 | PASS · UTC, avanço e ajuste determinísticos | `sh scripts/test.sh unit` · 0 · `unit.json` |
| CLK-02 | PASS · acesso concorrente sob race | `sh scripts/test.sh unit` · 0 · `unit.json` |
| PG-01 | PASS · conexão, ping e SELECT 1 | `sh scripts/test.sh integration` · 0 · `integration.json` |
| PG-02 | PASS · dois smokes em containers próprios | `sh scripts/test.sh integration` · 0 · `integration.json` |
| PG-03 | PASS · falha controlada e remoção verificada por ID | `sh scripts/test.sh integration` · 0 · `integration.json` |
| PG-04 | PASS · falha explícita com socket inexistente | `DOCKER_HOST=unix:///tmp/ias-f00-003-r1.nthdzi/absent.sock sh scripts/test.sh integration` · 2 esperado · `no-docker.stderr` |
| PG-05 | PASS · cancelamento e deadline expirado antes de provisionar | `sh scripts/test.sh integration` · 0 · `integration.json` |
| RUN-01 | PASS · JSON Go analisado e argumentos inválidos rejeitados | `unit.json`, `integration.json`, `runner-negatives.log` |
| RUN-02 | PASS · cobertura de 100% em clock e 75% em testutil | `sh scripts/test.sh unit` e `integration` · 0 · logs JSON |
| RUN-03 | PASS · execuções instrumentadas sem race reportada | `sh scripts/test.sh unit` e `integration` · 0 · logs JSON |
| RUN-04 | PASS · runner real propagou falha e evento JSON na fixture externa | `sh scripts/test.sh unit` em `fixture/` · 1 esperado · `run04.stdout` |
| SEC-01 | PASS · diagnósticos por categoria e verificação de logs | `go test -race -json -tags=integration -run '^TestPostgresError$' ./internal/testutil` · 0 · `postgres-error.json` e `validation.log` |
| REG-01 | PASS · qualidade estática e builds reproduzíveis | `sh scripts/quality.sh` · 0 · `quality.log` |
| GIT-01 | PASS · oito caminhos e checkout F00-002 preservado | `git diff --check` · 0 · `inventory.txt`, `checkout-f00-002.txt` |
| BUILD-01 | PASS · build sem tag e sem dependências exclusivas da integração | `go build -o <temporário>/ias ./cmd/ias` e `go list -deps ./cmd/ias` · 0 · `build-deps.txt` |

A fixture externa também verificou raiz incorreta, módulo incorreto,
`TMPDIR` inválido, ferramenta ausente, sinais HUP/INT/TERM e preservação do
status em falha de cleanup. Os testes de sinal e falha de cleanup usam um
substituto controlado para o subprocesso Go. O caso RUN-04 usa Go real.
As evidências identificam a árvore de trabalho por hashes em
`candidate.sha256`. A revisão R2 do Antigravity e a integração foram homologadas pelo
responsável humano. O manifesto confere com o commit de implementação.


## Encerramento

- `PR #3` (histórico)
- Implementação: `f45324047d552ad20829cfe8a6face2dd68d7bc8`.
- Merge commit: `6ca18990fe64184efef216f227be2487663b8189`.
- Evidências: `evidence/F00/IAS-BL-F00-003/<SHA de implementação ou merge>/`.
- Validação pós-merge: unitários e integração PostgreSQL sob race,
  `scripts/quality.sh`, build sem tag, grafo de dependências e integridade
  do pacote de evidências. Todos os comandos aplicáveis retornaram 0.
