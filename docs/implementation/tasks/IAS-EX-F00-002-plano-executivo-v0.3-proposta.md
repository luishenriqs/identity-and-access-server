# IAS — Plano Executivo `IAS-EX-F00-002`

**Item normativo:** `IAS-BL-F00-002 — Configurar qualidade estática`
**Fase:** F00 — Fundação de engenharia
**Versão homologada:** `0.3.0`
**Estado do plano:** HOMOLOGADO para `IAS-BL-F00-002`; não é autorização para implementar
**Estado operacional consultado:** `planned` em `docs/implementation/STATUS.md` (referência datada de 2026-11-02)
**Baseline Git diretamente inspecionada:** branch `main`, HEAD `36f89d2f3ecd8b66268b566fd95bcab73cb5a6f1`; ver §2.1
**Autoridade:** hierarquia documental IAS; nenhuma escolha operacional deste plano altera requisito ou decisão normativa.

## 0. Histórico e classificação de autoridade

| Versão | Estado | Registro |
|---|---|---|
| `0.1.0-proposta` | Superada | Proposta anterior revisada adversarialmente; parecer recebido: **REPROVADO — CORREÇÕES OBRIGATÓRIAS**. |
| `0.2.0-proposta` | Proposta superada | Reestruturação integral após REV-001 a REV-008; a segunda revisão confirmou a correção estrutural e apontou REV2-001 a REV2-003 como obrigatórios e REV2-004 como melhoria. |
| `0.3.0` | Homologado | Após revisão adversarial regressiva final do Gemini com veredito **APROVADO**; 12 achados anteriores corrigidos, nenhum novo achado. Plano aprovado expressamente pelo responsável humano. Registro efetuado em 2026-11-16; a comunicação não informa a data original da deliberação nem identificador/link próprio do parecer. |

### 0.1 Registro de homologação

- **Artefato:** `IAS-EX-F00-002 — Configurar qualidade estática`.
- **Versão homologada:** `0.3.0`.
- **Revisão independente:** Gemini — **APROVADO**; revisão regressiva final informou 12 achados anteriores corrigidos e nenhum achado novo.
- **Decisão humana:** plano executivo aprovado expressamente por Project Owner, conforme comunicação recebida nesta conversa. Registro documental: 2026-11-16 (data local); data original da decisão não informada.
- **Referência disponível:** comunicação de homologação do responsável nesta conversa. ID, URL ou artefato separado do parecer Gemini não foram fornecidos.
- **Escopo aprovado:** exclusivamente `IAS-BL-F00-002`, conforme inventário de arquivos, comandos, critérios de aceite, testes, rollback e restrições deste documento.
- **Tool de análise:** a proposta `honnef.co/go/tools@v0.8.2` (`staticcheck 2026.2.2`) está incluída na aprovação, conforme evidências técnicas da §7.
- **Ressalva operacional:** execução futura deverá apontar `GOCACHE` e `XDG_CACHE_HOME` para diretórios graváveis; a verificação anterior encontrou o HOME somente leitura e passou ao usar caches temporários.
- **Gates:** esta homologação não concede `DEV-START`, não marca a tarefa como implementada e não satisfaz `PR-GATE` ou o gate F00. `TASK-READY` permanece pendente da designação formal de executor, exigida por `AGENTS.md` §7 e pelo registro operacional.

Classificações usadas:

- **[N] Normativo:** requisito ou consequência de documento normativo aprovado, citados no local aplicável.
- **[P] Proposta executiva:** escolha operacional concreta homologada para este escopo; não é decisão canônica e sua execução continua condicionada aos gates formais.
- **[A] Pendente:** decisão/evidência humana ou operacional ainda não registrada. Não será tratada como aprovada.
- **[B] Bloqueio:** impede a implementação afetada até resolução documentada.

Se [P] conflitar com [N], prevalece [N] e a atividade afetada fica bloqueada para deliberação humana.

## 1. Objetivo, escopo e exclusões

### 1.1 Objetivo

Preparar, após os gates formais e a aprovação deste plano/cartão, automação local e neutra de fornecedor que verifique:

1. `gofmt -s -l .`, falhando se a saída listar qualquer arquivo;
2. `go vet ./...`, retornando o código de etapa `4` em falha e registrando o exit code original;
3. `staticcheck ./...`, retornando o código de etapa `5` em falha e registrando o exit code original;
4. build do executável com parâmetros controlados e comparação SHA-256 de duas execuções equivalentes.

**[N]** O escopo deriva de `14 §5.4`, em compatibilidade com QG-01 de `13`, e `15 §13.1`. As ferramentas devem ser executadas de fato antes que seus resultados sejam declarados validados.

### 1.2 Limites

Não implementar autenticação, autorização, persistência, endpoint, contrato HTTP, regra de domínio, migration ou mudança arquitetural. Não alterar dependências funcionais ou a toolchain global. Não configurar CI/CD de fornecedor nesta tarefa. Não executar `go test`, `-race`, cobertura, harness PostgreSQL ou relatórios estruturados como entregáveis: pertencem a `F00-003`/`F00-004`, salvo validação de regressão já aprovada em escopo posterior.

F00-002 não satisfaz isoladamente o Gate F00, não conclui a fase e não autoriza F00-003, F00-004 ou F01.

## 2. Baseline real e fatos a reconfirmar

### 2.1 Baseline diretamente verificada nesta elaboração

Inspeção somente de leitura no checkout `/home/developer/projects/identity-and-access-server`, em 2026-11-16:

| Item | Fato observado | Evidência/comando |
|---|---|---|
| Diretório | `/home/developer/projects/identity-and-access-server` | `pwd` |
| Branch | `main` | `git branch --show-current` |
| HEAD | `36f89d2f3ecd8b66268b566fd95bcab73cb5a6f1` | `git rev-parse HEAD`; `git log -1` |
| Working tree antes desta elaboração | Três entradas não rastreadas: plano v0.1, seu `:Zone.Identifier` e plano v0.2; sem alterações rastreadas reportadas | `git status --short` |
| Arquivos de produto rastreados | `.gitignore`, `AGENTS.md`, `README.md`, `cmd/ias/main.go`, `docs/implementation/STATUS.md`, `docs/implementation/tasks/IAS-BL-F00-001.md`, `go.mod` | `git ls-files` |
| Estrutura presente relevante | `cmd/ias/main.go`; `docs/implementation/{STATUS.md,tasks/}`; sem `scripts/` | `find . -maxdepth 3 -type f` (excluídos metadados internos `.git`) |
| Módulo | `github.com/luishenriqs/identity-and-access-server`; diretiva `go 1.27.3`; sem `require`; SHA-256 `a8b39cf0f97c98239313698760decd3084c1f7b73179219d68a78b4a7c26b8e9` | leitura e `sha256sum go.mod` |
| Go | `go1.27.3 linux/amd64`; `CGO_ENABLED=1`, `GOTOOLCHAIN=auto` | `go version`; `go env GOVERSION GOOS GOARCH CGO_ENABLED GOTOOLCHAIN` |
| `staticcheck` | Não encontrado no PATH; a chamada `staticcheck -version` falhou com `command not found` | `command -v staticcheck`; `staticcheck -version` |
| Automação existente | Não encontrados Makefile, workflows, scripts de qualidade, `go.work` ou configuração de ferramenta nos arquivos inventariados | inventário de arquivos e `git ls-files` |
| `.gitignore` | Ignora extensões binárias comuns (`*.exe`, `*.dll`, `*.so`, `*.dylib`), `.test`, relatórios de cobertura e `go.work`; não define diretório genérico de build | leitura do arquivo |

Os planos v0.1 e v0.2 e o `Zone.Identifier` preexistente foram preservados sem edição. Esta v0.3 é o único novo arquivo desta missão.

### 2.2 Histórico documentado, sem equivalência a autorização atual

`docs/implementation/STATUS.md` registra F00-001 como `done`, PR #1, commit de implementação `42b392839a64b7810bea3a766d3468d703c1b06f`, merge `12251200710640b7e5fab742ce2199d4d1d0c1f7`, e F00-002 como `planned`. O cartão `IAS-BL-F00-001.md` registra validação local em Go 1.27.3, incluindo `gofmt -l .`, `go vet ./...` e `go build ./...`; suas evidências suplementares foram reportadas no PR #1 e não há diretório versionado de evidências confirmado.

Esses dados são **histórico documentado**, não reexecução nesta elaboração. O HEAD atual coincide com o commit do registro operacional de 2026-11-02, não com o merge de F00-001 conforme descrito no STATUS; o cartão registra a ancestralidade após sincronização naquela ocasião, mas essa ancestralidade não foi revalidada aqui. Não se presume falha ou inconsistência: o executor reconfirmará o vínculo e a baseline na entrada.

### 2.3 Reconfirmação obrigatória antes da execução

O executor repetirá `pwd`, branch, HEAD, `git status --short`, inventário de arquivos, `go version`, `go env`, presença/versão/compatibilidade de `staticcheck`, e conferência da relação do commit de F00-001 com a branch-base. Preservará modificações alheias e atualizará a lista de arquivos autorizados no cartão. Divergência que afete escopo, toolchain ou integridade é bloqueio até registro e decisão apropriada. Nenhum estado operacional concede automaticamente autorização para executar F00-002.

## 3. Fontes normativas, operacionais e precedência

Hierarquia: `00` decisões canônicas > `01` requisitos > documentos especializados `02`–`12` > `13` testes/validação > `14` backlog > `15` plano mestre > README > arquitetura histórica. Em divergência, aplicar essa hierarquia.

Referências centrais consultadas:

- `IAS-arquitetura-proposta.md` — histórico subordinado, sem substituir decisões vigentes.
- `00-decisoes-canônicas.md`: §3 (hierarquia), §4 (classificação), `IAS-DEC-041` (estratégia de testes/qualidade).
- `01-requisitos-consolidados.md`: stack e requisitos de qualidade aplicáveis à fundação.
- `06-arquitetura-e-integracoes.md`: §§3–5 (escopo e arquitetura); nenhum comportamento arquitetural é alterado por esta tarefa.
- `09-seguranca-e-ameacas.md`: §§10 (`IAS-THR-018`), 28 (proteção de logs/erros) e 39 (evidências).
- `13-testes-e-validacao.md`: §§3.2, 6.6 e 9.1/QG-01, incluindo evidência e não exposição de informação sensível.
- `14-backlog-por-fases.md`: §§5.4 (entregável F00-002), 5.7 (Gate F00) e 20 (conteúdo obrigatório de cartões executivos).
- `15-plano-mestre-de-implementacao.md`: §§3, 4, 13.1 e 15 (gates, execução/evidências de F00-002 e premissas operacionais).
- Fontes operacionais: `AGENTS.md`, `docs/implementation/STATUS.md`, `docs/implementation/tasks/IAS-BL-F00-001.md` e os planos executivos v0.1, v0.2 e v0.3.

## 4. Contrato executivo proposto

| Campo | Conteúdo |
|---|---|
| `execution_id` | `IAS-EX-F00-002` |
| `backlog_id` | `IAS-BL-F00-002` |
| `phase` | F00 — Fundação de engenharia |
| `status` | `planned`, até transição autorizada e comprovada |
| `objective` | Automatizar os três verificadores normativos e build controlado/reproduzível, sem mudança funcional |
| `predecessor` | F00-001 documentada como concluída; relação com baseline deve ser reconfirmada |
| `files` | Inventário executivo da §5 homologado; execução condicionada à formalização de TASK-READY e aos demais gates aplicáveis |
| `security_controls` | Fail-closed, não exposição de segredos/dados sensíveis, temporários isolados e integridade dos artefatos |
| `validation` | Resultados positivos, negativos isolados, repetição/hash de build, diff e compatibilidade de ferramenta |
| `evidence` | Commit-base e commit candidato, ambiente/toolchain, versão staticcheck, comandos, stdout/stderr sanitizados, exit codes, hashes e diff |
| `rollback` | Remoção/reversão localizada dos arquivos da tarefa, preservando alterações preexistentes; procedimento em §12 |
| `acceptance` | AC-01–AC-09 na §10; critérios técnicos homologados, comprovação executável ainda pendente; PR-GATE antes de integração |
| `review_required` | Revisão regressiva final do Gemini APROVADO; 12 achados prévios corrigidos, nenhum novo |
| `human_authorization` | Plano executivo homologado pelo responsável humano. `TASK-READY` permanece pendente de designação formal do executor. `DEV-START` continua NÃO AUTORIZADO em `15 §17`. |

Aplicam-se apenas campos pertinentes a esta tarefa: não há API, tabela, lock, evento de auditoria de produto ou migration a alterar.

## 5. Arquivos e interface de automação propostos

### 5.1 Escolha executiva [P], sujeita a TASK-READY

Proposta: um script POSIX shell, local e neutro de fornecedor, em **`scripts/quality.sh`**, invocado com `sh scripts/quality.sh` a partir da raiz do módulo. Não será criado workflow, Makefile nem dependência de CI. Uma plataforma externa poderá invocar esse mesmo comando em tarefa posterior após decisão operacional; esta proposta não seleciona plataforma ou runner.

### 5.2 Inventário exato previsto para implementação futura

| Caminho | Ação prevista | Responsabilidade |
|---|---|---|
| `scripts/quality.sh` | Criar | Orquestrar preflight, formatação, vet, staticcheck e build reproduzível, com saída identificada e falha propagada. |
| `docs/implementation/tasks/IAS-EX-F00-002-plano-executivo-v0.3-proposta.md` | Documento desta missão | Proposta completa; não é script executável nem autorização. |
| `go.mod` | Sem alteração autorizada | Toolchain declarada permanece intacta. |
| `go.sum` | Sem alteração autorizada; arquivo não existe na baseline inspecionada | Sem dependências introduzidas por esta tarefa. |
| `.gitignore` | Sem alteração inicialmente autorizada | Builds vão a temporários fora da árvore. Mudança só por necessidade demonstrada e autorização revisada no TASK-READY. |
| `README.md` | Sem alteração inicialmente autorizada | O comando será autoexplicativo e registrado no plano/cartão. Se documentação de uso adicional se provar necessária, deverá ser adicionada ao escopo antes de execução. |
| `.github/**`, Makefile, `scripts/**` além do script listado | Não criar/modificar | CI de fornecedor e estruturas não previstas estão fora desta proposta. |
| Código Go existente | Não modificar | Nenhuma mudança de comportamento. |

O TASK-READY deverá aprovar explicitamente esse inventário. Arquivo adicional não listado exige interrupção, justificativa e atualização/reaprovação do escopo antes da edição.

### 5.3 Interface, entradas, saídas e códigos de retorno [P]

Invocação: `sh scripts/quality.sh` a partir da raiz do módulo. Preflight em modo estritamente de leitura: (a) resolver a raiz esperada a partir do diretório pai de `scripts/quality.sh` e comparar seu `pwd -P` ao `pwd -P` corrente; (b) exigir arquivo regular `./go.mod`; (c) exigir uma linha completa `module github.com/luishenriqs/identity-and-access-server` em `go.mod`; (d) exigir arquivo regular `./cmd/ias/main.go`; (e) registrar SHA-256 de `go.mod` com `sha256sum go.mod`. Diretório corrente incorreto, `go.mod` ou `cmd/ias/main.go` ausente/não regular, declaração divergente ou falha de hash resulta em diagnóstico específico e código `2`, antes de executar qualquer verificador ou build. Nenhum desses passos modifica arquivos. O script não aceita opções que desabilitem etapas.

Entradas: checkout atual, `go` disponível, `gofmt` associado à toolchain selecionada e `staticcheck` disponível/compatível; variáveis de ambiente relevantes registradas e validadas conforme §7. O script não baixa nem instala ferramentas.

Sequência: (1) validar raiz e ferramentas; (2) registrar versões e SHA-256 de `go.mod`; (3) executar `gofmt -s -l .` e falhar se stdout não vazio; (4) `go vet ./...`; (5) `staticcheck ./...`; (6) dois builds controlados e comparação SHA-256. Cada etapa imprime identificador estável (`PREFLIGHT`, `FMT`, `VET`, `STATICCHECK`, `BUILD-1`, `BUILD-2`, `SHA256`).

stdout/stderr das ferramentas permanecem visíveis e associados à etapa. A automação não suprime stderr, não converte falha em sucesso e usa fail-fast: a primeira etapa não aprovada encerra a execução; nenhuma etapa posterior recebe PASS. O código externo original é registrado no diagnóstico, enquanto o processo sempre retorna o código exclusivo da tabela abaixo. Falha de limpeza não substitui a primeira falha. Detalhamento do `trap` POSIX em §9.

| Código do script | Significado |
|---:|---|
| `0` | Todas as verificações concluídas com sucesso, inclusive limpeza. |
| `2` | Falha de preflight, raiz inválida, ambiente inválido ou ferramenta ausente/incompatível. |
| `3` | Falha de formatação: `gofmt` listou arquivo(s), ou o próprio `gofmt` retornou erro. |
| `4` | Falha na etapa `go vet`. |
| `5` | Falha na etapa `staticcheck`. |
| `6` | Falha em qualquer build ou divergência/falha na comparação SHA-256. |
| `7` | Limpeza falhou e nenhuma falha anterior ocorreu. |

O diagnóstico de uma ferramenta que retorna `N` deve conter estágio, comando e `exit_code_original=N`; o retorno do script é respectivamente `3`, `4`, `5` ou `6`, sem colisão com `N`. Se `gofmt` retornar zero mas listar caminhos, registrar `exit_code_original=0` e retornar `3`. Em preflight, falha da ferramenta de versão/consulta resulta em código `2`, preservando o status original no diagnóstico. O código `7` é exclusivamente de limpeza sem erro principal anterior.

## 6. Build reproduzível proposto

### 6.1 Procedimento [P]

1. Executar dentro do checkout aprovado e sob mesma versão exata de Go, SO/arquitetura, conteúdo de fontes, variáveis e dependências/cache disponíveis. Registrar `go version`, `go env GOOS GOARCH CGO_ENABLED GOFLAGS GOTOOLCHAIN`, commit e hash do módulo.
2. Definir `GOFLAGS` vazio para não herdar flags ocultas; não alterar `GOTOOLCHAIN` global. Exigir a versão homologada declarada no `go.mod` (Go 1.27.3 no baseline; reconfirmar).
3. Usar `go build -trimpath -buildvcs=false -o "$OUT/ias" ./cmd/ias` duas vezes, em subdiretórios distintos (`$TMP_ROOT/build-1` e `$TMP_ROOT/build-2`) da raiz temporária exclusiva, com fontes idênticas. `-trimpath` remove caminhos locais; `-buildvcs=false` evita metadados VCS variáveis. Não usar `-ldflags` para injetar timestamp, commit ou valores de ambiente.
4. Não fixar `GOOS`, `GOARCH` ou `CGO_ENABLED` nesta tarefa. Herdar e registrar `GOOS`, `GOARCH` e `CGO_ENABLED` efetivos, exigir que ambos os builds compartilhem os mesmos valores. No baseline, são Linux, amd64 e CGO habilitado. Alterar target ou desabilitar CGO pode mudar suporte/compilação e exige decisão explícita no cartão, não será inferido pelo script.
5. Criar uma raiz temporária única `TMP_ROOT` por `mktemp -d`; criar nela os dois subdiretórios de build. Escrever ambos os binários somente sob essa raiz fora do checkout; calcular `sha256sum` e exigir igualdade byte a byte dos hashes. O trap valida e limpa apenas `TMP_ROOT`; falha de limpeza gera falha da execução.

### 6.2 Resultado e limites da alegação

**Pass:** os dois builds terminam com exit code zero e SHA-256 idênticos sob todas as condições controladas acima; artefato ausente ou hash divergente é falha. A evidência preserva comandos, parâmetros, versões, contexto e os dois hashes, não necessariamente o binário.

Isso comprova reprodutibilidade entre duas execuções equivalentes no ambiente controlado. Não comprova igualdade entre SOs, arquiteturas, versões diferentes de Go, configurações CGO diferentes, dependências diferentes ou ambientes externos. Não se promete reprodutibilidade cross-platform.

`-trimpath`/`-buildvcs=false` afetam metadados/paths de compilação; o executor deverá verificar no binário e diff que não há mudança funcional. Não há flags de otimização, race, tags, target ou linker além das citadas. Nenhuma alteração de arquitetura/comportamento é autorizada.

### 6.3 Artefatos e `.gitignore`

Não haverá artefato persistente na working tree nem arquivo de saída rastreado. Os temporários ficam fora do checkout e são removidos no encerramento. O `.gitignore` existente não ignora um diretório genérico de build, por isso a automação não gravará nele. Se a implementação demonstrar que um artefato precisa ficar sob o repositório, parar e submeter caminho, regra de ignore e ciclo de vida a aprovação de escopo antes de alterar qualquer arquivo.

## 7. Controle de `staticcheck` e dependências

1. **Versão executiva candidata definida:** Staticcheck `2026.2.2`, tag de módulo `honnef.co/go/tools v0.8.2`. Esta versão exata será o pin proposto para o cartão; não usar `@latest`.
2. **Evidência oficial de compatibilidade:** as release notes registram que Staticcheck `2026.2` adicionou suporte ao Go 1.27 e que `2026.2.2` passou a suportar o formato atualizado de export data do Go 1.27.2. A documentação oficial recomenda fixar releases e informa a política de compatibilidade com versões recentes do Go. Fontes primárias: [release oficial 2026.2.2](https://github.com/dominikh/go-tools/releases/tag/2026.2.2), [release notes Staticcheck](https://staticcheck.dev/changes/) e [política oficial de versão/Go](https://staticcheck.dev/docs/running-staticcheck/ci/github-actions/).
3. **Verificação isolada executada em 2026-11-16:** com toolchain `go1.27.3 linux/amd64`, `GOTOOLCHAIN=local`, e `GOBIN`, `GOMODCACHE`, `GOCACHE` e `GOPATH` temporários em `/tmp/ias-f00-002-staticcheck-v03.sPEqti`, foi executado `go install honnef.co/go/tools/cmd/staticcheck@v0.8.2`. `staticcheck -version` retornou `staticcheck 2026.2.2 (0.8.2)` e `staticcheck ./...` no checkout retornou código `0`. A primeira tentativa de análise falhou antes de analisar pacotes porque o cache padrão no HOME era somente leitura; a repetição com `XDG_CACHE_HOME` temporário passou. É evidência isolada de instalação, execução e compatibilidade com o módulo atual, não teste da automação IAS nem validação de implementação.
4. A instalação futura, se autorizada em TASK-READY, ocorrerá fora do módulo e sem alterações globais. Primeiro, criar `$TMP` como diretório exclusivo descartável com `TMP=$(mktemp -d "${TMPDIR:-/tmp}/ias-staticcheck.XXXXXX")`; verificar que o caminho é filho direto do pai temporário esperado e que pertence à execução, e aplicar limpeza controlada equivalente à §9.1. Então:

   ```sh
   mkdir -p "$TMP/bin" "$TMP/mod" "$TMP/gocache" "$TMP/gopath" "$TMP/xdg"
   (cd "$TMP" && env GOBIN="$TMP/bin" GOMODCACHE="$TMP/mod" GOCACHE="$TMP/gocache" GOPATH="$TMP/gopath" GOTOOLCHAIN=local go install honnef.co/go/tools/cmd/staticcheck@v0.8.2)
   env XDG_CACHE_HOME="$TMP/xdg" GOCACHE="$TMP/gocache" "$TMP/bin/staticcheck" -version
   ```

   Aceitar apenas `staticcheck 2026.2.2 (0.8.2)`; divergência, ausência ou erro de instalação/execução é preflight `2`, com exit code original registrado no diagnóstico. Adicionar o diretório temporário ao `PATH` apenas no processo que executar `staticcheck ./...`.
5. A baseline não tinha Staticcheck no PATH; `v0.8.2` possui evidência de compatibilidade executada e foi incluído na homologação do plano. O ambiente de execução deverá instalar/verificar o pin conforme os procedimentos isolados acima e utilizar diretórios graváveis para `GOCACHE` e `XDG_CACHE_HOME`.
6. `go.mod` e `go.sum` são imutáveis nesta tarefa. Não adicionar Staticcheck como dependência do produto, nem modificar dependências ou toolchain do IAS.

## 8. Governança: gates formais e premissas operacionais

### 8.1 Gates formais

- **DEV-START:** autorização humana expressa e aplicável para iniciar execução, conforme `15 §3.2`/§17. O próprio `15 §17` declara `DEV-START: NÃO AUTORIZADO`; aprovação do plano mestre ou conclusão de F00-001 não a substitui.
- **TASK-READY:** cartão completo, escopo/arquivos/dependências/riscos/validação/rollback aprovados, fontes acessíveis e autorização humana expressa, executor designado. O plano e o escopo foram homologados; o gate da tarefa permanece pendente até designação formal do executor conforme `AGENTS.md` §7 e `STATUS.md` §6. A homologação não concede `DEV-START`.
- **PR-GATE:** antes de integração, escopo confirmado, validações e evidências reais, revisão independente, achados bloqueantes resolvidos, rollback confirmado e aprovação humana de integração.
- **Gate F00:** predicado agregado de `14 §5.7`: estrutura Go compilável AND tooling QG-01 configurado AND harness de testes operacional AND esteira de evidências preparada AND ausência de regra funcional inventada. F00-002 atende no máximo à parcela de qualidade; não declara o Gate F00 satisfeito.

### 8.2 Premissas operacionais não resolvidas

| Referência | Estado consultado no `15 §15` | Efeito sobre F00-002 |
|---|---|---|
| `IAS-15-A-01` hospedagem/PR/proteção | Pendente; STATUS informa repositório GitHub privado, GitHub Free e proteção técnica de main desabilitada | Não impede script local neutro; decisão/gate é necessária antes de PR/integração conforme governança. |
| `IAS-15-A-02` plataforma e runner de CI/CD, versionamento | Pendente; STATUS diz que GitHub Actions pertence a tarefa posterior da F00 | Não impede preparar/testar script local neutro após gates. Impede escolher/configurar CI externa aqui. Pin Staticcheck `v0.8.2` foi incluído na homologação; execução deve confirmar disponibilidade/versão no preflight. |
| `IAS-15-A-03` revisor e aprovador de merge | Não designados no registro consultado; função histórica atribui revisão independente ao Gemini e aprovação a Luís | Não impede preparação local depois dos gates, mas impede PR-GATE/integração até designação/confirmação aplicável. |
| `IAS-15-A-04` hosts/segredos/isolamento | Pendente para provisionamento | Não aplicável ao script local sem segredos ou deploy. |
| `IAS-15-A-05` agenda/capacidade | Pendente | Não bloqueia o escopo técnico sem cronograma vinculante. |
| `IAS-15-A-06` delegação de agentes | Decisão humana antes de delegar | Só bloqueia delegação; executor humano designado pode ser registrado no TASK-READY. |
| `IAS-15-A-07` retenção/backup de evidências | Pendente antes de arquivar evidência real | Não bloqueia execução local efêmera; arquivamento definitivo requer política e minimização conforme 12/13. |
| `IAS-15-A-08/09` carga, DR e rollout produtivo | Pendente para F11/release | Não aplicável à F00-002. |

Plataforma CI não é inferida nem selecionada. Aprovação das propostas técnicas neste documento não supre gates formais, nem resolve decisões humanas pendentes.

## 9. Sequência, falhas e operação

Política [P]: execução **fail-fast**, na sequência fixa da §5.3. Toda falha identifica etapa. Para comandos externos, capturar imediatamente `$?`, registrar `exit_code_original=<valor>` em stderr e sair com o código de etapa definido em §5.3, nunca com o código bruto que possa colidir. stdout/stderr são preservados e associados à etapa; saída de formatação não vazia é falha `3` mesmo se `gofmt` retornar zero. Nenhum comando posterior executa após falha.

### 9.1 Contrato POSIX `sh` para cleanup

Pseudocódigo normativo para a proposta de implementação: variáveis escalares, funções POSIX, `trap ... 0`; não usar `[[ ]]`, arrays, `local`, `function`, `pipefail` nem trap `EXIT` (que não é nome POSIX). `TMP_ROOT` é vazio até `mktemp -d` ter sucesso; ao criá-lo, criar nele um marcador de propriedade. Construções destrutivas só podem agir sobre o caminho canônico validado.

```sh
FINAL_STATUS=0
TMP_ROOT=
TMP_PARENT=

fail() {
    FINAL_STATUS=$1
    exit "$FINAL_STATUS"
}

cleanup() {
    original_status=$?
    trap - 0
    cleanup_status=0

    if [ "$FINAL_STATUS" -eq 0 ] && [ "$original_status" -ne 0 ]; then
        printf 'CLEANUP: status não classificado recebido antes do trap: %s; mapeado como preflight 2\n' "$original_status" >&2
        FINAL_STATUS=2
    fi

    if [ -n "$TMP_ROOT" ]; then
        if [ ! -d "$TMP_ROOT" ] || [ -L "$TMP_ROOT" ]; then
            printf '%s\n' 'CLEANUP: diretório temporário ausente ou não é diretório seguro' >&2
            cleanup_status=1
        else
            resolved_root=$(CDPATH= cd -P "$TMP_ROOT" 2>/dev/null && pwd -P) || cleanup_status=1
            resolved_parent=$(CDPATH= cd -P "$TMP_PARENT" 2>/dev/null && pwd -P) || cleanup_status=1
            case "$resolved_root" in
                "$resolved_parent"/ias-f00-002.*) ;;
                *) cleanup_status=1 ;;
            esac
            if [ "$cleanup_status" -eq 0 ] &&
               [ -f "$resolved_root/.ias-f00-002-owned" ] &&
               [ ! -L "$resolved_root/.ias-f00-002-owned" ]; then
                rm -rf "$resolved_root" || cleanup_status=1
            else
                cleanup_status=1
            fi
            if [ "$cleanup_status" -ne 0 ]; then
                printf '%s\n' 'CLEANUP: falha de validação ou remoção do temporário; caminho preservado para inspeção' >&2
            fi
        fi
    fi

    if [ "$cleanup_status" -ne 0 ] && [ "$FINAL_STATUS" -eq 0 ]; then
        FINAL_STATUS=7
    fi
    exit "$FINAL_STATUS"
}

trap cleanup 0

# Para um comando externo, capturar status imediatamente:
if go vet ./...; then
    :
else
    tool_status=$?
    printf 'VET: exit_code_original=%s; script_exit_code=4\n' "$tool_status" >&2
    fail 4
fi
```

Antes de `rm -rf`, o processo confirma: raiz não é link simbólico; `pwd -P` coloca-a como filha direta do pai temporário canônico sob padrão exclusivo `ias-f00-002.*`; marcador regular, não simbólico, criado por essa execução. Se qualquer validação falhar, não remover caminho algum e diagnosticar. Em produção, o caminho é criado com `mktemp -d "${TMPDIR:-/tmp}/ias-f00-002.XXXXXX"`; o pai canônico e o marcador são definidos pelo próprio processo. Não seguir links durante limpeza.

O trap copia `$?` para `original_status` como sua primeira instrução, antes de qualquer comando de cleanup; toda falha normal também define `FINAL_STATUS` por `fail`. O caso de status não zero sem código classificado é diagnosticado e mapeado a preflight `2`, nunca sucesso. No começo, `trap - 0` impede recursão. Se `FINAL_STATUS` já for `2`–`6`, qualquer erro de cleanup gera stderr mas preserva aquele primeiro código. Se a operação principal terminou com `0` e cleanup falhar, o resultado torna-se `7`. Só uma operação principal aprovada e cleanup aprovado retorna `0`. O status capturado não é substituído por comandos da limpeza. Não mascarar erro original, não declarar PASS após erro e não remover diretório cuja propriedade/identidade não possa ser demonstrada.

Os casos de §11.2 verificam a tabela completa, incluindo combinações de erro principal e cleanup. Não usar modo shell que encerre antes de capturar o retorno da ferramenta; cada chamada crítica usa `if comando; then ... else tool_status=$?; ... fi` e encaminha pelo código de etapa fixo.

Qualquer condição que implique mudança fora do inventário, alteração de módulos/toolchain, incompatibilidade normativa, escrita fora da árvore autorizada ou resíduo não controlado interrompe a operação. Não há fallback “skip”, supressão, sucesso parcial ou continuação após falha.

## 10. Matriz de validação e aceite

| ID | Verificação | Evidência obrigatória | Aceite binário |
|---|---|---|---|
| AC-01 | Baseline e escopo | Branch/HEAD/status/inventário/Go/ambiente, diff-base | Confirma baseline aprovada e preserva preexistentes. |
| AC-02 | `gofmt -s -l .` | stdout, stderr, exit code, versão Go | Nenhum path listado; automação também falha em fixture não formatada mesmo com exit zero do formatter. |
| AC-03 | `go vet ./...` | comando, stdout/stderr, exit code, versão Go | Exit zero, zero avisos/diagnósticos. |
| AC-04 | `staticcheck ./...` | versão exata, compatibilidade Go, comando, stdout/stderr, exit code | Ferramenta pinada/compatível, exit zero e zero achados. Ausente/incompatível é FAIL. |
| AC-05 | Build | dois comandos, parâmetros, contexto, códigos e SHA-256 | Ambos exit zero; hashes idênticos; diretórios temporários removidos; sem artefato versionado. |
| AC-06 | Testes negativos/códigos/cleanup | matriz da §11.2, stdout/stderr e códigos original/final | Falhas mapeiam para 2–7 conforme §5.3; primeira falha é preservada; quatro combinações de limpeza passam; working tree principal não muda. |
| AC-07 | Segurança/evidência | inspeção sanitizada dos registros | Sem segredo, credencial, token, dado sensível ou path pessoal desnecessário; integridade dos artefatos preservada. |
| AC-08 | Limites funcionais | diff e lista de arquivos | Só arquivos aprovados; sem alteração Go, módulos, contratos, comportamento, arquitetura ou CI externa. |
| AC-09 | Governança/integração | cartão aprovado, parecer, evidências ligadas ao commit | PR-GATE e aprovação humana registrados; sem autoaprovação ou merge. |

Todos os critérios aplicáveis precisam passar. Ausência de evidência não é PASS. Execução apenas documental desta proposta não constitui resultado de AC técnico.

## 11. Testes negativos isolados

### 11.1 Isolamento [P]

Executar os testes do script por cópia descartável do checkout, sob diretório `mktemp -d` fora da working tree. O harness negativo ainda não existe e não será implementado nesta missão. Na implementação, o procedimento deverá:

1. criar raiz exclusiva com `mktemp -d "${TMPDIR:-/tmp}/ias-f00-002.XXXXXX"`, pai canônico e marcador de propriedade; registrar caminho;
2. copiar para essa raiz somente `go.mod`, código necessário, `.gitignore` se aplicável e `scripts/quality.sh`; não usar hardlinks nem apontar saídas de build ao checkout real;
3. executar cada caso somente na cópia. Não modificar fontes, módulos ou arquivos do checkout principal;
4. capturar stdout, stderr e exit code de cada comando em arquivos no diretório temporário, registrando a linha de comando exata. Logs serão revisados/sanitizados antes de preservação;
5. confirmar por `git status --short` e comparação de hashes dos arquivos preexistentes que working tree principal permaneceu inalterada;
6. limpar apenas a raiz criada pelo processo, após validar prefixo e marcador de propriedade; confirmar ausência de resíduos com `test ! -e "$TMP_ROOT"` e novo inventário do checkout.

`mktemp` é utilitário local de plataforma e compatível com a proposta POSIX shell no ambiente de referência Linux/WSL. Se o script alegar outro ambiente, compatibilidade de ferramenta temporária precisa ser demonstrada sem enfraquecer isolamento.

### 11.2 Casos mínimos

- Fixture com arquivo Go mal formatado: script deve falhar no estágio FMT porque lista path, mesmo que `gofmt -s -l` termine em zero. Usar cópia descartável e inserir arquivo fixture novo; nenhuma restauração manual no checkout.
- Sucesso + limpeza bem-sucedida: todas etapas retornam zero, marcador é reconhecido, raiz é removida e o script retorna `0`.
- Falha de ferramenta + limpeza bem-sucedida: wrapper descartável de `go vet` retorna, por exemplo, `23`; script registra `exit_code_original=23`, termina no estágio VET com `4`, não executa Staticcheck/build e remove a raiz temporária.
- Sucesso + limpeza malsucedida: wrappers de verificadores retornam zero e wrapper `rm` de teste retorna não zero somente para a raiz temporária; stderr identifica CLEANUP, raiz permanece para inspeção e o script retorna `7`.
- Falha de ferramenta + limpeza malsucedida: wrapper de `go vet` retorna `23` e wrapper `rm` falha; diagnóstico registra ambos, a raiz fica preservada e o script mantém `4`, nunca troca para `7` nem para zero.
- Wrapper de `staticcheck` ausente do PATH: preflight falha identificando ferramenta ausente, com código `2`.
- Wrapper de `staticcheck` reporta a versão fixada e depois retorna, por exemplo, `19`: script registra o original, termina com `5`, e não executa build.
- Build falha: wrapper de `go build` retorna não zero; script registra código original e retorna `6`. Hash divergente também retorna `6`.
- Raiz incorreta, `go.mod` ausente/divergente, `cmd/ias/main.go` ausente ou SHA-256 indisponível: nenhum verificador é iniciado; diagnóstico identifica condição e código `2`.
- Erro de limpeza não remove caminho fora do padrão direto e marcador da raiz criada. O harness externo limpa sua própria área após o caso e registra o resíduo deliberado do teste.

Preservar apenas logs sanitizados e metadados necessários ao PR-GATE; não arquivar binários, segredos ou dumps de ambiente completos. Saídas de ferramentas não devem ser editadas para parecer sucesso: sanitização deve remover apenas dado sensível, com registro da transformação e preservação do exit code original.

## 12. Segurança, integridade, rollback e contenção

Rastreabilidade: `09-seguranca-e-ameacas.md` §10, ameaça `IAS-THR-018` (vazamento por logs/auditoria/traces), §28; `13-testes-e-validacao.md` §6.6 e regras de evidência/qualidade; `00 IAS-DEC-041`.

Não passar ou registrar credenciais, tokens, conteúdo de ambiente completo, dados de usuário ou arquivos sensíveis. Saídas de ferramenta ficam visíveis localmente; antes de anexar evidência, revisar e sanitizar sem alterar o sentido do resultado. Não embutir timestamp/metadado dinâmico no binário sem necessidade aprovada. Calcular hashes diretamente dos artefatos produzidos; não editar binário ou log após hash para fabricar correspondência. Temporários têm escopo e limpeza controlados.

Rollback proposto: interromper script; registrar comando, etapa e status; preservar working tree alheia. Reverter exclusivamente `scripts/quality.sh` e eventual documentação explicitamente aprovada e criada pela tarefa, sem `git reset --hard`, limpeza indiscriminada ou checkout de arquivos preexistentes. Se script tiver sido integrado, usar reversão localizada revisada e preservar commits posteriores. Reexecutar inventário e validações da baseline afetada; registrar limitações. Sem banco ou dado persistente a reverter.

## 13. Riscos e condições de interrupção

| Risco/condição | Resposta |
|---|---|
| Ausência/incompatibilidade de Staticcheck com Go 1.27.3 | Bloquear execução/aceite de análise; registrar versão examinada e evidência; resolver por decisão técnica no TASK-READY, sem instalar globalmente ou mudar módulos. |
| CI escolhida sem decisão | Não criar workflow nem integrar fornecedor; script local permanece proposta após gates. |
| `gofmt` lista arquivos mas retorna zero | Script deve converter a lista em falha; testar negativo. |
| erro ocultado ou etapa omitida | Fail-fast, códigos preservados, testes com wrappers e revisão independente. |
| hash distinto em builds controlados | Falha AC-05; investigar variação sem enfraquecer o critério. Mudança de flags/target exige aprovação. |
| ambiente CGO/target diverso | Registrar; igualdade só dentro de par idêntico. Não forçar CGO/target silenciosamente. |
| alteração involuntária de `.gitignore`, módulos, código ou preexistentes | Parar, preservar estado e revisar escopo/rollback; não sobrescrever. |
| dado sensível em log/evidência ou resíduo temporário | Conter, não divulgar/anexar; sanitizar conforme política, confirmar limpeza e registrar incidente/limitação. |
| conflito documental ou mudança funcional necessária | Marcar bloqueado e solicitar deliberação humana; não improvisar. |

## 14. Estados, dependências e gates de continuidade

Dependências lógicas: F00-001 documentalmente concluída; Go 1.27.3 homologado; documentação normativa acessível; plano, escopo e pin Staticcheck `v0.8.2` homologados. CI externa não é predecessor para executar script local, mas sua seleção continua necessária antes de configurar integração CI.

Até autorização, manter `planned`. Transições permitidas conforme backlog: `planned` → `in_progress` → `implemented` → `validated` → `done`, ou `blocked` quando fato impeditivo documentado. Não inferir estado por existência deste plano.

**Gate para iniciar:** plano aprovado em revisão independente e homologado humanamente; cartão completo registrado em TASK-READY após designação formal do executor; novo DEV-START expresso, pois `15 §17` atualmente o declara NÃO AUTORIZADO; condições de execução e riscos resolvidos. A homologação deste plano não equivale a nenhum gate de início de implementação.

**Gate de saída:** AC-01–AC-09 comprovados no escopo; evidências reais vinculadas ao commit/ambiente; revisão independente sem bloqueador; PR-GATE e aprovação humana de integração. Somente autoridade humana atualiza estado operacional e autoriza merge.

## 15. Pendências e decisões ainda necessárias

1. Designar formalmente o executor de F00-002; requisito de TASK-READY previsto em `AGENTS.md` §7 e no próximo passo operacional de `STATUS.md` §6.
2. Formalizar TASK-READY após a designação e confirmação das dependências de execução; não iniciar implementação antes disso.
3. Conceder DEV-START em decisão humana separada. O gate permanece NÃO AUTORIZADO em `15 §17`.
4. Confirmar executor, revisor/aprovador e condições de integração antes de PR-GATE; hospedar PR conforme `IAS-15-A-01/03`.
5. Manter plataforma de CI externa (`IAS-15-A-02`) sem seleção até decisão; não é condição para a automação local aprovada.
6. Usar diretórios graváveis para `GOCACHE` e `XDG_CACHE_HOME` durante execução; registrar ambiente e versão.
7. Definir retenção/backup de evidências reais antes do arquivamento definitivo (`IAS-15-A-07`).
8. Reconfirmar baseline, ancestralidade F00-001 e working tree imediatamente antes da implementação.

Se qualquer decisão necessária alterar requisitos, arquitetura, segurança ou governança, interromper o ponto afetado e submeter ao responsável humano. Não preencher lacuna silenciosamente.

## 16. Histórico de tratamento dos achados adversariais

| Achado | Severidade | Tratamento na versão homologada 0.3.0 | Classificação atual |
|---|---|---|---|
| REV-001 | Bloqueante | Inspeção direta registrada em §2; distingue baseline, histórico e itens a reconfirmar; não infere autorização a partir de F00-001. | Corrigido e confirmado na revisão regressiva final. |
| REV-002 | Bloqueante | Propõe `scripts/quality.sh`, invocação, entradas/saídas/códigos, ordem e inventário exato de caminhos; CI de fornecedor explicitamente fora. | Corrigido e confirmado na revisão regressiva final. |
| REV-003 | Alta | Define `-trimpath`, `-buildvcs=false`, GOFLAGS vazio, CGO/target herdados e registrados, saída temporária, SHA-256 de dois builds e limites de equivalência. | Corrigido e confirmado na revisão regressiva final. |
| REV-004 | Alta | Separa gates formais em §8.1 das premissas operacionais §8.2; discrimina pendências bloqueantes e não bloqueantes para script local; não seleciona CI. | Corrigido e confirmado na revisão regressiva final. |
| REV-005 | Média | Na v0.2, versão compatível era pendência. A v0.3 define pin `v0.8.2`, registra fontes oficiais e comprovação isolada com Go 1.27.3. | Corrigido e confirmado na revisão regressiva final. |
| REV-006 | Média | Define cópia temporária descartável com `mktemp`, casos negativos reais, captura de logs/status, comparação da working tree e limpeza verificada. | Corrigido e confirmado na revisão regressiva final; execução futura pendente. |
| REV-007 | Baixa | Inclui `09`, `IAS-THR-018`, `13 §6.6` e controles de sanitização, segredos e integridade. | Corrigido e confirmado na revisão regressiva final. |
| REV-008 | Baixa | Define sequência, fail-fast, stderr/stdout, propagação de códigos, identificação de etapa e comportamento de falha sem mascaramento. | Corrigido e confirmado na revisão regressiva final; teste futuro pendente. |
| REV2-001 | Bloqueante | Códigos exclusivos `0`, `2`–`7`; exit code externo apenas no diagnóstico; contrato alinhado em §§5.3, 9, 10 e 11.2. | Corrigido e confirmado na revisão regressiva final; execução dos testes futuros pendente. |
| REV2-002 | Alta | Trap POSIX captura `$?` antes da limpeza, valida raiz/marcador, preserva primeira falha e mapeia cleanup isolada a `7`; quatro combinações negativas especificadas. | Corrigido e confirmado na revisão regressiva final; execução futura pendente. |
| REV2-003 | Média | Pin `honnef.co/go/tools v0.8.2` (Staticcheck 2026.2.2); releases indicam suporte Go 1.27/1.27.2 e instalação/análise isoladas com Go 1.27.3 passaram. | Corrigido e confirmado na revisão regressiva final; execução da automação futura pendente. |
| REV2-004 | Baixa | Preflight valida raiz, `go.mod`, declaração exata, `cmd/ias/main.go` e registra SHA-256; falhas retornam `2`. | Corrigido e confirmado na revisão regressiva final; teste futuro pendente. |

O Gemini confirmou na revisão regressiva final o tratamento dos 12 achados `REV-001` a `REV-008` e `REV2-001` a `REV2-004`, sem novos achados. Essa revisão do plano não constitui validação da implementação.

## 17. Declaração de prontidão

O plano executivo `0.3.0` está HOMOLOGADO após revisão independente Gemini **APROVADO** e aprovação humana expressa. `TASK-READY` permanece pendente exclusivamente da designação formal do executor exigida por `AGENTS.md` §7; outras condições de execução deverão ser reconfirmadas no preflight. `DEV-START` permanece NÃO AUTORIZADO conforme `15 §17`; F00-002 permanece `planned` e não implementada; `PR-GATE` e gate F00 continuam pendentes.
