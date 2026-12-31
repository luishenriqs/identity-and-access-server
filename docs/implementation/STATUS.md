# IAS — Estado Operacional da Implementação

**Projeto:** Identity and Access Server (IAS)
**Repositório:** github.com/luishenriqs/identity-and-access-server
**Última atualização de referência:** 2026-11-19
**Fase atual:** F01 — Configuração, runtime, persistência-base e primitivas transversais
**Estado da fase:** Em andamento

## 1. Finalidade

Este documento registra o progresso operacional da implementação do IAS.

Seu objetivo é permitir que desenvolvedores, agentes de implementação,
revisores independentes e responsáveis pela aprovação humana identifiquem:

- O que foi implementado.
- O que foi validado.
- Quais tarefas foram integradas à main.
- Quais atividades permanecem pendentes.
- Quais decisões e aprovações foram registradas.
- Onde consultar as evidências de execução.

Este documento não substitui as decisões canônicas, os requisitos,
o backlog ou o plano mestre de implementação.

Em caso de divergência, prevalece a hierarquia normativa do projeto.

## 2. Ambiente de desenvolvimento

- Sistema operacional principal: Windows.
- Ambiente de execução: WSL2.
- Distribuição: Ubuntu 22.04.5 LTS.
- Linguagem: Go.
- Toolchain homologado para a implementação inicial: Go 1.27.3.
- Editor: Visual Studio Code.
- Containers: Docker Desktop com integração WSL2.
- Controle de versão: Git.
- Hospedagem: GitHub.
- Plano GitHub: Free.

O desenvolvimento ocorre no sistema de arquivos Linux do WSL2.

Diretório local de referência:

/home/developer/projects/identity-and-access-server

## 3. Modelo operacional

Papéis utilizados:

- Planejamento e coordenação: ChatGPT.
- Implementação: Codex ou Antigravity, conforme designação.
- Revisão independente: Gemini.
- Aprovação e decisões finais: Project Owner.

Fluxo padrão:

Planejamento
→ aprovação do cartão
→ implementação
→ validação
→ revisão independente
→ aprovação humana
→ integração
→ atualização do registro operacional

A proteção técnica obrigatória da branch main não está habilitada.

O controle de integração é processual, utilizando branches específicas,
Pull Requests, evidências, revisão independente e aprovação humana.

Alterações administrativas exclusivamente documentais e de baixo risco
podem ocorrer diretamente na main mediante autorização humana explícita.

A configuração de GitHub Actions pertence a tarefas posteriores da F00.

## 4. Estado das tarefas

| ID | Descrição | Estado operacional | Referência |
|---|---|---|---|
| IAS-BL-F00-001 | Inicializar módulo Go e estrutura mínima | done | tasks/IAS-BL-F00-001.md |
| IAS-BL-F00-002 | Configurar qualidade estática | done | PR #2 integrado em `7ba1850ac10c0839d03e846151b583d7065e94bc`; validação pós-merge e evidências em `evidence/F00/IAS-BL-F00-002/7ba1850ac10c0839d03e846151b583d7065e94bc/` |
| IAS-BL-F00-003 | Estruturar harness de testes | done | PR #3 integrado em 6ca18990fe64184efef216f227be2487663b8189; validação pós-merge aprovada |
| IAS-BL-F00-004 | Preparar esteira de evidências | done | `PR #4` (histórico) integrado e [validação pós-merge](tasks/IAS-BL-F00-004.md#integração-e-validação-pós-merge) concluída |
| IAS-BL-F01-001 | Parser e schema de configuração estática | `done` | `PR #7` (histórico) integrado em `6953791ed075ba1657e425e7c457beb8207af663`, com validação pós-merge. [Registro da F01-001](tasks/IAS-BL-F01-001.md) |

A conclusão operacional de F00-001 não significa a conclusão da fase F00.

F00-002 possui autorização de implementação específica registrada
abaixo. F00-003 recebeu DEV-START e autorização humana de integração
condicionada à verificação do PR. F00-004 recebeu DEV-START em
2026-11-18 para o plano homologado v0.2.0 e as decisões A, B2 e C.

### Registro de homologação do plano executivo F00-002

- **Artefato:** `IAS-EX-F00-002 — Configurar qualidade estática`, versão `0.3.0`.
- **Revisão independente:** Gemini — **APROVADO**; revisão regressiva final reportou 12 achados anteriores corrigidos e nenhum novo achado.
- **Decisão humana:** plano executivo aprovado expressamente por Project Owner, conforme comunicação recebida nesta conversa.
- **Referência da decisão:** comunicação do responsável nesta conversa; identificador/URL separado não informado. Data original da deliberação não foi informada; registro atualizado em 2026-11-16.
- **Escopo:** exclusivamente `IAS-BL-F00-002`, conforme o inventário e os critérios da versão homologada. Inclui a proposta `honnef.co/go/tools@v0.8.2` (`staticcheck 2026.2.2`).
- **Ressalva operacional:** usar diretórios graváveis para `GOCACHE` e `XDG_CACHE_HOME` na execução.
- **Executor:** Codex, designado expressamente pelo responsável do projeto nesta ordem.
- **TASK-READY:** aprovado para F00-002 após confirmação do cartão/plano v0.3 homologado, fontes normativas, dependências, riscos, ambiente, branch/HEAD, working tree, F00-001 concluída e escopo restrito ao inventário homologado.
- **DEV-START:** autorizado expressamente nesta ordem, exclusivamente para implementação local de F00-002; não libera outras tarefas ou fases.
- **Estado de execução:** `implemented`; branch `chore/ias-bl-f00-002-static-quality`; baseline `36f89d2f3ecd8b66268b566fd95bcab73cb5a6f1`; commit candidato de código `9bbfe50779d6ed8a9045e52371bb964fa6e03830`.
- **Arquivos desta execução:** criado `scripts/quality.sh`; este registro atualizado. O plano v0.3 não foi alterado.
- **Ambiente validado:** Go `1.27.3 linux/amd64`; Staticcheck `2026.2.2 (0.8.2)` instalado em temporário e removido ao final.
- **Fluxo positivo:** `sh scripts/quality.sh` — exit `0`; FMT, VET, Staticcheck, dois builds e SHA-256 PASS. Ambos os binários tiveram hash `ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992`.
- **Verificações negativas:** sintaxe `sh -n`/`dash -n` e `git diff --check` PASS; harness isolado cobriu preflight inválido, ferramenta ausente, divergência/erro de gofmt, falhas de VET/Staticcheck/build, hash divergente, sucesso/falha de limpeza e preservação da primeira falha. Exit `0`; logs em `/tmp/ias-f00-002-tests.hnyiXM/`.
- **Evidências:** saída do fluxo positivo registrada na execução local; logs negativos descartáveis em `/tmp/ias-f00-002-tests.hnyiXM/`. Temporários próprios do script foram removidos; nenhuma alteração em `go.mod`, `go.sum`, `.gitignore` ou código Go.
- **Correção pós-revisão F00-002-REV-002 (2026-11-17):** `chmod -R` substituído por `find "$resolved_root" -type d -exec chmod u+w {} +`; `find` não é instruído a seguir links e a raiz continua canônica, privada e protegida pelo marcador. Regressão completa exit `0` em `/tmp/ias-f00-002-tests.ICGlkQ/`; testes SEC-01–SEC-04 e logs em `/tmp/ias-f00-002-sec.uiDToC/`. SEC-05/SEC-06 cobertos pelos casos de limpeza/falha da regressão. `find (GNU findutils) 4.8.0`.
- **Revisão da implementação:** Antigravity designado pelo responsável. As transcrições inicial (**APROVADO COM RESSALVAS NÃO BLOQUEANTES**, REV-001 a REV-003) e regressiva (**APROVADO**, REV-002 corrigido, sem novos achados) foram arquivadas em `evidence/F00/IAS-BL-F00-002/independent-reviews/`. Os digests identificam as transcrições, não provam autoria ou SHA do código examinado; não são reviews vinculadas a PR no GitHub.
- **Validação vinculada ao commit candidato em 2026-11-17:** `sh scripts/quality.sh` exit `0` com Go `1.27.3 linux/amd64`, Staticcheck `2026.2.2 (0.8.2)`, FMT/VET/Staticcheck e dois builds PASS; SHA-256 dos builds idêntico ao registro acima. A sintaxe POSIX, os 14 testes negativos, SEC-01–SEC-04 e as combinações SEC-05/SEC-06 foram reexecutados com exit `0`. Evidências: `evidence/F00/IAS-BL-F00-002/9bbfe50e0c2f855230bfa1ddfcce04e8b26a67c1/`.
- **Preparação PR-GATE:** `tasks/IAS-EX-F00-002-PR-GATE.md`; registra o commit candidato, inventário, critérios, resultados, achados, rollback e checklist pendente. O plano v0.3 foi incluído no commit candidato; ainda não há número de PR.
- **Vínculo entre revisão e código:** os pareceres registram a revisão em working tree com `HEAD 36f89d2…`; o script não era rastreado nesse HEAD e não há hash próprio do código revisado. A transcrição regressiva descreve a mesma correção presente em `9bbfe507…`; o hash atual do script (`16022079…`) coincide com o do commit de implementação, sem alteração posterior no histórico. Não foi identificada divergência funcional que exija nova revisão; a limitação probatória permanece registrada.
- **Transição `validated` (2026-11-17):** formalizada conforme `14 §3` e `15 §9.3`: critérios aplicáveis de F00-002 comprovados por execução positiva, 14 negativos e SEC-01–SEC-06, com logs Codex no diretório do commit de implementação; transcrições independentes favoráveis arquivadas e confrontadas com o código. Essa transição não aprova o PR-GATE nem substitui revisão/aprovação vinculada ao PR.
- **Arquivamento dos pareceres:** os dois arquivos foram recebidos na área `evidence/F00/IAS-BL-F00-002/independent-reviews/`, lidos integralmente e preservados; `README.md` registra os digests e os limites de autoria e vínculo ao código.
- **Alterações preexistentes preservadas:** no início desta missão, quatro logs versionados do pacote de evidências constavam como deletados na working tree. Não foram restaurados nem incluídos nos commits desta missão; os blobs continuam no HEAD remoto anterior. As transcrições foram adicionadas por caminhos explícitos.
- **Limpeza de evidências antigas:** preservados `/tmp/ias-f00-002-tests.hnyiXM/` (já referenciado acima), `/tmp/ias-f00-002-tests.ICGlkQ/` e `/tmp/ias-f00-002-sec.uiDToC/`. Quatro diretórios de testes supersedidos, dois diretórios de tentativas SEC malsucedidas e o temporário sem marcador deixado pelo teste foram identificados individualmente e removidos com validação de caminho/ownership.
- **Estado Git após o commit candidato:** código e documentos F00-002 registrados em `9bbfe50779d6ed8a9045e52371bb964fa6e03830`; evidências Codex e atualização operacional estão em commit documental separado. Nenhuma alteração funcional entrou no commit candidato.
- **Push:** a branch `chore/ias-bl-f00-002-static-quality` foi enviada para `origin` (`git@github.com:luishenriqs/identity-and-access-server.git`). Após arquivar os pareceres, `git ls-remote` confirmou `1c289a6022b3426b020e7f878ce8237bc11040cf`; `main` permaneceu em `36f89d2f3ecd8b66268b566fd95bcab73cb5a6f1`.
- **Pull Request:** estado atual não verificado; Codex não criou PR nesta missão. O ambiente não possui `gh` nem conector GitHub para consultar ou criar PR. As transcrições não equivalem a aprovação vinculada ao PR. O registro anterior apontava para a criação de PR a partir da branch `chore/ias-bl-f00-002-static-quality` no repositório de origem.
- **Limite do estado:** `validated`; `done`, PR-GATE, merge e Gate F00 permanecem pendentes.
- **PR-GATE e Gate F00:** pendentes.

## 5. Última integração confirmada

**Tarefa:** IAS-BL-F01-001

**Pull Request:** `#7` (histórico)

**Commit de implementação:** `f728b65e6021f442cb1f2e129d28e94f57ad7901`

**Commit de merge:** `6953791ed075ba1657e425e7c457beb8207af663`

**Resultado:** homologação humana em 19/11/2026, integração por merge commit
e validação pós-merge com qualidade, teste unitário sob `-race` e esteira
unitária. Conferir a [evidência pós-merge](../../evidence/F01/IAS-BL-F01-001/6953791ed075ba1657e425e7c457beb8207af663/README.md)
e o [registro da tarefa](tasks/IAS-BL-F01-001.md).

### Histórico das integrações F00

**Tarefa:** IAS-BL-F00-004

**Pull Request:** `#4` (histórico)

**Commit de implementação:** `8761b047a33fd135582aa352cad8db8f5a7d3578`

**Commit de merge:** `625759ec5bfbff71b830acd2fd88a12ce71f8a36`

**Resultado:** R2 independente aprovada e implementação integrada por merge
commit. Qualidade estática, builds, `all` com PostgreSQL real e suíte de
contraprovas passaram no SHA mesclado. O arquivo original B2 preserva os
54 hashes homologados. O [registro da tarefa](tasks/IAS-BL-F00-004.md#integração-e-validação-pós-merge)
referencia as evidências e a ressalva não bloqueante aceita.

**Tarefa anterior:** IAS-BL-F00-003

**Pull Request:** `#3` (histórico)

**Commit de implementação:** f45324047d552ad20829cfe8a6face2dd68d7bc8

**Commit de merge:** 6ca18990fe64184efef216f227be2487663b8189

**Resultado:** validação pós-merge aprovada. Ver seção 10.

**Tarefa anterior:** IAS-BL-F00-002

**Pull Request:** #2

`PR #2` (histórico)

**Commit de merge:**

7ba1850ac10c0839d03e846151b583d7065e94bc

**Branch de implementação:**

chore/ias-bl-f00-002-static-quality

**Resultado:**

F00-002 integrada à `main`; validação pós-merge aprovada no commit acima.
O encerramento operacional e a evidência desta validação foram registrados
em commit documental posterior, discriminado no registro da tarefa.

<!-- Integração anterior preservada no histórico: IAS-BL-F00-001 -->

**Tarefa anterior:** IAS-BL-F00-001

**Pull Request:** #1

`PR #1` (histórico)

**Commit de implementação:**

42b392839a64b7810bea3a766d3468d703c1b06f

**Commit de merge:**

12251200710640b7e5fab742ce2199d4d1d0c1f7

**Branch de implementação:**

chore/ias-bl-f00-001-initialize-go-module

**Arquivos adicionados:**

- go.mod
- cmd/ias/main.go

**Resultado:**

Implementação mínima integrada à main.

O repositório local foi sincronizado com origin/main.

Foi confirmado que o commit de implementação pertence
ao histórico da main, utilizando git merge-base --is-ancestor.

## 6. Próxima atividade prevista

Project Owner homologou o Gate F00 em 18/11/2026, após a R1
independente confirmar os cinco critérios de `14 §5.7`, com zero BLOCKER
e zero MAJOR. A ressalva `IAS-F00-GATE-REV-001` foi aceita como MINOR
não bloqueante. O [encerramento do Gate F00](gates/F00/IAS-F00-GATE-ENCERRAMENTO.md)
registra a decisão, a baseline auditada e as evidências. O [parecer R1](gates/F00/IAS-F00-GATE-REVISAO-INDEPENDENTE-R1.md)
está preservado integralmente.

A F01-001 foi integrada e encerrada conforme o
[registro da tarefa](tasks/IAS-BL-F01-001.md). A próxima atividade prevista
é `IAS-BL-F01-002` — Validação de configuração e mascaramento, conforme
`14 §6.3`. Seu início depende do cartão e da autorização próprios.

## 7. Regras de atualização

Após cada tarefa integrada:

1. Registrar o resultado no arquivo individual da tarefa.
2. Atualizar a tabela de progresso deste documento.
3. Registrar commits e Pull Request associados.
4. Referenciar as evidências disponíveis.
5. Distinguir validações executadas de verificações pendentes.
6. Registrar impedimentos e riscos ainda abertos.
7. Atualizar a próxima atividade prevista.

O registro deve refletir o estado comprovado da implementação,
sem antecipar conclusões.

## 8. Fontes de verdade

Documentação normativa:

- 00 — Decisões canônicas.
- 01 — Requisitos consolidados.
- 02–12 — Documentação especializada.
- 13 — Testes e validação.
- 14 — Backlog por fases.
- 15 — Plano mestre de implementação.

Fontes operacionais:

- Este documento.
- Registros individuais em docs/implementation/tasks/.
- Histórico Git.
- Pull Requests e revisões no GitHub.
- Evidências associadas aos commits.

O histórico Git e os Pull Requests prevalecem para comprovar
o que efetivamente foi integrado ao repositório.

## 9. Encerramento pós-merge — IAS-BL-F00-002

- **Data:** 2026-11-17. **PR:** `#2` (histórico).
- **Commit de merge integrado e testado:** `7ba1850ac10c0839d03e846151b583d7065e94bc`; confirmado como ancestral de `origin/main` antes da validação.
- **Validação:** worktree destacado e limpo em `/tmp/ias-f00-002-postmerge-7ba`, Go `1.27.3 linux/amd64`, GNU findutils `4.8.0`, Staticcheck `2026.2.2 (0.8.2)`. `sh scripts/quality.sh`, `sh -n scripts/quality.sh`, `dash -n scripts/quality.sh`, `git diff --check`, suíte negativa 14/14 e cenários SEC-01–SEC-06: exit `0` em cada execução/harness.
- **Reprodutibilidade:** BUILD-1 e BUILD-2 produziram SHA-256 idêntico `ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992`. SHA-256 do script `16022079ee57bb11dc9492716805209d9d579084fbcb2c35a86b1c068fa34eea`; de `go.mod` `a8b39cf0f97c98239313698760decd3084c1f7b73179219d68a78b4a7c26b8e9`.
- **Evidências:** logs e relatório de execução vinculados ao SHA de merge em `evidence/F00/IAS-BL-F00-002/7ba1850ac10c0839d03e846151b583d7065e94bc/`. Harnesses foram cópias dos procedimentos disponíveis, com apenas a raiz ajustada para o worktree isolado. SEC-01–SEC-03 verificaram diretórios sem escrita e links para arquivo/diretório externos; SEC-04 marcador ausente; SEC-05 sucesso seguido de falha de limpeza (exit 7); SEC-06 falha principal mais falha de limpeza (código principal preservado).
- **Revisão independente:** pareceres inicial e regressivo permanecem arquivados como transcrições em `evidence/F00/IAS-BL-F00-002/independent-reviews/`, com os limites probatórios já registrados. A correção REV-002 foi aprovada na revisão regressiva; REV-001 (necessidade de acesso ao GOPROXY para instalar Staticcheck) e REV-003 (redundância opcional da checagem de `sed`) permanecem como ressalvas operacionais conhecidas, sem falha nas verificações desta validação.
- **Transição:** `validated → done`, com base na integração do PR #2 e aprovação de todas as verificações pós-merge aplicáveis. Isso encerra somente F00-002; não conclui a fase F00.
- **Rastreabilidade documental:** o commit que introduz este registro será identificável pelo histórico Git da `main`; seu SHA é informado no relatório de encerramento, sem autorreferência no próprio commit.


## 10. Encerramento pós-merge — IAS-BL-F00-003

- **Integração:** PR #3, estratégia merge commit. Antes do merge, o GitHub registrou PR sem conflitos, main sem proteção ativa e zero checks obrigatórios, status ou check runs. Os blobs dos 24 caminhos do PR coincidiram com o delta local, incluindo os oito caminhos de implementação.
- **Revisão:** a autoridade humana homologou a R2 Antigravity com parecer APROVAR e zero achados abertos. O registro de homologação consta no pacote de evidências do commit de implementação.
- **Validação pós-merge:** o merge 6ca18990fe64184efef216f227be2487663b8189 continha a mesma árvore do PR verificado. Unitários e integração PostgreSQL com race, qualidade estática, build sem tag, grafo de dependências e checksums do pacote pré-merge foram verificados com sucesso.
- **Evidências:** `evidence/F00/IAS-BL-F00-003/f45324047d552ad20829cfe8a6face2dd68d7bc8/` e `evidence/F00/IAS-BL-F00-003/6ca18990fe64184efef216f227be2487663b8189/`.
- **Transição:** `validated → done`. Na data da integração da F00-003, a esteira de evidências F00-004 ainda estava planejada. As migrations e a integração funcional de persistência pertencem à F01.
