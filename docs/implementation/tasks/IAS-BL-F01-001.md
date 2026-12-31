# IAS-BL-F01-001 — Parser e schema de configuração estática

- **Estado operacional:** `done`, homologada, integrada e validada pós-merge em 19/11/2026.
- **Executor:** Codex, designado por Project Owner. DEV-START concedido expressamente em 19/11/2026.
- **Plano homologado:** `IAS-EX-F01-001-v0.2.0-proposta.md`, SHA-256 `b69be4d12b523c1e297f7f757d24812765f6bdfca887bfb816508f2e602848f6`. A ordem humana registra o fechamento da R2 do plano com 4/4 achados resolvidos e zero novos achados ou regressões.
- **Baseline:** `b352fa28ea775580ce280b47cb4816faa15e2b96`, confirmada em `origin/main` e no GitHub. Gate F00 homologado em 18/11/2026.
- **Branch e worktree:** `feat/ias-bl-f01-001-config-parser`, em `/tmp/ias-f01-001-config-parser`. O HEAD de partida foi a baseline. As revisões independentes R1 e R2 da implementação foram concluídas.
- **Fontes centrais:** documento 11 §§3.7.1–3.7.4, documento 14 §6.3, documento 15 §13.2 e documento 13 §§3.2 e 9.1.

## Escopo entregue

| Arquivo | Responsabilidade |
|---|---|
| `internal/config/schema.go` | Schema tipado, catálogo de 31 folhas, 13 defaults e metadados de override e proveniência |
| `internal/config/load.go` | Seleção por `IAS_CONFIG_FILE`, pipeline de leitura e aplicação dos 20 overrides |
| `internal/config/json.go` | Leitura estrita por tokens, Unicode, tipos, duplicatas e consumo integral |
| `internal/config/load_test.go` | Seleção, precedência, presença, overrides, determinismo e não vazamento |
| `internal/config/json_test.go` | Contraprovas do schema e do parsing estrutural |

O orçamento de cinco arquivos Go foi usado integralmente. O parser retorna a configuração tipada com origem `none`, `default`, `file` ou `override` em cada folha. Referências de segredo permanecem opacas. A validação semântica do documento 11 segue para F01-002 e a resolução de segredos para F01-003. O delta operacional contém este registro e o STATUS. O ponto de entrada, o módulo e os scripts foram conferidos contra a baseline.

## Validação inicial da implementação

Ambiente Ubuntu 22.04.5 LTS em WSL2, Go 1.27.3 linux/amd64, CGO habilitado. A esteira unitária registrou 16 testes de primeiro nível da matriz, com cobertura de 165/171 statements (96,5%) em `internal/config` e sem corrida detectada.

| Cenário | Resultado e evidência |
|---|---|
| P01–P02 | PASS. Exemplo do documento 11, 13 defaults exatos, prioridade dos valores explícitos e referências opacas |
| P03–P04 | PASS. 20 overrides aceitos e verificados, substituição de array integral e preenchimento de folha omitida |
| P05 | PASS. Quatro origens, objetos ausentes/vazios, resultados idênticos sob execução paralela |
| N01–N03 | PASS. Seleção ausente, relativa, ilegível, diretório e duplicada, JSON inválido/UTF-8 e versão |
| N04–N06 | PASS. Duplicatas inclusive com escape equivalente, chaves desconhecidas e `null` |
| N07–N08 | PASS. Tipos estritos, fração, expoente e limites de `int64`. Override válido preserva a rejeição estrutural do arquivo inválido |
| N09–N10 | PASS. 11 folhas imutáveis, nomes grafados incorretamente, objetos e valores de override inválidos |
| SEC01 | PASS. Erros de arquivo, seletor, versão e override omitiram DSNs e sentinelas das entradas sintéticas |
| REG01 | PASS nas verificações listadas abaixo. Associação das evidências ao SHA de implementação pendente |

| Comando | Resultado |
|---|---|
| `go test -race ./...` | PASS, exit 0. `internal/clock` e `internal/config` |
| `gofmt -s -l .` e `go vet ./...` | PASS, exit 0 em ambos. Nenhuma divergência de formatação |
| `sh scripts/quality.sh` | FAIL inicial, exit 2 por bloqueio de DNS/socket do sandbox. PASS na repetição autorizada, exit 0, Staticcheck 2026.2.2 (0.8.2) e builds com SHA-256 idêntico `ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992` |
| `sh scripts/evidence.sh unit` | PASS, exit 0. JSONL, cobertura, relatório de corrida e manifesto. `sha256sum -c SHA256SUMS` verificou 5/5 itens |
| PostgreSQL e Docker | NOT_EXECUTED. Integração de banco fora do escopo do parser estático |

## Evidência inicial e rollback

Evidência **provisória** em `/tmp/ias-f01-001-evidence-provisoria.lfLdXzMa/`. Consultar `FONTE-SHA256SUMS`, `matriz-unit.log`, `quality.log`, `race.log` e o pacote `unit/`. O campo `task_id` do manifesto bruto identifica a esteira F00-004. Seu `commit_sha` registra o HEAD da baseline, com `dirty_worktree=true` e fingerprint igual antes e depois da execução sobre o código candidato. O inventário de fonte identifica os cinco arquivos submetidos a teste. Após um commit autorizado, regenerar e arquivar em `evidence/F01/IAS-BL-F01-001/<SHA>/`.

Para a revisão independente, verificar catálogo contra o documento 11, limites lexicais, aplicação de defaults e overrides e ausência de valores de entrada nos diagnósticos. Na worktree indicada, executar `sha256sum -c /tmp/ias-f01-001-evidence-provisoria.lfLdXzMa/FONTE-SHA256SUMS` e conferir os resultados da matriz no JSONL. A revisão da implementação e o gate humano posterior condicionam o avanço. Antes do merge, o rollback consiste em interromper o uso da branch isolada e preservar as evidências. A checkout primária permanece preservada.

## Saneamento da revisão independente R1 da implementação

Parecer de referência: [R1 da implementação](IAS-F01-001-IMPLEMENTACAO-REVISAO-INDEPENDENTE-R1.md), SHA-256 `00a96ea145f218833bfc74a01bcc79822831e75cefc1fcc26781b5b55e6ae165`. A revisão R2 de planejamento arquivada nesta pasta é anterior à R2 regressiva da implementação.

| Achado | Correção e evidência |
|---|---|
| `IAS-F01-001-IMPL-REV-001` | `TestLoadUsesProcessEnvironment` chama `Load()` com JSON temporário e `t.Setenv`. O teste roda em série e restaura as variáveis de override herdadas. Cobertura de `Load` em 100% |
| `IAS-F01-001-IMPL-REV-002` | Dois casos em `TestN02JSONSyntax` rejeitam barra invertida final e escape Unicode truncado. Cobertura de `validUnicodeEscapes` em 100% |
| `IAS-F01-001-IMPL-REV-003` | Linha da F01-001 inserida na Seção 4 do STATUS. O estado permanece `implemented` |
| `IAS-F01-001-IMPL-REV-004` | Cinco documentos de governança copiados para a worktree com SHA-256 coincidente em origem e destino |

Go 1.27.3 linux/amd64. Unitários, `go test -race ./...`, formatação e `go vet ./...` passaram com código 0. A suíte unitária registrou 98,2% em `internal/config` e o detector de corrida não reportou ocorrências. A primeira execução de `quality.sh` retornou 2 por restrição de rede do sandbox. A repetição autorizada retornou 0, com Staticcheck 2026.2.2 (0.8.2) e dois builds com SHA-256 idêntico. A esteira `sh scripts/evidence.sh unit` retornou 0. Integração PostgreSQL ficou fora do escopo.

Evidência provisória do saneamento em `/tmp/ias-f01-001-saneamento-r1-provisorio.eaCvzuio/`, com `FONTE-SHA256SUMS`, `DOCUMENTOS-SHA256SUMS`, logs e pacote `unit/`. Os cinco arquivos Go continuam sendo o inventário total. Apenas os dois arquivos de teste mudaram em relação aos hashes auditados pela R1. As evidências anteriores permanecem arquivadas no diretório indicado na seção anterior. O SHA do manifesto representa a baseline, pois o commit de implementação depende de gate posterior. Para a R2 independente, conferir os quatro achados, os hashes e os resultados a partir da worktree da tarefa.


## Homologação da implementação

O [parecer regressivo R2 da implementação](IAS-F01-001-IMPLEMENTACAO-REVISAO-REGRESSIVA-R2.md)
registra quatro achados R1 resolvidos e zero achados abertos. O SHA-256
do parecer preservado é `1cd2bcad36f710961072372249584f0e63f1d0856308bc220beaea6223739759`.
Project Owner homologou a implementação e autorizou a integração
em 19/11/2026. A geração de evidências vinculadas ao commit e a conferência
do PR são etapas da integração autorizada.


## Validação do commit de implementação

O commit `f728b65e6021f442cb1f2e129d28e94f57ad7901` foi validado em worktree limpa com Go 1.27.3.
Formatação, vet, unitários com `-race`, qualidade estática e esteira unitária
passaram. A cobertura de `internal/config` foi 98,2%, com 17 testes de topo.
A [evidência definitiva do commit](../../../evidence/F01/IAS-BL-F01-001/f728b65e6021f442cb1f2e129d28e94f57ad7901/README.md)
registra comandos, limites e checksums. O rollback por integração, se necessário
após o merge, é realizado por PR de reversão do merge autorizado. A tarefa
envolve somente código Go, registros e evidências, sem migração de dados.


## Integração e validação pós-merge

- **PR:** `#7` (histórico), integrado por merge commit em 19/11/2026 às 14:05:01 UTC.
- **Implementação:** `f728b65e6021f442cb1f2e129d28e94f57ad7901`. **Head conferido no PR:** `027ec1fe08eb94f20ff62a10d5a4060747bd5c3a`. **Merge:** `6953791ed075ba1657e425e7c457beb8207af663`.
- **Conferência antes do merge:** os 30 caminhos do PR coincidiram com o inventário local, inclusive os blobs. O GitHub mostrou `main` sem proteção ativa, zero checks obrigatórios e zero check runs, workflows ou status de commit.
- **Validação do SHA integrado:** a árvore coincidiu com a do PR. Testes unitários com `-race`, formatação, vet, Staticcheck e builds reproduzíveis passaram. A esteira `unit` passou com 98,2% de cobertura em `internal/config` e zero corridas detectadas. [Evidências pós-merge](../../../evidence/F01/IAS-BL-F01-001/6953791ed075ba1657e425e7c457beb8207af663/README.md).
- **Continuidade:** a F01 permanece em andamento. A próxima tarefa prevista é `IAS-BL-F01-002`, sujeita ao cartão e à autorização próprios.
