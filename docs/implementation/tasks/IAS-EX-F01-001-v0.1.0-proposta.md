# IAS — Plano executivo F01-001 — Parser e schema de configuração estática

**Versão:** 0.1.0-proposta  
**Data:** 2026-11-19  
**Classificação:** documento operacional persistente, candidato à revisão independente  
**Destino proposto após revisão e aprovação:** `docs/implementation/tasks/IAS-EX-F01-001-v0.1.0-proposta.md` (pasta existente)  
**Modo:** elaboração e preparação para revisão; **não autoriza implementação**  
**Gate vigente:** F00 homologada; planejamento F01 autorizado; DEV-START F01-001 pendente  
**Responsável pelo gate:** humano  
**Executor de código:** ainda não designado; Codex e Antigravity atuaram apenas no preflight/análise preventiva.

## 1. Baseline e fontes

- GitHub `origin/main`: `b352fa28ea775580ce280b47cb4816faa15e2b96`, PR #6, conforme consulta do Codex e verificação da instância coordenadora.
- F00 encerrada por decisão humana de 2026-11-18. `docs/implementation/STATUS.md` e `docs/implementation/gates/F00/IAS-F00-GATE-ENCERRAMENTO.md` confirmam.
- Checkout primária **não está** na baseline: `chore/ias-bl-f00-002-static-quality`, HEAD `228307f2b142d89fc5790debe5eeb626da49af0a`. `main` local antiga `849a974767a711f5583f107018052d3f802ac472`; quatro exclusões preexistentes e três documentos F00 não rastreados. Sete registros antigos de worktree marcados prunable. Preservar todos; não executar limpeza destrutiva.
- Arquivos normativos aprovados: `00` v4.4.0, `01` v2.6.0-proposta, `06` v1.3.1-proposta, `09` v1.2.0-proposta, `11` v0.2.0-proposta, `13` v1.0.0, `14` v0.2.4 e `15` v1.0.0. Sufixos `-proposta` nos documentos 01/06/09/11 foram preservados após aprovação humana e não invalidam sua vigência.
- Autoridade: `00` > `01` > especializados aplicáveis > `13` > `14` > `15` > README. Referências centrais: `11 §§3.1–3.7`, especialmente `3.7.1–3.7.4`; `14 §6.3`, `15 §13.2`, `13` para qualidade/evidências.
- AI Memory foi consultada pelo Codex com escopo explícito do repositório e continha registros históricos da F00; não substitui Git ou documentos aprovados.

## 2. Objetivo e invariantes

Entregar pacote Go reutilizável e testável para ler **configuração estática por instância**, sem abrir conexões nem iniciar servidor: `IAS_CONFIG_FILE` (caminho absoluto) → estrutura JSON UTF-8 schema `"1"` validada → defaults de propriedades omitidas → overrides `IAS_CFG__*` autorizados → representação tipada resultante com proveniência lógica (`default`, `file`, `override`).

Invariantes positivos:

1. Catálogo fechado de **31 propriedades folha**, com **11 não sobrescrevíveis** e **20 passíveis de override**, conforme **tabela literal** de `11 §3.7.1`; **13 defaults** explícitos. Uma contagem anterior de 32 no relatório preventivo é erro de enumeração e não altera o catálogo.
2. Campos conhecidos, tipos exatos, ausência/presença e `schema_version = "1"` identificados antes de defaults e overrides. Valores presentes inválidos no arquivo não podem ser encobertos por override.
3. JSON com uma única raiz objeto, UTF-8 válido, sem comentários, duplicidade de chaves em qualquer profundidade, `null` em qualquer posição, propriedades extras, coerção implícita, integers com fração/expoente ou conteúdo extra após a raiz.
4. `IAS_CONFIG_FILE` obrigatório e absoluto, sem busca por fallback, `include`, expansão de variáveis ou interpolação de shell.
5. Overrides aceitam **somente** as 20 variáveis construídas literalmente a partir da tabela `11 §3.7.1`: prefixo `IAS_CFG__` + caminho em maiúsculas, separadores `__`. Qualquer `IAS_CFG__*` desconhecida, com case incorreto ou tentando campo imutável falha. Valor deve ser **um único JSON válido do tipo da propriedade**; arrays substituem integralmente; sem merge por índice.
6. Defaults aplicam-se somente quando a propriedade correspondente foi omitida; não converter `null` em ausência. Campos obrigatórios supríveis via override só são exigidos no passo semântico apropriado da F01-002.
7. Entrada igual produz configuração e proveniência iguais. Não reordenar/normalizar silenciosamente strings; erros não podem revelar dados fornecidos de caráter potencialmente secreto.
8. Configuração estática não contém dados de domínio, seleção de chaves persistidas ou material secreto em claro. Referências `env:`/`file:` permanecem **strings opacas nesta tarefa**; resolução e inspeção de conteúdo pertencem à F01-003.

Invariantes negativos: sem multi-tenancy, hot reload, config no PostgreSQL, CLI pública, endpoint HTTP, resolução de segredos, novos knobs, defaults ou validações que alterem contratos superiores.

## 3. Delimitação entre F01-001, F01-002 e F01-003

| Aspecto | F01-001 — este plano | F01-002 — posterior | F01-003 — posterior |
|---|---|---|---|
| Parsing | JSON/UTF-8 e schema fechado, recusa de desconhecidos, duplicados, `null`, tipos e integers não canônicos | Não reimplementar parser; suíte regressiva de integração do validador | Não aplicável |
| Precedência | Defaults, arquivo, overrides tipados, proveniência segura | Verificar configuração **efetiva** e sua consistência | Não aplicável |
| Política de parâmetros | Bloqueio estrutural de override para campos imutáveis | Faixas, formatos/gramáticas, obrigatoriedade por modo, URI/CIDR, enums e regras cruzadas | Validar material secreto resolvido |
| Segredos | Guardar **referências**, sem resolver | Diagnóstico e mascaramento da configuração; não ler segredos | Ler `env:`/`file:`, controles, validação criptográfica/material e custódia |
| Runtime | Sem startup, DB, HTTP, migração | Validação apropriada ao modo, sem infraestrutura funcional posterior | Sem persistência de segredos |

**Triagem ANL-001:** sobreposição de redação em `14 §6.3` é real, mas não exige alteração canônica. Este plano propõe que **rejeição estrutural de campos desconhecidos e da allowlist ocorra já em F01-001**, pois `11 §3.7.2` exige que venha antes de defaults/overrides. F01-002 deve reutilizar esse controle, acrescentando verificação semântica e mascaramento. Essa repartição é **proposta operacional a ser homologada com o plano**; não elimina critério de aceite futuro da F01-002.

**`instance.configuration_revision`:** nesta tarefa, representar string obrigatória e imutável a override; verificação semântica de não vazio/controles e correspondência operacional ao conjunto efetivo pertencem à F01-002 e ao procedimento de rollout. Não inventar hash/formato obrigatório.

## 4. Inventário e change budget proposto

- **Arquivos de código autorizáveis após o gate**: criar exclusivamente dentro de `internal/config/` até **cinco arquivos `.go`** (schema/tipos, loader/parser, funções auxiliares necessárias e respectivos testes). Nomes finais devem ser declarados no preflight do executor antes da edição, conforme o plano aprovado; nenhum arquivo fora desse diretório pode mudar sem gate específico.
- **Dependências:** nenhuma nova; somente standard library Go. `go.mod`, `go.sum`, `cmd/ias/main.go` e scripts existentes **inalterados**.
- **Banco:** zero SQL, zero migrations, zero tabelas/índices/constraints.
- **HTTP:** zero rotas/endpoints, zero alterações de contrato.
- **Documentação/evidências operacionais:** registro do item em `docs/implementation/tasks/IAS-BL-F01-001.md` e arquivos de evidência em `evidence/F01/IAS-BL-F01-001/<SHA>/` após execução autorizada, conforme convenções da esteira. Se o registro ainda não existir, criá-lo como artefato operacional; não alterar documentos normativos 00–15. Esses artefatos de rastreabilidade não contam no teto de cinco `.go`.
- **Branch de implementação:** criar branch exclusiva a partir de `origin/main` validada no DEV-START, em checkout/worktree isolada para preservar a checkout primária. Sugestão `feat/ias-bl-f01-001-config-parser`; nome operacional a constar na ordem de implementação. Não executar `git worktree prune`, `reset --hard`, limpeza, sincronização destrutiva, force push ou incorporação de alterações preexistentes.

## 5. Abordagem técnica proposta (não normativa)

1. Declarar modelo tipado para as 31 propriedades, preservando distinção entre omitido, explicitamente presente e default; evitar tipos ou exports sem consumidor claro.
2. Introduzir validação estrutural tokenizada antes da conversão tipada. `encoding/json` sem verificação própria **não** rejeita duplicidade e pode aceitar `null` silenciosamente em structs; usar `json.Decoder`/`UseNumber`, estado por objeto e verificação explícita de cada token. Detectar UTF-8 inválido antes da decodificação.
3. Aplicar os 13 defaults da tabela literal somente em omissões.
4. Carregar conjunto de overrides `IAS_CFG__*`, validar allowlist e valor JSON tipado com consumo integral; não ler o valor de `env:` nem arquivo `file:` referenciado.
5. Disponibilizar API Go interna mínima para receber caminho e ambiente injetável em testes, com wrapper de seleção por `IAS_CONFIG_FILE` quando necessário. Evitar estado global mutável para permitir testes determinísticos com `-race`.
6. Registrar proveniência **sem expor segredos**. Não implementar renderizador de configuração nem mensagens de dump na F01-001.

## 6. Testes e critérios de aceite

| ID | Contraprova / evidência exigida |
|---|---|
| P01 | Arquivo mínimo de `11 §3.7.4` com os 13 defaults exatos; sem resolução de segredos |
| P02 | Valor explícito do arquivo prevalece sobre o default |
| P03 | Override válido prevalece sobre arquivo/default em cada uma das 20 propriedades autorizadas |
| P04 | Override de array substitui integralmente; campo obrigatório ausente com override permitido é representado |
| P05 | Proveniência `default/file/override` estável por propriedade; entradas idênticas geram resultados idênticos |
| N01 | `IAS_CONFIG_FILE` ausente, vazio, relativo, ilegível, apontando para diretório ou múltiplas fontes: recusa |
| N02 | UTF-8 inválido, raiz não objeto, comentários, JSON truncado, trailing comma e trailing data: recusa |
| N03 | `schema_version` omitido, diferente de `"1"`, número ou `null`: recusa |
| N04 | Duplicatas de chave na raiz e em objetos aninhados: recusa |
| N05 | Campo desconhecido em qualquer nível, objeto não aprovado e chave literal contendo ponto: recusa |
| N06 | `null` inclusive em campo opcional, objeto ou elemento de array: recusa |
| N07 | Tipos incorretos, coerção, integer com `1.0` ou `1e2`: recusa |
| N08 | Erro de arquivo permanece erro mesmo com override válido para o mesmo campo |
| N09 | As 11 propriedades imutáveis, typo/case e override de objeto inteiro via `IAS_CFG__*`: recusa |
| N10 | Override de string sem aspas JSON, vazio, `null`, fração/expoente, array de tipo errado ou valores concatenados: recusa |
| SEC01 | Nenhum erro contém DSN, valor de campo, conteúdo de variável secreta ou outro material sensível presente em fixture-sentinela |
| REG01 | `go test -race ./...`, formatação, vet e quality.sh conforme ambiente e esteira; scripts originais não modificados |

Aceite: execução real dos testes aplicáveis e evidência vinculada ao SHA da implementação; `go test -race`, quality gate e scripts devem ser reportados **como PASS, FAIL ou NOT_EXECUTED com razão**. Não afirmar full quality se Staticcheck estiver inacessível. **Docker indisponível no preflight Codex:** integração PostgreSQL é **não aplicável** ao parser estático, sem transformar a ausência de Docker em sucesso de integração. Preservar evidências, inventário/diff, relatórios de cobertura quando aplicáveis e revisão independente.

## 7. Riscos e interrupções

- **MAJOR técnico evitável:** uso ingênuo de `encoding/json` aceitando chave duplicada, `null` e/ou número fora da representação exigida; bloquear aceite sem contraprovas N04/N06/N07.
- **MAJOR operacional se ignorado:** alterar checkout primária antiga, incorporar deleções locais ou usar `main` local desatualizada. Mitigação proposta: criar branch/worktree isolada **a partir de SHA remoto revalidado**, preservando todo estado preexistente; sem limpeza automática. Não é necessária aprovação individual para preparações reversíveis dentro de um DEV-START já homologado.
- **MINOR:** 13 §6.5.2 cita `network.trusted_proxies`; nome canônico é `proxy.trusted_cidrs`/`proxy.header` de `11 §3.7.1`; não adicionar o nome inválido.
- **EDITORIAL:** referência `password.argon2_time` em 13 não altera o nome `password.argon2_iterations` em 11.
- **MINOR:** contagem incorreta “32” no relatório preventivo Antigravity; o inventário normativo efetivo é 31.
- **Dependência de ambiente:** Docker socket/integração WSL não disponível, Staticcheck não instalado no PATH durante preflight. Encaminhar testes que exigem tais ferramentas sem falsificar resultados; nenhuma instalação fora do orçamento aprovado.
- **Interromper a operação afetada** se divergirem `origin/main`, schema aprovado, fronteira da tarefa, arquivos/budget, proteção de segredos ou resultados de teste, ou se aparecer trabalho alheio inesperado. Exigir decisão quando houver mudança material; preservar evidências.

## 8. Revisão e gates

1. **Situação atual:** plano v0.1.0 **proposto, não revisado nem homologado**. Os relatórios Codex/Antigravity anteriores são **preflight e análise preventiva**, não parecer independente desta versão.
2. **Próximo passo:** revisão independente ampla deste plano contra 00, 01, 06, 09, 11, 13, 14 e 15; classificação de achados e contraprovas. Corrigir se necessário, com regressão fechada e rastreabilidade.
3. **Gate humano após suficiência:** aprovação expressa do plano, designação do executor e DEV-START F01-001. O plano aprovado **não concede automaticamente** implementação.
4. **Handoff de implementação:** somente depois do gate, emitir prompt ativo com baseline revalidada, branch/worktree isolada, arquivos, invariantes, aceite, testes, evidência, rollback e proibições. Merge e encerramento permanecem sob gate próprio.

## 9. Status e entregáveis

**Realizado:** preflight Codex e análise preventiva Antigravity em 2026-11-19; confronto documental e elaboração deste plano.  
**Não realizado:** implementação, execução de testes desta tarefa, revisão formal deste plano, criação de branch/PR, escrita no repositório, homologação de DEV-START.  
**Destino de artefatos:** plano persistente `docs/implementation/tasks/IAS-EX-F01-001-v0.1.0-proposta.md`; parecer de revisão persistente proposto `docs/implementation/tasks/IAS-EX-F01-001-REVISAO-INDEPENDENTE-R1.md`; qualquer rascunho temporário pode residir em `C:\Users\developer\Downloads` (`/mnt/c/Users/developer/Downloads/`).
