# IAS — Revisão Técnica Independente Consolidada do Gate F00 (`R1`)

**Projeto:** Identity and Access Server (IAS)  
**Repositório:** `github.com/luishenriqs/identity-and-access-server`  
**Documento:** `IAS-F00-GATE-REVISAO-INDEPENDENTE-R1.md`  
**Destino futuro no repositório (após gate documental):** `docs/implementation/gates/F00/IAS-F00-GATE-REVISAO-INDEPENDENTE-R1.md`  
**Localização inicial (auditoria somente leitura):** `/mnt/c/Users/developer/Downloads/IAS-F00-GATE-REVISAO-INDEPENDENTE-R1.md`  
**Data da auditoria:** 2026-11-18  
**Papel:** Revisor técnico independente (Antigravity / Gemini)  
**Modo:** Auditoria ampla consolidada da Fase F00 (`IAS-BL-F00-001` a `IAS-BL-F00-004`), estritamente somente leitura no repositório (com reexecuções independentes em clones temporários descartáveis sob `/tmp`).  
**Baseline auditada (`origin/main`):** `ad902872589c95248b043b8957965d2dfdbb54bc`  
**Autoridade de homologação:** Project Owner (`AGENTS.md` §14).

---

## 1. Baseline Git Verificada e Fontes Normativas Consultadas

### 1.1 Estado Real do Repositório e das Worktrees

Inspeção somente leitura executada em `/home/developer/projects/identity-and-access-server`:

| Referência / Worktree | SHA Verificado | Estado Observado |
|---|---|---|
| `origin/main` (`origin/HEAD`) | `ad902872589c95248b043b8957965d2dfdbb54bc` | Merge do PR #5 (encerramento documental e evidências pós-merge da `IAS-BL-F00-004`). |
| Worktree `/tmp/ias-f00-004-postmerge-625759e` | `625759ec5bfbff71b830acd2fd88a12ce71f8a36` | Merge do PR #4 (código da `IAS-BL-F00-004`), detached `HEAD`, limpa. |
| Worktree `/tmp/ias-f00-004-evidence-pipeline` | `f37b6d51079227ec8e7e277400be57522e0ea7bb` | Branch `feat/ias-bl-f00-004-evidence-pipeline`, sincronizada com `origin/feat/ias-bl-f00-004-evidence-pipeline`. |
| Worktree `/tmp/ias-f00-003-postmerge-6ca` | `ffa08c9a15739e1cf81d3d167a967e89485caf8a` | Encerramento pós-merge da `IAS-BL-F00-003`, detached `HEAD`. |
| Worktree primária (`/home/developer/projects/identity-and-access-server`) | `228307f2b142d89fc5790debe5eeb626da49af0a` | Branch `chore/ias-bl-f00-002-static-quality`. Preservada intocada com suas 4 deleções preexistentes (`evidence/F00/IAS-BL-F00-002/9bbfe50e.../*`) e 3 arquivos untracked de planejamento/handoff (`IAS-EX-F00-003-v0.2.0-proposta.md`, `IAS-EX-F00-004-v0.2.0-proposta.md`, `IAS-F00-004-HANDOFF-PRE-DEV-START.md`). |
| Ref local `main` | `849a974767a711f5583f107018052d3f802ac472` | Ponteiro local antigo (pós-F00-002); ancestral de `origin/main`. |

### 1.2 Fontes Normativas e Limitação Física Declarada (`AGENTS.md` §3)

Hierarquia normativa aplicável:

`00-decisoes-canônicas.md` > `01-requisitos-consolidados.md` > especializados (`06`, `09`, `12`, `13`) > `14-backlog-por-fases.md` > `15-plano-mestre-de-implementacao.md` > `README.md` > documento-base histórico.

- **Declaração de disponibilidade física:** Os arquivos normativos externos `00` a `15` (referenciados em sessões do executor sob `/home/developer/projects/IAS-Documents`) não estão presentes no filesystem montado para este ambiente de revisão.
- **Base normativa comprovada no repositório:** A auditoria utilizou diretamente:
  1. Os contratos normativos literais transcritos e homologados pelo responsável humano nos planos executivos versionados/presentes no repositório: `docs/implementation/tasks/IAS-EX-F00-002-plano-executivo-v0.3-proposta.md` (`v0.3.0`, homologado), `docs/implementation/tasks/IAS-EX-F00-003-v0.2.0-proposta.md` (`v0.2.0`, homologado), `docs/implementation/tasks/IAS-EX-F00-004-v0.2.0-proposta.md` (`v0.2.0`, homologado) e `docs/implementation/tasks/IAS-F00-004-HANDOFF-PRE-DEV-START.md` (referenciando `00` v4.4.0, `01` v2.6.0-proposta aprovada, `06` v1.3.1-proposta aprovada, `09` v1.2.0-proposta aprovada, `12` v0.3.2-proposta aprovada, `13` v1.0.0 aprovada, `14` v0.2.4 aprovada e `15` v1.0.0 aprovada);
  2. Os documentos preliminares da auditoria do Gate F00 em `/mnt/c/Users/developer/Downloads/IAS-F00-GATE-AUDITORIA-CONSOLIDADA-v0.1.md` e `IAS-F00-GATE-PROMPT-ANTIGRAVITY-R1.md` (tratados como insumo de trabalho, nunca como substitutos de prova Git/executável);
  3. Os arquivos normativos e operacionais na árvore `origin/main` (`ad902872589c95248b043b8957965d2dfdbb54bc`): `AGENTS.md`, `README.md`, `docs/implementation/STATUS.md` e os cartões `docs/implementation/tasks/IAS-BL-F00-001.md`, `IAS-BL-F00-003.md`, `IAS-BL-F00-004.md` e `IAS-EX-F00-002-PR-GATE.md`.

---

## 2. Matriz de Rastreabilidade Completa da Fase F00 (`IAS-BL-F00-001` a `004`)

Todos os commits abaixo tiveram sua ancestralidade em relação a `origin/main` (`ad902872589c95248b043b8957965d2dfdbb54bc`) comprovada por execução direta de `git merge-base --is-ancestor <sha> origin/main` (retorno `0` em todos):

| ID da Tarefa | Estado em `origin/main:STATUS.md` | Branch de Origem | Commit(s) de Implementação / Fechamento | PR(s) e Commit(s) de Merge em `origin/main` | Diretórios de Evidências Versionados em `origin/main` | Integridade Criptográfica Verificada pelo Revisor |
|---|---|---|---|---|---|---|
| **`IAS-BL-F00-001`**<br>Inicializar módulo Go e estrutura mínima | `done` | `chore/ias-bl-f00-001-initialize-go-module` | Impl: `42b392839a64b7810bea3a766d3468d703c1b06f`<br>Docs: `21b2a7b...`, `b63170d...`, `36f89d2...` | **PR #1** → Merge `12251200710640b7e5fab742ce2199d4d1d0c1f7` | `docs/implementation/tasks/IAS-BL-F00-001.md` (evidências suplementares registradas no PR #1, conforme plano da tarefa) | `go.mod` e `cmd/ias/main.go` presentes e íntegros na árvore final. |
| **`IAS-BL-F00-002`**<br>Configurar qualidade estática | `done` | `chore/ias-bl-f00-002-static-quality` | Impl: `9bbfe50779d6ed8a9045e52371bb964fa6e03830`<br>Reviews: `228307f2b142d89fc5790debe5eeb626da49af0a`<br>Pós-merge: `cd33723...`, `849a974767a711f5583f107018052d3f802ac472` | **PR #2** → Merge `7ba1850ac10c0839d03e846151b583d7065e94bc` | `evidence/F00/IAS-BL-F00-002/9bbfe50e0c2f855230bfa1ddfcce04e8b26a67c1/`<br>`evidence/F00/IAS-BL-F00-002/7ba1850ac10c0839d03e846151b583d7065e94bc/`<br>`evidence/F00/IAS-BL-F00-002/independent-reviews/` | Logs positivos, negativos (14/14), suíte de segurança (`SEC-01`..`06`) e transcrições de revisão presentes e íntegros. |
| **`IAS-BL-F00-003`**<br>Estruturar harness de testes | `done` | `test/ias-bl-f00-003-test-harness` | Impl: `f45324047d552ad20829cfe8a6face2dd68d7bc8`<br>Evidências R2: `a312eb1...`<br>Pós-merge: `ffa08c9a15739e1cf81d3d167a967e89485caf8a` | **PR #3** → Merge `6ca18990fe64184efef216f227be2487663b8189` | `evidence/F00/IAS-BL-F00-003/f45324047d552ad20829cfe8a6face2dd68d7bc8/`<br>`evidence/F00/IAS-BL-F00-003/6ca18990fe64184efef216f227be2487663b8189/` | `sha256sum --strict --check SHA256SUMS` → **PASS (`exit 0`)** em ambos os diretórios (`f4532404...` e `6ca18990...`). |
| **`IAS-BL-F00-004`**<br>Preparar esteira de evidências | `done` | `feat/ias-bl-f00-004-evidence-pipeline` | Impl: `8761b047a33fd135582aa352cad8db8f5a7d3578`<br>Pós-merge: `f37b6d51079227ec8e7e277400be57522e0ea7bb` | **PR #4** → Merge `625759ec5bfbff71b830acd2fd88a12ce71f8a36`<br>**PR #5** → Merge `ad902872589c95248b043b8957965d2dfdbb54bc` | `evidence/F00/IAS-BL-F00-004/ffa08c9a15739e1cf81d3d167a967e89485caf8a/` (54 hashes B2)<br>`evidence/F00/IAS-BL-F00-004/625759ec5bfbff71b830acd2fd88a12ce71f8a36/` (24 hashes pós-merge) | `sha256sum --strict --check SHA256SUMS` → **PASS (`exit 0`)** nos 54 arquivos pré-merge, nos 24 arquivos pós-merge e nos 5 pacotes internos (`all/`, `unit/`, `integration/`, `default-unit/`). |

### 2.1 Verificação de Identidade de Código entre `625759ec...` (PR #4) e `ad902872...` (PR #5 — Fechamento `F00-GATE-AUD-01`)

Para responder à questão `F00-GATE-AUD-01` do relatório preliminar, o revisor executou:
- `git diff --stat 625759ec5bfbff71b830acd2fd88a12ce71f8a36 ad902872589c95248b043b8957965d2dfdbb54bc`: confirmou que **100% dos 27 arquivos alterados no PR #5** são exclusivamente documentais/evidências (`docs/implementation/STATUS.md`, `docs/implementation/tasks/IAS-BL-F00-004.md` e os 25 novos arquivos em `evidence/F00/IAS-BL-F00-004/625759ec5bfbff71b830acd2fd88a12ce71f8a36/`).
- `git diff 625759ec5bfbff71b830acd2fd88a12ce71f8a36 ad902872589c95248b043b8957965d2dfdbb54bc -- .gitignore go.mod go.sum cmd/ internal/ scripts/`: **saída vazia (`exit 0`, zero bytes de diferença)**.
- Adicionalmente, o revisor reexecutou os verificadores, builds, testes unitários e a suíte de contraprovas da esteira diretamente sobre um clone descartável de `ad902872589c95248b043b8957965d2dfdbb54bc` (Seção 5). **Fica encerrada com prova criptográfica e executável a pendência `F00-GATE-AUD-01`.**

---

## 3. Matriz dos Cinco Predicados do Gate F00 (`14-backlog-por-fases.md` §5.7)

Predicado normativo composto de `14 §5.7`:

```text
estrutura Go compilável
AND qualidade estática configurada (QG-01 tooling)
AND harness de testes operacional com suporte a testcontainers
AND esteira de evidências preparada
AND nenhuma regra funcional inventada
```

| # | Predicado Normativo (`14 §5.7`) | Classificação | Evidência Direta (Caminho / Commit / Reexecução Independente) |
|---|---|---|---|
| **1** | **Estrutura Go compilável** | **CONFIRMADO** | `origin/main:go.mod` declara `module github.com/luishenriqs/identity-and-access-server` e `go 1.27.3`. `origin/main:cmd/ias/main.go` contém exclusivamente `package main` e `func main() {}`. Reexecução independente no SHA final `ad902872589c95248b043b8957965d2dfdbb54bc` de dois builds (`go build -trimpath -buildvcs=false -o b1 ./cmd/ias` e `b2`) concluiu com `exit 0` e produziu o mesmo digest SHA-256 `ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992` registrado desde a F00-002. |
| **2** | **Qualidade estática configurada (`QG-01` tooling)** | **CONFIRMADO** | `origin/main:scripts/quality.sh` (257 linhas, POSIX `sh`) orquestra `PREFLIGHT` (Go 1.27.3, raiz, `go.mod`, instalação isolada em temporário de `honnef.co/go/tools/cmd/staticcheck@v0.8.2` = `staticcheck 2026.2.2 (0.8.2)`), `FMT` (`gofmt -s -l .`), `VET` (`go vet ./...`), `STATICCHECK` (`staticcheck ./...`), `BUILD-1`, `BUILD-2` e comparação `SHA256`, com códigos determinísticos `0` e `2..7`. Reexecução independente no SHA final `ad902872...` confirmou `sh -n`, `dash -n`, `gofmt -s -l .` (vazio), `go vet ./...` (`exit 0`) e builds reproduzíveis (`ed0ea381...`), além do log pós-merge `evidence/F00/IAS-BL-F00-004/625759ec.../validation/quality.log` (`QUALITY: PASS`, `exit 0`). |
| **3** | **Harness de testes operacional com suporte a Testcontainers** | **CONFIRMADO** | `origin/main:scripts/test.sh` (152 linhas, POSIX `sh`) executa `go test -race -json -coverprofile="$tmp/coverage.out" [-tags=integration] ./...` com Go 1.27.3, `CGO_ENABLED=1` e sonda prévia do Docker Engine (`timeout 15 docker info`) no modo `integration`. `origin/main:internal/clock/clock.go` e `clock_test.go` implementam `Clock`, `RealClock` e `FakeClock` thread-safe em UTC com testes `table-driven` e de concorrência sob `-race`. `origin/main:internal/testutil/postgres.go` e `postgres_test.go` (isolados por `//go:build integration`) provisionam `postgres:16-alpine` real via `testcontainers-go v0.45.0` e `pgx/v5 v5.13.0`, validam `SELECT 1`, isolamento entre containers, teardown forçado por ID (`TestPostgresTeardown`), cancelamento/timeout de contexto (`TestPostgresCanceled`) e sanitização categorizada de erros (`TestPostgresError`). |
| **4** | **Esteira de evidências preparada** | **CONFIRMADO** | `origin/main:scripts/evidence.sh` (1121 linhas) e `scripts/evidence_test.sh` (439 linhas) implementam `sh scripts/evidence.sh unit\|integration\|all [output_directory]`, consumindo `scripts/test.sh` via `IAS_TEST_COVERPROFILE` opt-in sem duplicar `go test`. Produz e valida os 4 artefatos Go aplicáveis (`test-results.json`, `coverage.out`, `coverage.html`, `race-report.txt`), `manifest.json` (schema v1) e `SHA256SUMS`, com redação estruturada de JSONL/HTML/texto, scanner independente pós-redação (`SEG-06`), tripla verificação de fingerprint Git, promoção atômica (`mv -n -T`) e declaração fundamentada de `not_applicable` (`producer_required: false`, `target_phase: "F11"`) para `openapi-validation.log` e `load-test-summary.json`. Reexecutado independentemente no SHA `ad902872...` (`scripts/evidence_test.sh` e `scripts/evidence.sh unit` com `dirty_worktree: false`, `exit 0`). |
| **5** | **Nenhuma regra funcional inventada** | **CONFIRMADO** | Inspeção integral da árvore e de todos os arquivos de código/scripts em `origin/main` (`ad902872...`): os únicos arquivos `.go` no repositório são `cmd/ias/main.go` (3 linhas, `func main() {}`), `internal/clock/clock.go` (46 linhas), `internal/clock/clock_test.go` (53 linhas), `internal/testutil/postgres.go` (135 linhas, `//go:build integration`) e `internal/testutil/postgres_test.go` (146 linhas, `//go:build integration`). `go list -deps ./cmd/ias` comprova que o binário de produção depende apenas de `runtime` (zero `net/http`, zero `pgx`, zero `testcontainers`, zero SQL/migrations, zero JWT/crypto/sessão/autenticação/autorização). |

---

## 4. Avaliação de Testes Mínimos da Fase (`14 §5.5`), DoD Aplicável (`14 §21`) e Gates (`15 §3.2` / `§13.1`)

### 4.1 Testes Mínimos da Fase F00 (`14 §5.5`)

| Exigência de `14 §5.5` | Comprovação no SHA Final (`ad902872589c95248b043b8957965d2dfdbb54bc`) | Status |
|---|---|---|
| Compilação limpa do módulo e do binário | `go vet ./...` (`exit 0`), `staticcheck ./...` (`exit 0`), dois builds reproduzíveis de `./cmd/ias` com SHA-256 idêntico `ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992`. | **ATENDIDO** |
| Smoke do harness de testes unitários e detector `-race` | `sh scripts/test.sh unit` e `sh scripts/evidence.sh unit` executados sob `-race -json -coverprofile`, cobrindo 100% de `internal/clock` (`TestFakeClock`, `TestFakeClockConcurrent`, `TestRealClockUTC`), zero data races. | **ATENDIDO** |
| Inicialização e destruição isolada de PostgreSQL real | `sh scripts/test.sh integration` e `sh scripts/evidence.sh all` no commit de merge `625759ec...` (`evidence/F00/IAS-BL-F00-004/625759ec5bfbff71b830acd2fd88a12ce71f8a36/all/race-report.txt`): `TestPostgresSmoke` provisiona dois containers `postgres:16-alpine` (`sha256:81e77a4833487b8132fe4b00bedd39dc3f74b8641e387f19312a48f7de218c2e`) independentes, executa `SELECT 1` e confirma remoção por ID (`docker ps -aq --filter id=...`); `TestPostgresTeardown` força falha em subprocesso e comprova remoção do container pelo `t.Cleanup`. | **ATENDIDO** |
| Geração de relatórios estruturados de evidências | Pacote `all` pós-merge (`625759ec...`) e execução independente `unit` no SHA `ad902872...` geram `test-results.json` (JSONL válido e fechado por pacote), `coverage.out` (`mode: atomic`), `coverage.html`, `race-report.txt`, `manifest.json` e `SHA256SUMS` verificados. | **ATENDIDO** |

### 4.2 Definition of Done Aplicável (`14 §21` e `15 §3.2` / `§13.1`)

- **Escopo e cartões executivos:** Todas as 4 tarefas (`F00-001` a `F00-004`) tiveram planos/cartões revisados adversarialmente, homologados pelo responsável humano, implementados dentro do change budget, validados positivamente e negativamente, revisados de forma independente, integrados via Pull Requests (#1 a #5) e validados pós-merge.
- **Não exigibilidade de componentes de fases futuras (`F01+`):** Em conformidade com `14 §21`, itens de DoD relativos a migrations SQL, tabelas de domínio (`authorization_coordination`), endpoints HTTP/OpenAPI, logs de auditoria de negócio, métricas Prometheus ou ensaios de carga (`k6`) **não são aplicáveis à F00** e foram corretamente mantidos fora da implementação (evitando invenção de regras funcionais).

---

## 5. Validações Executadas Pessoalmente pelo Revisor vs. Evidências Examinadas

### 5.1 Comandos Executados Pessoalmente pelo Revisor no SHA Final `ad902872589c95248b043b8957965d2dfdbb54bc`

Todas as execuções abaixo foram realizadas pelo revisor em clones descartáveis sob `/tmp` (removidos ao final), sem tocar na working tree primária nem nas worktrees existentes:

| # | Verificação Independente | Comando Executado | Código de Saída | Resultado Observado |
|---|---|---|---|---|
| 1 | Ancestralidade de todos os commits e merges da F00 | `git merge-base --is-ancestor <sha> origin/main` para `42b3928`, `1225120`, `9bbfe50`, `7ba1850`, `f453240`, `6ca1899`, `ffa08c9`, `8761b04`, `625759e`, `f37b6d5`, `ad90287` | `0` (todos) | Todos os 11 marcos pertencem à linhagem de `origin/main`. |
| 2 | Ausência de diff de código entre `625759ec` (PR #4) e `ad902872` (PR #5) | `git diff 625759ec... ad902872... -- .gitignore go.mod go.sum cmd/ internal/ scripts/` | `0` | Saída vazia (zero bytes alterados em código/scripts/config). |
| 3 | Verificação criptográfica de todos os `SHA256SUMS` versionados | `sha256sum --strict --check SHA256SUMS` em `F00-003/f453240...`, `F00-003/6ca1899...`, `F00-004/ffa08c9...` (54 hashes), `F00-004/625759e...` (24 hashes + 13 internos de `all/`) | `0` (todos) | 100% dos arquivos de evidência versionados na F00 conferem byte a byte com seus manifestos e `SHA256SUMS`. |
| 4 | Validação sintática POSIX estrita de todos os scripts | `sh -n` e `dash -n` sobre `scripts/quality.sh`, `scripts/test.sh`, `scripts/evidence.sh` e `scripts/evidence_test.sh` | `0` | Zero erros ou extensões não-POSIX. |
| 5 | Formatação e análise estática Go | `test -z "$(gofmt -s -l .)"` e `go vet ./...` | `0` | Zero divergências de formatação; zero alertas do `go vet`. |
| 6 | Duplo build reproduzível de `./cmd/ias` | `GOFLAGS= go build -trimpath -buildvcs=false -o b1 ./cmd/ias` (e `b2`) + `sha256sum b1 b2` | `0` | Ambos os binários geraram `ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992`. |
| 7 | Isolamento do grafo de dependências do binário de produção | `go list -deps ./cmd/ias` + `! grep -E "testcontainers\|pgx"` | `0` | O binário de produção não importa `testcontainers-go`, `pgx` nem pacotes de teste. |
| 8 | Execução real do harness `scripts/test.sh unit` (com e sem `IAS_TEST_COVERPROFILE`) | `sh scripts/test.sh unit` | `0` | 44 eventos JSONL válidos emitidos na stdout; `clock` 100% coberto sob `-race`; diretório temporário limpo. |
| 9 | Execução completa da suíte de contraprovas `scripts/evidence_test.sh` sobre `ad902872...` | `sh scripts/evidence_test.sh` (em clone descartável de `ad902872...` com ajuste de `overflowuid 65534` do sandbox `bwrap` para `/tmp`) | `0` | Todos os cenários negativos e contraprovas (`EVD-03` a `EVD-14`, incluindo `EVD-13` movendo `HEAD` de `ad902872...` para `625759ec...` com `git=invalid` e `exit 4`) aprovados. |
| 10 | Execução completa da esteira `scripts/evidence.sh unit` sobre `ad902872...` limpo | `sh scripts/evidence.sh unit <destino>` + `sha256sum --strict --check SHA256SUMS` | `0` | Pacote completo publicado com `commit_sha: "ad902872589c95248b043b8957965d2dfdbb54bc"`, `dirty_worktree: false`, `overall_result: "passed"` e `SHA256SUMS` validado (`OK` nos 5 arquivos). |

### 5.2 Evidências Examinadas (Não Reexecutadas ao Vivo por Limitação de Rede/Docker do Sandbox do Revisor)

Como o ambiente sandbox (`bwrap`) do revisor opera sem acesso à rede externa e sem acesso ao socket do Docker Desktop (`/var/run/docker.sock`), os dois fluxos abaixo não puderam ser reexecutados ao vivo pelo revisor e foram auditados a partir dos artefatos criptograficamente assinados e versionados em `origin/main`:
1. **Download efêmero de `staticcheck@v0.8.2` dentro de `sh scripts/quality.sh`:** auditado via `evidence/F00/IAS-BL-F00-002/7ba1850.../quality-positive.log`, `evidence/F00/IAS-BL-F00-003/6ca1899.../quality.log` e `evidence/F00/IAS-BL-F00-004/625759e.../validation/quality.log` (e validado em modo offline na F00-002 com o harness de 14 testes negativos).
2. **Suíte `integration` / `all` com provisionamento de containers `postgres:16-alpine` via Docker Desktop:** auditada via `evidence/F00/IAS-BL-F00-003/6ca1899.../integration.json` e `evidence/F00/IAS-BL-F00-004/625759e.../all/` (`manifest.json`, `test-results.json`, `coverage.out`, `coverage.html`, `race-report.txt` e `SHA256SUMS`), que comprovam a execução real no commit de merge `625759ec5bfbff71b830acd2fd88a12ce71f8a36` (cuja árvore de código é 100% idêntica a `ad902872589c95248b043b8957965d2dfdbb54bc`).

---

## 6. Análise das Contraprovas e Pendências Transversais

### 6.1 Ausência de GitHub Actions (`.github/workflows`) e de Proteção Técnica da Branch `main` (`F00-GATE-AUD-02`)

- **Fato observado:** Não existe diretório `.github/` em `origin/main` e a proteção técnica de branch na `main` está desabilitada no GitHub (repositório privado sob plano GitHub Free, conforme registrado em `AGENTS.md` §8 e `STATUS.md` §§2–3).
- **Confronto com `14 §5.7`, `15 §15` (`IAS-15-A-01`, `IAS-15-A-02`) e `AGENTS.md` §8:**
  1. A redação literal do Gate F00 em `14 §5.7` exige: *"estrutura Go compilável AND qualidade estática configurada (QG-01 tooling) AND harness de testes operacional com suporte a testcontainers AND esteira de evidências preparada AND nenhuma regra funcional inventada"*. Nenhum dos cinco predicados exige workflow de fornecedor CI remoto ativo na F00.
  2. Os planos homologados da F00-002 (`§5.1`, `§8.2`), F00-003 (`§3`) e F00-004 (`§1`, `§2`, `§6`) proibiram expressamente criar `.github/workflows` enquanto a premissa operacional `IAS-15-A-02` (seleção de plataforma/runner de CI) permanecer como decisão futura, optando deliberadamente por scripts POSIX neutros de fornecedor (`scripts/quality.sh`, `scripts/test.sh`, `scripts/evidence.sh`) prontos para serem invocados por qualquer runner futuro.
  3. `AGENTS.md` §8 (norma operacional vigente aprovada para o repositório) estabelece explicitamente: *"O repositório é privado e utiliza GitHub Free. A proteção técnica obrigatória da branch main não está habilitada. O controle de integração é processual."*
- **Conclusão:** A ausência de GitHub Actions e de branch protection técnica **não constitui violação nem bloqueio técnico do Gate F00**, mas sim uma condição operacional conhecida e governada por `AGENTS.md` §8 e pelas premissas `IAS-15-A-01`/`IAS-15-A-02` de `15 §15`. Nenhuma execução de CI remoto foi falsamente declarada como `PASS`.

### 6.2 Tratamento de `openapi-validation.log` e `load-test-summary.json` (`F00-GATE-AUD-03`)

- **Verificação:** Nenhum arquivo `openapi-validation.log` ou `load-test-summary.json` fictício foi criado nos pacotes de evidência. Nos manifestos (`manifest.json`), ambos constam em `optional_producers` com `producer_required: false`, `status: "not_applicable"`, `reason` explícita e `target_phase: "F11"`.
- **Contraprova de falha fechada (`EVD-08`):** A função `producerStatus` / `optionalExit` em `scripts/evidence.sh` (linhas 156–185), reexecutada pelo revisor via `TestRequiredProducer`, garante que assim que `producer_required` passar a `true` na fase correspondente, qualquer não execução (`not_run`), formato inválido (`invalid`) ou falha (`failed`) retornará código não zero (`4` ou `3`) e impedirá `overall_result: "passed"`.

### 6.3 Ausência de Segredos e Conformidade com `09`, `12` e `13 SEG-06`

- O scanner `inspect()` e a suíte `TestIndependentScan` / `EVD-09` foram reexecutados pelo revisor com `exit 0`.
- Na inspeção dos artefatos versionados em `evidence/F00/IAS-BL-F00-004/625759ec5bfbff71b830acd2fd88a12ce71f8a36/all/coverage.html` (linha 179), confirma-se que até mesmo a senha sintética `synthetic-test-password` do código-fonte de `internal/testutil/postgres.go` foi automaticamente redigida para `[REDACTED]`. Nenhum segredo, token, chave privada, DSN com credencial ou dump de variáveis de ambiente consta nos artefatos versionados da F00.

### 6.4 Avaliação das Ressalvas Não Bloqueantes Anteriores

- **`F00-002-REV-001` (`scripts/quality.sh` requer rede para baixar `staticcheck@v0.8.2` em `GOMODCACHE` efêmero)** e **`IAS-F00-004-IMPL-REV-001` (`scripts/evidence.sh` rejeita `/tmp` em sandboxes de user-namespace onde `/` é `uid=1000` e `/tmp` é `overflowuid 65534`)**: ambas foram aceitas pelo responsável humano nas respectivas tarefas como comportamentos de defesa em profundidade que não afetam o ambiente homologado WSL2 Ubuntu 22.04. Permanecem registradas como observações `MINOR` de higiene/portabilidade, sem impacto nos cinco predicados do Gate F00.

---

## 7. Achados da Auditoria Consolidada do Gate F00

Não foram identificados achados de severidade **`BLOCKER`** ou **`MAJOR`**.

Registra-se apenas **1 achado `MINOR` (higiene operacional local, fora de `origin/main`)** para conhecimento do coordenador e do responsável humano antes do início da F01:

### `IAS-F00-GATE-REV-001` — Desalinhamento entre a working tree primária local (`chore/ias-bl-f00-002-static-quality`), a ref local `main` e `origin/main`, além de worktrees temporárias remanescentes em `/tmp`

- **Severidade:** **MINOR** (Não bloqueante — Higiene operacional local pós-homologação)
- **Fonte / Evidência:**
  - `git worktree list` e `git status --short --branch` em `/home/developer/projects/identity-and-access-server`:
    - A working tree primária continua na branch `chore/ias-bl-f00-002-static-quality` (`HEAD` `228307f2b142d89fc5790debe5eeb626da49af0a`) com 4 deleções não commitadas e 3 arquivos untracked de planejamento.
    - A ref local `main` aponta para `849a974767a711f5583f107018052d3f802ac472` (pós-F00-002), enquanto `origin/main` está em `ad902872589c95248b043b8957965d2dfdbb54bc` (pós-F00-004).
    - Existem 6 worktrees adicionais listadas em `/tmp` (`/tmp/ias-f00-002-main` [prunable], `/tmp/ias-f00-002-postmerge-7ba` [prunable], `/tmp/ias-f00-003-harness`, `/tmp/ias-f00-003-postmerge-6ca`, `/tmp/ias-f00-004-evidence-pipeline`, `/tmp/ias-f00-004-postmerge-625759e`).
- **Impacto:** Nenhum impacto sobre `origin/main` (`ad902872589c95248b043b8957965d2dfdbb54bc`) nem sobre a validade técnica das entregas da F00. Contudo, manter a working tree primária estacionada em uma branch antiga da F00-002 e a ref local `main` defasada exige que toda nova tarefa continue operando exclusivamente via novas worktrees em `/tmp` a partir de `origin/main`, sob risco de erro operacional caso alguém consulte a working tree primária presumindo que ela reflete o estado atual da `main`.
- **Correção mínima recomendada (após homologação do Gate F00 e mediante autorização humana específica):** Em ato administrativo próprio pós-Gate F00, decidir sobre a limpeza das worktrees temporárias de `/tmp` já encerradas (`git worktree prune` / remoção controlada das worktrees de tarefas `done`), arquivamento/descarte das 4 deleções locais obsoletas na branch da F00-002 e sincronização da working tree primária e da ref local `main` com `origin/main`.
- **Risco residual:** Baixo, desde que o preflight obrigatório de cada tarefa continue verificando `origin/main` explicitamente.

---

## 8. Veredito de Suficiência Técnica para o Gate F00

### Veredito: **APTO PARA HOMOLOGAÇÃO DO GATE F00**

**Justificativa:**
1. As quatro tarefas da Fase F00 (`IAS-BL-F00-001`, `IAS-BL-F00-002`, `IAS-BL-F00-003` e `IAS-BL-F00-004`) encontram-se formalmente concluídas (`done`), integradas à branch `origin/main` no commit `ad902872589c95248b043b8957965d2dfdbb54bc` (via PRs #1, #2, #3, #4 e #5), com ancestralidade Git, escopo e integridade criptográfica (`SHA256SUMS`) integralmente comprovados de forma independente.
2. Os **cinco predicados obrigatórios de `14-backlog-por-fases.md` §5.7** (*estrutura Go compilável*, *qualidade estática configurada QG-01*, *harness de testes operacional com Testcontainers*, *esteira de evidências preparada* e *nenhuma regra funcional inventada*), bem como os testes mínimos de `14 §5.5` e o DoD aplicável de `14 §21`, foram **CONFIRMADOS** sem nenhuma pendência `BLOCKER` ou `MAJOR`.
3. A diferença entre o commit de validação executável pós-merge da F00-004 (`625759ec5bfbff71b830acd2fd88a12ce71f8a36`) e o commit de fechamento da fase (`ad902872589c95248b043b8957965d2dfdbb54bc`) foi comprovada como sendo exclusivamente documental e de arquivamento de evidências (zero bytes de diferença em código, scripts ou configurações), e as validações executáveis independentes rodadas diretamente sobre `ad902872589c95248b043b8957965d2dfdbb54bc` passaram com código de saída `0`.

Encaminha-se este parecer ao coordenador (GPT) para triagem final e submissão à deliberação exclusiva de homologação do **Gate F00** pelo responsável humano, **Project Owner**.
