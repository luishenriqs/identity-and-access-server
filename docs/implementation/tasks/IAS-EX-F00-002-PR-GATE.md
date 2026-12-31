# IAS — IAS-EX-F00-002 — Preparação para avaliação do PR-GATE

**Data:** 2026-11-17
**Estado do pacote:** tarefa integrada e encerrada como `done`; validação pós-merge aprovada no commit de merge do PR #2
**Tarefa:** IAS-BL-F00-002 — Configurar qualidade estática
**Plano homologado:** IAS-EX-F00-002 v0.3.0
**Executor:** Codex
**Revisor da implementação:** Antigravity, designado pelo responsável do projeto nesta ordem
**Responsável humano pela integração:** Project Owner

## 1. Baseline e correspondência

| Campo | Estado observado |
|---|---|
| Branch | `chore/ias-bl-f00-002-static-quality` |
| HEAD/base local | `36f89d2f3ecd8b66268b566fd95bcab73cb5a6f1` |
| Commit candidato de código | `9bbfe50779d6ed8a9045e52371bb964fa6e03830` |
| HEAD publicado no início desta missão | `d323e628307ead051dfd016e51b537c5c6c6f030` |
| Commit de pareceres publicado e confirmado | `1c289a6022b3426b020e7f878ce8237bc11040cf` |
| Pull Request | Estado atual não verificado; ferramenta GitHub não disponível nesta sessão |
| Estado operacional | `validated`; PR, checks/revisão vinculados ao PR, PR-GATE e merge pendentes |
| Hash atual de `scripts/quality.sh` | `16022079ee57bb11dc9492716805209d9d579084fbcb2c35a86b1c068fa34eea` |
| Hash de `go.mod` | `a8b39cf0f97c98239313698760decd3084c1f7b73179219d68a78b4a7c26b8e9` |

O código atual foi comparado aos arquivos `seed/scripts/quality.sh` das cópias de teste preservadas em `/tmp/ias-f00-002-tests.ICGlkQ/` e `/tmp/ias-f00-002-sec.uiDToC/`: os hashes coincidem. O candidato `9bbfe50` contém o script com SHA-256 `16022079ee57bb11dc9492716805209d9d579084fbcb2c35a86b1c068fa34eea`. Os pareceres arquivados registram `HEAD 36f89d2…` e não informam hash do script; a revisão regressiva descreve o mesmo comando `find` existente no candidato. O histórico mostra que `9bbfe50` é o único commit que adicionou o script e não há alteração posterior. A associação de conteúdo é consistente, mas não criptográfica.

As transcrições e seus SHA-256 estão em `evidence/F00/IAS-BL-F00-002/independent-reviews/`. Esses hashes identificam os arquivos transcritos, não a autoria Antigravity nem o arquivo de código revisado. O relatório não é uma review vinculada a PR no GitHub.

As evidências Codex foram reexecutadas após o commit candidato e estão arquivadas em `evidence/F00/IAS-BL-F00-002/9bbfe50e0c2f855230bfa1ddfcce04e8b26a67c1/`. O pacote identifica explicitamente o commit de código verificado. O commit documental que arquiva o pacote não substitui validação do SHA integrado após merge.

## 2. Inventário do pacote candidato

| Caminho | Estado no Git desta preparação | Tratamento para o pacote candidato |
|---|---|---|
| `scripts/quality.sh` | Commit candidato `9bbfe50` | Incluído; hash registrado acima. |
| `docs/implementation/STATUS.md` | Modificado em relação ao baseline | Incluído no commit candidato; preserva histórico operacional. |
| `docs/implementation/tasks/IAS-EX-F00-002-plano-executivo-v0.3-proposta.md` | Não rastreado no baseline; plano homologado | Incluído no commit candidato. |
| `docs/implementation/tasks/IAS-EX-F00-002-PR-GATE.md` | Criado nesta tarefa | Incluído no commit candidato; checklist não constitui aprovação do gate. |
| `evidence/F00/IAS-BL-F00-002/<commit>/` | Adicionado após o commit candidato | Logs Codex e matriz de validação associada ao SHA do código; sem relatório Antigravity. |
| `evidence/F00/IAS-BL-F00-002/independent-reviews/` | Transcrições fornecidas nesta missão | Dois pareceres integrais e README com digests e limites probatórios; não são aprovações GitHub. |

Nenhum outro arquivo foi identificado como parte da entrega F00-002. `go.mod`, `go.sum`, `cmd/ias/main.go`, `.gitignore`, código Go e arquivos de CI não foram alterados. Os logs locais em `/tmp` são evidências auxiliares, não arquivos rastreados.

## 3. Implementação e critérios de aceite

O script POSIX `sh scripts/quality.sh` automatiza o preflight, `gofmt -s -l .`, `go vet ./...`, Staticcheck pinado e dois builds com `-trimpath -buildvcs=false` e comparação SHA-256. Os códigos 0 e 2–7, o fail-fast e a limpeza controlada foram preservados. A correção REV-002 usa `find "$resolved_root" -type d -exec chmod u+w {} +`; o fluxo padrão de `find` não segue links simbólicos. REV-001 permanece como limitação operacional não bloqueante: a instalação isolada depende de acesso ao GOPROXY. REV-003 foi tratada com limpeza dos resíduos identificados; a checagem redundante de `sed` permanece como melhoria opcional e não foi refatorada.

| Critério | Resultado e evidência |
|---|---|
| AC-01 — Baseline/escopo | Branch, HEAD, status e inventário registrados nesta preparação; commit candidato `9bbfe50…`. |
| AC-02 — Formatação | Fluxo positivo atual executou `gofmt -s -l .`, exit 0, sem paths listados; negativos de divergência e falha de ferramenta nos logs da regressão. |
| AC-03 — Vet | Fluxo positivo atual executou `go vet ./...`, exit 0; negativo mapeou ferramenta exit 23 para script exit 4. |
| AC-04 — Staticcheck | Fluxo positivo atual confirmou `staticcheck 2026.2.2 (0.8.2)` e zero achados. O revisor não reproduziu a instalação por restrição de rede, conforme relato do responsável; a execução positiva do Codex usou GOPROXY. |
| AC-05 — Build | Dois builds atuais passaram com SHA-256 idênticos: `ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992`. |
| AC-06 — Códigos/cleanup | Regressão negativa reexecutada no commit candidato: 14 casos, exit 0, cobrindo códigos 2–7, hash e limpeza. `negative-suite.log`. |
| AC-07 — Segurança/evidência | SEC-01–SEC-04 reexecutados no candidato; `security-suite.log`. SEC-05/SEC-06 também exercitados pelos dois casos de falha de limpeza em `negative-suite.log`; a transcrição regressiva relata reprodução independente dos seis cenários. |
| AC-08 — Limites | Diff e inventário não apontam mudança funcional, módulos, API ou CI. |
| AC-09 — Governança | Plano homologado; pareceres independentes transcritos e arquivados, consistentes com o script sem alterações posteriores. Evidências de testes associadas ao commit de implementação. PR-GATE, PR e checks vinculados ao PR pendentes. |

### Execuções locais verificadas nesta preparação

- Go `1.27.3 linux/amd64`; `find (GNU findutils) 4.8.0`.
- `sh -n scripts/quality.sh`, `dash -n scripts/quality.sh` e `git diff --check`: exit 0.
- `sh scripts/quality.sh` no candidato: exit 0; Staticcheck `2026.2.2 (0.8.2)`, FMT, VET, Staticcheck, BUILD-1, BUILD-2 e SHA256 passaram. Primeira tentativa em sandbox teve exit 2 por rede bloqueada; repetição com GOPROXY autorizado passou.
- `sh -n scripts/quality.sh` e `dash -n scripts/quality.sh`: exit 0.
- Regressão negativa no candidato: `sh /tmp/ias-f00-002-negative-tests.sh`, exit 0; saída arquivada em `evidence/F00/IAS-BL-F00-002/9bbfe50e0c2f855230bfa1ddfcce04e8b26a67c1/negative-suite.log`.
- Segurança adicional no candidato: `sh /tmp/ias-f00-002-security-tests.sh`, exit 0; saída arquivada em `evidence/F00/IAS-BL-F00-002/9bbfe50e0c2f855230bfa1ddfcce04e8b26a67c1/security-suite.log`.
- As execuções negativas e SEC acima são as execuções locais do Codex. Os pareceres Antigravity são transcrições do responsável; autoria e SHA do código aberto pelo revisor não têm prova criptográfica. Devem acompanhar o PR como contexto, sem serem apresentados como review GitHub.

Os testes unitários de produto, integração PostgreSQL, OpenAPI, migrations e `-race` não foram executados nem são entregáveis deste item instrumental; o plano homologado os reserva a tarefas aplicáveis posteriores. Não há teste de produto Go introduzido por F00-002.

## 4. Revisões e achados

- Plano v0.3.0: Gemini **APROVADO**, conforme registro já existente em STATUS.
- Implementação: Antigravity, revisão inicial **APROVADO COM RESSALVAS NÃO BLOQUEANTES**, conforme relato do responsável.
- REV-001 — instalação do Staticcheck requer rede: não alterado; limitação documentada e fluxo positivo do Codex passou com acesso ao GOPROXY.
- REV-002 — `chmod -R`: corrigido com travessia de diretórios por `find`; revisão regressiva final **APROVADO, sem novos achados**, conforme relato do responsável.
- REV-003 — resíduos/redundância: resíduos identificados foram tratados; verificação redundante de `sed` mantida como melhoria opcional, sem refatoração.
- Revisão inicial: transcrição **APROVADO COM RESSALVAS NÃO BLOQUEANTES**, com REV-001 a REV-003, arquivada.
- Revisão regressiva: transcrição **APROVADO**, REV-002 corrigido e sem novos achados, arquivada; conteúdo consistente com o código atual, sem hash próprio da cópia aberta pelo revisor.

## 5. Rollback

- Antes de integração: encerrar o PR e remover somente os arquivos pertencentes ao pacote F00-002 após revisão do inventário exato; preservar alterações locais preexistentes e arquivos de plano aprovados.
- Após eventual merge autorizado: reverter de forma localizada o commit/PR da tarefa, preservando commits posteriores e revalidando o estado. Não há migrations, dados persistentes ou alteração funcional a reverter.
- A ordem humana de integração de 2026-11-17 autoriza commits, push e PR exclusivos da F00-002; este documento não aprova o PR-GATE por si só. Merge continua condicionado à satisfação dos critérios e à política aplicável.

## 6. Checklist do PR-GATE

Este checklist prepara a avaliação; não aprova o gate.

- [x] Identificador da tarefa, plano homologado, branch, HEAD-base e commit candidato registrados.
- [x] Escopo e inventário local descritos; arquivos não rastreados identificados, incluindo o plano v0.3.
- [x] Execuções positiva, negativa e de segurança do Codex arquivadas sob o commit candidato.
- [x] Pareceres inicial e regressivo arquivados integralmente como transcrições, com hashes dos arquivos e ressalva explícita de autoria/código não criptograficamente comprovados.
- [x] Estratégia de rollback localizada descrita.
- [x] Criar o commit rastreável do candidato e revisar inventário; plano v0.3 incluído.
- [x] Reexecutar validações positivas, negativas e SEC no commit candidato exato; preservar logs Codex.
- [x] Revisar diff staged e confirmar inventário exclusivo da F00-002.
- [x] Enviar a branch para `origin`; HEAD remoto confirmado `d323e628307ead051dfd016e51b537c5c6c6f030`; `main` permaneceu inalterada.
- [ ] Consultar PR existente; se não houver, criar PR com título `IAS-BL-F00-002: configurar qualidade estática` e anexar o contexto das transcrições. Não há CLI/conector GitHub nesta sessão.
- [ ] Confirmar regras/checks no PR e obter eventual review/aprovação vinculada ao PR. `AGENTS.md` e STATUS registram controle processual sem branch protection; a configuração remota não pôde ser consultada nesta sessão.
- [ ] Resolver achados bloqueantes, se houver, e obter aprovação humana explícita de integração.
- [ ] Confirmar rollback e completar a decisão do responsável pelo PR-GATE antes de merge.

**CI externa:** nenhuma plataforma foi selecionada para F00-002; não configurar workflow neste item. A execução local do script não é uma verificação de CI.

**Decisão antes da criação e integração do PR #2 (registro histórico):** F00-002 estava `validated` com evidências de teste do commit de implementação e transcrições favoráveis arquivadas. Naquela preparação, estado de PR, checks e aprovações remotas não puderam ser consultados pelo Codex; `done` e merge não eram declarados.

## 7. Fechamento pós-merge

- **PR integrado:** `#2` (histórico), título `IAS-BL-F00-002: configurar qualidade estática`.
- **Commit de merge confirmado em `origin/main` e testado:** `7ba1850ac10c0839d03e846151b583d7065e94bc`. O commit é ancestral da referência remota `origin/main` no baseline pós-merge.
- **Validação pós-merge (2026-11-17):** realizada em worktree isolado diretamente no SHA de merge. Go `1.27.3 linux/amd64`, GNU findutils `4.8.0`, Staticcheck `2026.2.2 (0.8.2)`.
- **Resultados:** `sh scripts/quality.sh` exit 0 (FMT, VET, Staticcheck, dois builds e comparação SHA-256); `sh -n scripts/quality.sh` exit 0; `dash -n scripts/quality.sh` exit 0; `git diff --check` exit 0; 14/14 testes negativos aprovados; SEC-01–SEC-06 aprovados. BUILD-1/BUILD-2: SHA-256 idêntico `ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992`. SHA-256 do script `16022079ee57bb11dc9492716805209d9d579084fbcb2c35a86b1c068fa34eea` e de `go.mod` `a8b39cf0f97c98239313698760decd3084c1f7b73179219d68a78b4a7c26b8e9`.
- **Evidências pós-merge:** `evidence/F00/IAS-BL-F00-002/7ba1850ac10c0839d03e846151b583d7065e94bc/README.md` e três logs. SHA-256: `quality-positive.log` `d64699cc19db674098184da865c3bd475449111ee08c645510fe3a4b3b22a05b`; `negative-suite.log` `3e16896e2dad7ba9fa7b32bf36447e3ab3ffa33cc3faddf2dc3884d18bcadfef`; `security-suite.log` `299e6042a033cf22063ae7aee784443e41629b1104987bf128a59baee86472db`. O log negativo teve somente espaços finais removidos conforme explicado no README do pacote.
- **SEC detalhado:** SEC-01–SEC-03 comprovaram remoção da árvore autorizada somente leitura sem alterar arquivo/diretório externo apontado por symlink; SEC-04 comprovou que marcador ausente impede travessia `find`/`chmod` e preserva o diretório; SEC-05 confirmou exit 7 em sucesso seguido de erro de limpeza; SEC-06 confirmou preservação do código da falha principal e diagnóstico adicional de limpeza.
- **Limitações e ressalvas mantidas:** instalação isolada do Staticcheck depende de GOPROXY (REV-001); checagem redundante de `sed` permanece melhoria opcional (REV-003). REV-002 foi corrigido e aprovado na revisão regressiva arquivada. As transcrições não são assinaturas criptográficas de autoria/código e não se afirma que sejam reviews vinculadas ao PR. Não foi inventado status de checks do GitHub; a integração do PR #2 e o SHA de merge foram confirmados pelo histórico/ref remota, enquanto a aprovação humana e o contexto das revisões independentes constam nas ordens e registros do projeto.
- **Decisão de encerramento:** PR-GATE considerado satisfeito para esta integração documental e técnica conforme a ordem humana; a validação pós-merge passou no commit integrado. Estado operacional transicionado `validated → done` em STATUS. A tarefa não conclui a fase F00; F00-003 e F00-004 permanecem planejadas.
- **Rastreabilidade documental:** o commit que introduz este fechamento é identificável no histórico Git da `main`; seu SHA é informado no relatório de encerramento, sem autorreferência no próprio commit.
