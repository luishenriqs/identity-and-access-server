# IAS-BL-F00-004 — Preparar esteira de evidências

**Estado operacional** `done`. Bloqueio EVD-13 encerrado, R2 independente aprovada, integração confirmada e validação pós-merge concluída.

**Executor** Codex. **Revisor independente** Antigravity.

**Autorização** DEV-START de Project Owner em 2026-11-18, para o plano IAS-EX-F00-004 v0.2.0 homologado e decisões A, B2 e C.

## Baseline e escopo

- `origin/main` foi confirmado por `git ls-remote origin refs/heads/main` antes e após a rodada em `ffa08c9a15739e1cf81d3d167a967e89485caf8a`. A worktree dedicada `/tmp/ias-f00-004-evidence-pipeline`, inicialmente limpa, está em `feat/ias-bl-f00-004-evidence-pipeline` com esse HEAD.
- A checkout primária permaneceu em `chore/ias-bl-f00-002-static-quality` no HEAD `228307f2b142d89fc5790debe5eeb626da49af0a`, com as mesmas quatro deleções e os mesmos três arquivos não rastreados. A main local permaneceu em `849a974767a711f5583f107018052d3f802ac472`.
- Foram consultadas as cópias normativas em `/home/developer/projects/IAS-Documents`, com ênfase em 09, 12, 13 §6.6 e §9, 14 §§5.4–5.7/F11 e 15 §9. O plano e o handoff pré-DEV-START estavam disponíveis na checkout primária. A síntese documental de R1/R2 estava no plano e no handoff. Os pareceres integrais permanecem indisponíveis nesta execução.
- Os manifestos registram `dirty_worktree=true` porque a implementação foi executada como delta local. Os quatro runs tiveram fingerprints de início e fim iguais ao SHA-256 `7e3bb19def04d931340b347419381e9657e667cd7e95f6aa4484903461938027`. Este digest inclui HEAD, branch, digests do status e do diff, além dos conteúdos não rastreados visíveis ao Git. O SHA de diretório identifica a baseline. `validation/real-run-source.sha256` e `validation/final-source.sha256` identificam o delta correspondente. Após as execuções reais, o script de contraprovas recebeu uma limpeza de espaço final e um teste adicional de `all`. A suíte de contraprovas foi reexecutada.

| Caminho | Delta |
|---|---|
| `scripts/evidence.sh` | Novo. Orquestra o harness, valida JSONL, inventário de pacotes, race, perfis, sanitização, Git e promoção. |
| `scripts/test.sh` | Exportação opt-in por link exclusivo de uma cópia privada após `go test` e antes do cleanup. |
| `scripts/evidence_test.sh` | Novo. Contraprovas em clones e fixtures descartáveis sob `/tmp`. |
| `docs/implementation/tasks/IAS-BL-F00-004.md` | Novo. Cartão, validação e rastreabilidade. |
| `.gitignore` | Duas exceções de cobertura limitadas à árvore F00-004. |

Os registros administrativos são `docs/implementation/STATUS.md` e o pacote em `evidence/F00/IAS-BL-F00-004/ffa08c9a15739e1cf81d3d167a967e89485caf8a/`. O diff confirma a identidade de `scripts/quality.sh`, `go.mod`, `go.sum` e `.github/` com a baseline. O inventário pré-integração confirmou os cinco caminhos homologados e 55 arquivos B2, incluindo o inventário SHA-256.

## Interface, decisões e invariantes

- `sh scripts/evidence.sh unit|integration|all [output_directory]` usa Go 1.27.3 e utilitários do Linux de referência. Sem destino, cria um pacote privado sob `${TMPDIR:-/tmp}`. O destino explícito exige pai canônico seguro, fora da worktree, e precisa estar ausente ou vazio e sob controle do usuário. A publicação é por promoção local com GNU `mv -n -T`, seguida de verificação de inventário e hashes. Os pacotes publicados são preservados pela esteira sem sobrescrita.
- `sh scripts/test.sh unit|integration` preserva a CLI e o contrato anterior. `IAS_TEST_COVERPROFILE` aponta para um arquivo novo em diretório pai absoluto, canônico, privado (`0700`) e do usuário. Falha de cópia com Go exit 0 retorna 2. Se Go falhar, seu exit code permanece e o erro de cópia também é informado.
- As suítes reais da esteira são executadas pelo único harness F00-003, com `GOFLAGS=-count=1` no processo do harness para garantir execução nova. `integration` aplica `-tags=integration`. `all` roda ambas separadamente e usa o conteúdo de `runs/integration/` como canônico. A contraprova com unit reprovado e integration aprovado obteve exit 3 e resultado global `failed`.
- Manifesto v1, JSONL reserializado, cobertura atômica verificada por SHA-256, HTML de `go tool cover` e relatório race são verificados a partir da mesma execução. A detecção considera JSONL e stderr. Estrutura inválida prevalece sobre resultado de teste. Erros de staging, integridade, promoção e cleanup têm exit 5. A CLI e o preflight têm exit 2. Falha de suíte ou race com evidência completa tem exit 3. Evidência inválida tem exit 4. O pacote integral de uma suíte reprovada pode ser publicado com `overall_result=failed`.
- OpenAPI e carga ficam com `producer_required=false`, `not_applicable`, justificativa e fase alvo F11. O tratamento de produtor exigível foi testado pelas funções de estado e bloqueio. A ativação e ingestão real exigem a especificação da fase correspondente.
- B2 foi executada por cópia explícita e verificada para o diretório do SHA. `all/`, `unit/`, `integration/` e `default-unit/` preservam na íntegra seus artefatos, checksums e manifestos originais. `validation/` preserva logs, os seis streams do harness após redação e dois perfis exportados reais. O `SHA256SUMS` externo cobre 54 arquivos, inclusive os manifests e checksums internos, com digest `e33202665ca2ab9eff40f6b4e9844cda8e6e82da65b0158870efeefaaed8f358`. A varredura final examinou 55 arquivos, incluindo o próprio inventário de hashes. Os dois slots da F11 não geraram arquivos.
- A redação de JSONL é estruturada. HTML e texto também passam por redação e todos os arquivos passam por varredura posterior. Os ensaios cobrem os sentinelas e formatos definidos, inclusive codificações em JSON e HTML. A cobertura de padrões não substitui o SEG-06 dos cinco sinks da V1.

## Resultados executados

Os caminhos desta matriz são relativos ao pacote versionável. `validation/commands.log` registra os comandos reais com caminhos expandidos, exit codes e durações observadas. Para EVD-03 a EVD-14, o comando de contraprovas foi `GOCACHE=/tmp/ias-f00-004-gocache sh scripts/evidence_test.sh`, exit 0, com os exits individuais registrados em `validation/evd-negatives.log`.

| ID | Comando e cenário | Resultado observado | Evidência |
|---|---|---|---|
| EVD-01 | `sh scripts/evidence.sh unit <destino>` e execução sem destino | Exit 0 em ambas, 2 pacotes, execução explícita em 2 s | `unit/`, `default-unit/`, `validation/cli.log` |
| EVD-02 | `sh scripts/evidence.sh integration <destino>`; `sh scripts/evidence.sh all <destino>` | Exit 0 em ambas, 3 pacotes na integração, 11 s e 24 s, smoke e teardown PostgreSQL reais | `integration/`, `all/`, `validation/commands.log` |
| EVD-03 | Harness negativo com race Go real e caso em stderr | Exit 3 em ambos. Suítes reais instrumentadas, sem indicação de race | `validation/evd-negatives.log`, `*/race-report.txt` |
| EVD-04 | Teste intencionalmente falho no Go | Go exit 1 preservado, esteira exit 3, manifesto `failed` | `validation/evd-negatives.log` |
| EVD-05 | JSONL malformado, truncado em linha e fronteira, pacotes incompletos, divergência e evento de build | Seis casos exit 4; falha de build estruturada exit 3 | `validation/evd-negatives.log` |
| EVD-06 | Cobertura ausente e corrompida | Ambos exit 4, nenhum pacote publicado | `validation/evd-negatives.log` |
| EVD-07 | Slots indisponíveis nesta fase | Exit 0 e duas entradas `not_applicable` justificadas, sem arquivos fictícios | `all/manifest.json`, `validation/evd-negatives.log` |
| EVD-08 | `TestRequiredProducer` | Estados `not_run`/ `invalid`/ `failed` bloqueiam o resultado; caminho válido exercitado | `validation/evd-negatives.log` |
| EVD-09 | Injeção no JSONL e stderr, prova de HTML e verificação de residual no manifesto | Texto útil preservado, conteúdo sensível redigido ou bloqueado | `validation/evd-negatives.log`, `validation/sanitization.log` |
| EVD-10 | Destino ocupado, symlinks, vazio próprio e concorrência | Exits 2/5 nos conflitos, dados do concorrente preservados, destino vazio próprio aceito | `validation/evd-negatives.log` |
| EVD-11 | Alteração após hashing e após promoção em fixture | Verificador rejeitou alteração. Destino adulterado removido, exit 5 | `validation/evd-negatives.log` |
| EVD-12 | Permissão, falha de promoção injetada, TERM e cleanup com diretório sem acesso | Exit 5, sem pacote aprovado. Fixture de cleanup identificou e removeu apenas recurso próprio | `validation/evd-negatives.log` |
| EVD-13 | Checkout inicialmente suja, conteúdo não rastreado alterado e HEAD movido | Dirty declarado e as duas mutações retornaram exit 4 | `validation/evd-negatives.log`, manifestos |
| EVD-14 | Harness original e atual, sem e com exportação, nos dois modos; `sh scripts/quality.sh` | Seis execuções reais exit 0. Ciclos equivalentes, perfis diretos idênticos e teste de precedência aprovados. Qualidade exit 0 | `validation/harness/`, `validation/harness-regression.log`, `validation/quality.log` |

| Upstream ou invariante | Comprovação |
|---|---|
| F00-003, PR #3 / merge `6ca18990fe64184efef216f227be2487663b8189` | Harness preservado. Testcontainers e módulo PostgreSQL v0.45.0 e pgx v5.13.0. 22 ciclos de teste não-output em cada modo unit e 56 em cada modo integration, iguais aos da baseline reexecutada. |
| Toolchain e banco | Go 1.27.3 linux/amd64 com CGO, Docker CLI/Engine 29.1.3, `postgres:16-alpine` com digest registrado. Staticcheck 2026.2.2 (0.8.2), FMT, VET e dois builds com o mesmo SHA-256. |
| Artefatos e B2 | `sha256sum --strict --check SHA256SUMS` exit 0 nos quatro pacotes originais e no arquivo agregado. Os quatro arquivos canônicos de `all` coincidem byte a byte com `runs/integration/`. |
| Limite de versionamento | `git check-ignore --no-index -q` retornou 1 para a cobertura na árvore F00-004, inclusive aninhada, e 0 para os controles fora dela ou com outra extensão. |
| Sintaxe e escopo | `sh -n` exit 0 nos três scripts e `git diff --check` exit 0. CLI inválida, argumentos excedentes e destino interno retornaram exit 2. |

## Revisão, riscos e rollback

Antigravity emitiu parecer favorável com ressalva não bloqueante, conforme decisão comunicada por Project Owner em 2026-11-18. A revisão confirmou zero BLOCKER, zero MAJOR, conformidade EVD-01 a EVD-14, os 54 hashes e o change budget. A ressalva MINOR `IAS-F00-004-IMPL-REV-001`, sobre portabilidade em determinados user namespaces, foi aceita sem correção nesta tarefa. Luís homologou a implementação e autorizou a integração via PR. O vínculo técnico do candidato é o inventário B2 e `validation/final-source.sha256`. O parecer foi comunicado fora do GitHub. A revisão e a homologação se referem ao candidato validado sobre o delta local. O F00-GATE é tratado em ato próprio.

As falhas de disco e publicação foram injetadas em fixture. A política de sanitização é baseada em padrões e sentinelas. As evidências ligam os resultados a uma baseline e ao hash do delta local; a revisão deve verificar essa vinculação antes de autorizar integração.

Para rollback pré-integração, preservar o pacote verificado se necessário para auditoria, descartar apenas o delta nominal e os registros locais autorizados da F00-004 na worktree dedicada e tratar separadamente a remoção da worktree e da branch. A checkout primária não participa do rollback.


## Bloqueio de integração reproduzido no candidato commitado

- A validação original foi executada com o delta local sobre `ffa08c9a15739e1cf81d3d167a967e89485caf8a`. Para verificar o comportamento após o commit, o mesmo delta preparado no índice foi materializado no commit descartável `b6ce9a311409992bcaea508e0aef4db50a0bd088`, fora da branch oficial. O comando `GOCACHE=/tmp/ias-f00-004-gocache sh scripts/evidence_test.sh` retornou `1` em EVD-13. EVD-14 ficou fora do restante dessa execução. Seu resultado original e a regressão real do harness permanecem no B2.
- A fixture sobrescreve `scripts/test.sh` e tenta `git checkout --detach HEAD^`. Após o commit da implementação, o arquivo também difere no pai. Git recusou a operação para preservar a edição local da fixture e manteve o HEAD. A esteira retornou `4` pela ausência de JSONL, com `git=passed`. A asserção de `git=invalid` falhou corretamente.
- Uma contraprova isolada moveu apenas o HEAD destacado com `git update-ref --no-deref HEAD`, sem trocar os arquivos da fixture. A esteira confirmou `git=invalid`, retornou `4` e manteve o destino ausente. Naquele preflight, a integração ficou suspensa para correção e revisão independente da fixture. A ressalva aceita de user namespaces é um achado separado.
- O log da suíte está em `/tmp/ias-f00-004-commit-preflight.Lm4frUnr/evd-committed.log` (SHA-256 `7519f1f43b93e6497970811d340ba27361269bbb49c6e465bd7d2250ecb3d31f`). A reprodução isolada está em `/tmp/ias-f00-004-evd13-diagnosis.Us7U28X8/reproduction.log` (SHA-256 `646f8b9888fb2101a00d2ea36e9255ddb1e077ea41e3948832a2d20a3dc8adaf`).
- A higiene do diff passou para código e documentação. O diff integral acusa espaços finais em nove HTMLs ou relatórios race gerados. Os 55 blobs B2 conferiram byte a byte. A preservação integral B2 mantém esses bytes e os 54 hashes homologados.
- Durante a suspensão, a branch oficial manteve o HEAD de baseline e as operações de integração ficaram por executar.


## Saneamento da fixture EVD-13

- A fixture usa `git update-ref --no-deref HEAD` no clone descartável e exige HEAD destacado e o SHA original esperado. A operação troca o HEAD sem substituir os arquivos já preparados. O cenário `mutate` continua separado. Sua edição de `scripts/evidence.sh` é restaurada antes de `move_head`.
- Nos dois contextos, a asserção confirmou o SHA de destino, diferente do inicial, além de harness exit `0`, `unit_jsonl=passed`, `unit_coverage=passed`, `git=invalid`, exit `4` da esteira e ausência de publicação. A fixture restaura o HEAD destacado após as asserções.
- `GOCACHE=/tmp/ias-f00-004-gocache sh scripts/evidence_test.sh` retornou `0` na baseline com delta local, copiando o candidato a partir de `ffa08c9a15739e1cf81d3d167a967e89485caf8a`. A contraprova moveu o HEAD para `6ca18990fe64184efef216f227be2487663b8189`.
- O mesmo comando retornou `0` no candidato descartável `50113b2a9495950de0fc15891916567cacda34fc`, cujo pai é a baseline original. A contraprova moveu o HEAD para esse pai. O diff desse candidato contra o commit descartável do preflight anterior contém apenas `scripts/evidence_test.sh`.
- Diff exato em `/tmp/ias-f00-004-evd13-fix.VWykPij6/evd13.patch` (SHA-256 `60840e9357a59c2e1fb8c7be9551d44536751055cead0e723ed2bc7f82977429`). Logs integrais em `/tmp/ias-f00-004-evd13-fix.VWykPij6/evd-local.log` (SHA-256 `21d44ab0c74a0fa9a54d577ead6e80cdc6e2472296dd4e6aa51acbe2778197e3`) e `/tmp/ias-f00-004-evd13-fix.VWykPij6/evd-committed.log` (SHA-256 `8fc6cb5e2eacfac58a6807492b7ee7ccd7563c50fc404bce4112b8ef40c18ba3`). O script corrigido tem SHA-256 `5a7df1c4359ba43b0ba573fd77d50d671c2074c3845f985d5d9eb5b0c98c1362`.
- O código de produção da esteira, o harness F00-003, o `.gitignore` e os 54 hashes B2 preservam o material homologado. Antigravity aprovou a revisão regressiva independente R2, com REG-01 a REG-07 conformes e zero BLOCKER, MAJOR ou MINOR. O resultado `git=invalid` aparece no diagnóstico do caminho sem publicação, conforme esclarecimento editorial. Project Owner autorizou a integração após o encerramento do bloqueio EVD-13. A ressalva `IAS-F00-004-IMPL-REV-001`, sobre user namespaces, permanece aceita e não bloqueante.


## Integração e validação pós-merge

- A integração homologada ocorreu pelo `PR #4` (histórico), com merge commit. A baseline era `ffa08c9a15739e1cf81d3d167a967e89485caf8a` e a branch era `feat/ias-bl-f00-004-evidence-pipeline`. O commit de implementação `8761b047a33fd135582aa352cad8db8f5a7d3578` e a baseline são os dois pais do commit integrado `625759ec5bfbff71b830acd2fd88a12ce71f8a36`. A árvore do merge coincide com a árvore do candidato homologado.
- O PR-GATE confirmou o inventário de 61 caminhos, o SHA e a árvore remota, a possibilidade de merge, a revisão R2 independente e a autorização humana comunicadas fora do GitHub. A plataforma não apresentou checks, workflows ou reviews vinculados ao PR. O endpoint de branch reportou proteção clássica desativada e o repositório habilitava merge commits. A ressalva `IAS-F00-004-IMPL-REV-001`, sobre user namespaces, permanece aceita e não bloqueante.
- Validação sobre worktree limpa com HEAD destacado no commit integrado. `sh scripts/quality.sh` retornou `0` em 16 s, incluindo os dois builds com SHA-256 `ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992`. `sh scripts/evidence.sh all <destino>` retornou `0` em 14 s, com unitários e integração PostgreSQL real via Testcontainers. As duas suítes reportaram ausência de race e reconfirmaram a integridade Git. O manifesto marcou `dirty_worktree=false`.
- `GOCACHE=/tmp/ias-f00-004-gocache sh scripts/evidence_test.sh` retornou `0` no commit de implementação e novamente após o merge, em 18 s na rodada pós-merge. EVD-13 mudou efetivamente o HEAD da fixture e confirmou `git=invalid`, exit `4` e ausência de publicação. Go 1.27.3 linux/amd64, Docker Engine 29.1.3 e PostgreSQL `16-alpine` constam do pacote validado.
- [Evidências pós-merge](../../../evidence/F00/IAS-BL-F00-004/625759ec5bfbff71b830acd2fd88a12ce71f8a36/) preservam o pacote `all` integral, os logs e 24 hashes verificados. SHA-256 do inventário externo `8662533e7f59fd9df1b1be63f1d4cebb8d5cd2441ec24cc4f22355a5be1d1a72`. O [arquivo B2 original](../../../evidence/F00/IAS-BL-F00-004/ffa08c9a15739e1cf81d3d167a967e89485caf8a/) permaneceu byte a byte e seus 54 hashes foram revalidados.
- A F00-004 está encerrada. O Gate F00 é tratado em ato próprio. Eventual reversão da implementação integrada exige PR próprio.
