# IAS — Revisão Técnica Independente R1 do Plano Executivo `IAS-EX-F01-001`

**Tarefa Normativa:** `IAS-BL-F01-001 — Parser e schema de configuração estática`  
**Plano Executivo Revisado:** `IAS-EX-F01-001-v0.1.0-proposta.md` (`v0.1.0-proposta`, data `2026-11-19`)  
**Caminho Exato Inspecionado:** `/mnt/c/Users/developer/Downloads/IAS-EX-F01-001-v0.1.0-proposta.md` (`14.842` bytes, `115` linhas)  
**SHA-256 do Plano Revisado:** `a18eecde29351ef24d5266076e35c9891b1020a388f91f5c732aed7776938bc4`  
**Ordem / Prompt de Revisão Inspecionado:** `/mnt/c/Users/developer/Downloads/IAS-F01-001-PROMPT-REVISAO-INDEPENDENTE-R1.md` (`4.953` bytes, `38` linhas)  
**SHA-256 do Prompt de Revisão:** `42ed9bcc29d6314a6591ae8e8e017922bae31289095eb828c0e89d4e4ab82b18`  
**Revisor Técnico Independente:** Antigravity / Gemini  
**Data da Revisão:** `2026-11-19`  
**Modo de Operação:** Somente leitura no repositório e na documentação normativa (nenhum código implementado, nenhum documento original alterado, nenhuma operação Git ou migration executada).  
**Classificação do Artefato:** Parecer técnico independente R1 (cópia temporária de intercâmbio em `/mnt/c/Users/developer/Downloads/`; destino persistente previsto após governança: `docs/implementation/tasks/IAS-EX-F01-001-REVISAO-INDEPENDENTE-R1.md` / `IAS-F01-001-REVISAO-INDEPENDENTE-R1.md`).

---

## 1. Identificação da Baseline, Fontes Consultadas e Estado Operacional

### 1.1 Estado do Repositório Git e Worktrees (`/home/developer/projects/identity-and-access-server`)

Conferência executada diretamente via `git status -sb`, `git rev-parse HEAD origin/main main`, `git worktree list` e `git show b352fa28ea775580ce280b47cb4816faa15e2b96:...`:

- **`origin/main` (baseline oficial homologada):** `b352fa28ea775580ce280b47cb4816faa15e2b96` (Merge PR #6 — `IAS-F00-GATE: registrar encerramento homologado da F00`).
- **Confirmação de encerramento da F00 em `origin/main`:**
  - `docs/implementation/STATUS.md` em `b352fa28ea775580ce280b47cb4816faa15e2b96`: Fase `F00 — Fundação de engenharia` com estado `Homologada e encerrada em 18/11/2026`; tarefas `IAS-BL-F00-001`, `002`, `003` e `004` em estado `done`.
  - `docs/implementation/gates/F00/IAS-F00-GATE-ENCERRAMENTO.md` em `b352fa28ea775580ce280b47cb4816faa15e2b96`: Gate F00 homologado por decisão humana de Project Owner em `18/11/2026`, identificando `IAS-BL-F01-001` como primeiro item planejado da F01.
- **Working tree primária local:** estacionada na branch `chore/ias-bl-f00-002-static-quality`, `HEAD` `228307f2b142d89fc5790debe5eeb626da49af0a`, com 4 deleções locais preexistentes (`evidence/F00/IAS-BL-F00-002/9bbfe50e0c2f855230bfa1ddfcce04e8b26a67c1/*`) e 3 arquivos untracked (`docs/implementation/tasks/IAS-EX-F00-003-v0.2.0-proposta.md`, `IAS-EX-F00-004-v0.2.0-proposta.md`, `IAS-F00-004-HANDOFF-PRE-DEV-START.md`).
- **Ref local `main`:** `849a974767a711f5583f107018052d3f802ac472` (defasada em relação a `origin/main`).
- **Worktrees registrados:** 7 worktrees adicionais em `/tmp/ias-f00-*` marcados como `prunable`.
- **Integridade preservada:** nenhuma alteração local, branch ou worktree foi tocada durante esta revisão.

### 1.2 Fontes Normativas e Operacionais Consultadas

Respeitando integralmente a hierarquia `00 > 01 > 02–12 > 13 > 14 > 15 > README`:

1. `00-decisoes-canônicas.md` (`v4.4.0`, Aprovado): `IAS-DEC-001`, `011`, `021`, `027`, `030`–`034`, `036`, `038`, `042`, `052`–`055`, `061`.
2. `01-requisitos-consolidados.md` (`v2.6.0-proposta`, Aprovado na baseline coordenada): `IAS-REQ-PRE-001`, `IAS-REQ-DEC-009`, `015`, `018`–`022`, `024`, `026`, `030`, `IAS-REQ-NFR-009`, `010`, `012`, `013`, `015`.
3. `06-arquitetura-e-integracoes.md` (`v1.3.1-proposta`, Aprovado): §§4, 7, 8, 9, 10, 24, 27–30.
4. `09-seguranca-e-ameacas.md` (`v1.2.0-proposta`, Aprovado): §§6, 7, 10 (`IAS-THR-028`), 11.8, 12, 15, 16, 20.3, 24, 28, 31.2, 34, 35.
5. `10-sessoes-tokens-e-reauth.md` (`v0.4.2-proposta`, Aprovado): §3.1.
6. `11-provisionamento-e-configuracao.md` (`v0.2.0-proposta`, Aprovado): §§1–6, 15, 16, 17, 19, 21 (especialmente §§3.1–3.7.4).
7. `12-observabilidade-auditoria-e-retencao.md` (`v0.3.2-proposta`, Aprovado): §§3, 9.3, 20, 27.
8. `13-testes-e-validacao.md` (`v1.0.0`, Aprovado): §§2.3.1, 3.2, 6.5 (`SEG-05`), 6.6 (`SEG-06`), 9.1 (`QG-01`, `QG-02`, `QG-03`), 9.2.
9. `14-backlog-por-fases.md` (`v0.2.4`, Aprovado): §§6.1–6.5 (`IAS-BL-F01-001` a `003`), §17 (`IAS-BL-X-005` a `010`), §§20–21.
10. `15-plano-mestre-de-implementacao.md` (`v1.0.0`, Aprovado): §§2, 3.2, 4.2, 4.3, 7, 9.1, 11, 12, 13.2, 13.13.
11. `AGENTS.md` e `docs/implementation/STATUS.md` (em `origin/main`).

### 1.3 Limitações da Revisão

- Esta revisão avalia exclusivamente o artefato de planejamento `IAS-EX-F01-001-v0.1.0-proposta.md` antes de qualquer `TASK-READY` ou `DEV-START`.
- Nenhuma execução de código da `F01-001` ocorreu porque a implementação não está autorizada.

---

## 2. Sumário Executivo e Veredito

### Veredito: **APTO COM RESSALVAS NÃO BLOQUEANTES**

- **Contagem de Achados por Severidade:**
  - `BLOCKER`: **0**
  - `MAJOR`: **0**
  - `MINOR`: **3** (`IAS-F01-001-REV-001`, `IAS-F01-001-REV-002`, `IAS-F01-001-REV-003`)
  - `EDITORIAL`: **1** (`IAS-F01-001-REV-004`)

**Síntese da Avaliação Adversarial:**
1. O plano executivo `IAS-EX-F01-001-v0.1.0-proposta.md` é tecnicamente sólido, enxuto, fiel à hierarquia normativa (`00`–`15`) e corrige com precisão a contagem do catálogo fechado de `11 §3.7.1` (**31 propriedades folha**, **13 defaults explícitos**, **20 propriedades passíveis de override** via `IAS_CFG__*` e **11 propriedades imutáveis**).
2. A fronteira entre `F01-001` (seleção por `IAS_CONFIG_FILE` absoluto, parser JSON UTF-8 estrito do schema `"1"`, defaults para omissões, allowlist e parsing JSON tipado de overrides `IAS_CFG__*`, proveniência `default | file | override`), `F01-002` (validação semântica de faixas, formatos, regras cruzadas, obrigatoriedade por modo e mascaramento/diagnóstico) e `F01-003` (resolução externa de `env:`/`file:` e validação criptográfica do material secreto) está bem delimitada e preserva integralmente a invariante de `11 §3.7.2` (*override não encobre erro sintático, campo desconhecido ou tipo inválido no arquivo*).
3. As armadilhas concretas da biblioteca padrão `encoding/json` do Go (chaves duplicadas em qualquer nível, literal `null` em campos/objetos/arrays, números com parte fracionária ou expoente em campos `integer`, trailing data e preservação de strings sem `trim`) foram expressamente tratadas na abordagem técnica (§5) e amarradas a contraprovas obrigatórias de aceite (`N02` a `N10` em §6).
4. Foram identificados **3 achados `MINOR`** e **1 achado `EDITORIAL`**, nenhum dos quais invalida a arquitetura do plano, mas cujos esclarecimentos/ajustes cirúrgicos tornam o contrato de execução e o futuro PR-GATE imunes a ambiguidades.

---

## 3. Conferência Independente do Catálogo Fechado (`11 §3.7.1`) e do Pipeline (`11 §3.7.2`)

### 3.1 Contagem Direta da Tabela `11 §3.7.1` (Linhas 248–280 de `11-provisionamento-e-configuracao.md`)

A contagem direta linha a linha da tabela normativa de `11 §3.7.1` confirma que o plano executivo (`§2`, item 1) está **100% exato**:

- **Total de propriedades folha:** **31** (a menção preliminar a "32" no texto introdutório da análise preventiva anterior decorreu de citar 8 objetos mais subobjetos no parágrafo antes da tabela numerada de 1 a 31; o plano executivo corrigiu acertadamente para **31**).
- **11 propriedades imutáveis (`Override = não`):**
  1. `schema_version` (`string`, obrigatório, `"1"`)
  2. `instance.name` (`string`, obrigatório)
  3. `instance.configuration_revision` (`string`, obrigatório)
  4. `http.transport` (`string`, obrigatório em `serve`)
  5. `tokens.issuer` (`string`, obrigatório em `serve`)
  6. `tokens.normal_audience` (`string`, obrigatório em `serve`)
  7. `tokens.administrative_audience` (`string`, obrigatório em `serve`)
  8. `password.argon2_memory_kib` (`integer`, default `19456`)
  9. `password.argon2_iterations` (`integer`, default `2`)
  10. `password.argon2_parallelism` (`integer`, default `1`)
  11. `password.pepper_ref` (`secret_ref`, opcional sem default)
- **20 propriedades com override autorizado (`Override = sim`):**
  1. `database.connection_ref` $\rightarrow$ `IAS_CFG__DATABASE__CONNECTION_REF`
  2. `database.max_connections` $\rightarrow$ `IAS_CFG__DATABASE__MAX_CONNECTIONS`
  3. `http.listen_address` $\rightarrow$ `IAS_CFG__HTTP__LISTEN_ADDRESS`
  4. `http.max_header_bytes` $\rightarrow$ `IAS_CFG__HTTP__MAX_HEADER_BYTES`
  5. `http.tls_certificate_file` $\rightarrow$ `IAS_CFG__HTTP__TLS_CERTIFICATE_FILE`
  6. `http.tls_private_key_ref` $\rightarrow$ `IAS_CFG__HTTP__TLS_PRIVATE_KEY_REF`
  7. `tokens.human_ttl_seconds` $\rightarrow$ `IAS_CFG__TOKENS__HUMAN_TTL_SECONDS`
  8. `tokens.service_ttl_seconds` $\rightarrow$ `IAS_CFG__TOKENS__SERVICE_TTL_SECONDS`
  9. `sessions.normal.idle_timeout_seconds` $\rightarrow$ `IAS_CFG__SESSIONS__NORMAL__IDLE_TIMEOUT_SECONDS`
  10. `sessions.normal.absolute_timeout_seconds` $\rightarrow$ `IAS_CFG__SESSIONS__NORMAL__ABSOLUTE_TIMEOUT_SECONDS`
  11. `sessions.administrative.idle_timeout_seconds` $\rightarrow$ `IAS_CFG__SESSIONS__ADMINISTRATIVE__IDLE_TIMEOUT_SECONDS`
  12. `sessions.administrative.absolute_timeout_seconds` $\rightarrow$ `IAS_CFG__SESSIONS__ADMINISTRATIVE__ABSOLUTE_TIMEOUT_SECONDS`
  13. `web.allowed_origins` $\rightarrow$ `IAS_CFG__WEB__ALLOWED_ORIGINS`
  14. `proxy.trusted_cidrs` $\rightarrow$ `IAS_CFG__PROXY__TRUSTED_CIDRS`
  15. `proxy.header` $\rightarrow$ `IAS_CFG__PROXY__HEADER`
  16. `password.blocklist_file` $\rightarrow$ `IAS_CFG__PASSWORD__BLOCKLIST_FILE`
  17. `secrets.rate_limit_hmac_ref` $\rightarrow$ `IAS_CFG__SECRETS__RATE_LIMIT_HMAC_REF`
  18. `secrets.idempotency_hmac_ref` $\rightarrow$ `IAS_CFG__SECRETS__IDEMPOTENCY_HMAC_REF`
  19. `secrets.idempotency_previous_hmac_refs` $\rightarrow$ `IAS_CFG__SECRETS__IDEMPOTENCY_PREVIOUS_HMAC_REFS`
  20. `secrets.service_credential_hmac_ref` $\rightarrow$ `IAS_CFG__SECRETS__SERVICE_CREDENTIAL_HMAC_REF`
- **13 propriedades com default explícito:**
  1. `http.max_header_bytes` = `32768`
  2. `tokens.human_ttl_seconds` = `600`
  3. `tokens.service_ttl_seconds` = `300`
  4. `sessions.normal.idle_timeout_seconds` = `2592000`
  5. `sessions.normal.absolute_timeout_seconds` = `7776000`
  6. `sessions.administrative.idle_timeout_seconds` = `43200`
  7. `sessions.administrative.absolute_timeout_seconds` = `604800`
  8. `proxy.trusted_cidrs` = `[]` (slice vazio não nulo em semântica JSON)
  9. `proxy.header` = `"none"`
  10. `password.argon2_memory_kib` = `19456`
  11. `password.argon2_iterations` = `2`
  12. `password.argon2_parallelism` = `1`
  13. `secrets.idempotency_previous_hmac_refs` = `[]`
- **1 propriedade opcional sem default:**
  - `password.pepper_ref` (quando omitida, permanece ausente/não configurada).
- **17 propriedades obrigatórias sem default:**
  - 3 estruturais/identidade da instância (`schema_version`, `instance.name`, `instance.configuration_revision`, todas com `Override = não`);
  - 14 dependentes do modo operacional ou topologia (`database.connection_ref`, `database.max_connections`, `http.listen_address`, `http.transport`, `http.tls_certificate_file`, `http.tls_private_key_ref`, `tokens.issuer`, `tokens.normal_audience`, `tokens.administrative_audience`, `web.allowed_origins`, `password.blocklist_file`, `secrets.rate_limit_hmac_ref`, `secrets.idempotency_hmac_ref`, `secrets.service_credential_hmac_ref`).

---

## 4. Matriz de Achados da Revisão Independente R1

| ID | Fonte / Seção | Fato ou Contraprova | Impacto | Severidade | Classificação | Correção Mínima Recomendada | Seções do Plano Afetadas |
|---|---|---|---|---|---|---|---|
| **IAS-F01-001-REV-001** | `11 §3.7` (*"Objetos opcionais ausentes recebem somente os defaults documentados. Objetos obrigatórios não são sintetizados."*) e `11 §3.7.2` (*"Campo obrigatório pode ser suprido por override somente quando a tabela o permite"*) vs. Plano §§2, 3, 6 (`P04`, `N05`, `N06`). | **Contraprova de Objetos Aninhados Vazios, Omitidos ou Parciais:**<br>1. O que ocorre se o arquivo JSON omitir inteiramente um objeto cujas folhas são todas opcionais/defaulted (ex.: `"sessions"` ou `"sessions.normal"` ou `"proxy"` ausente, como ocorre para `"sessions"` no exemplo mínimo normativo de `11 §3.7.4`)? O parser deve aplicar os defaults das folhas sem exigir a presença da chave `"sessions": {}` no JSON.<br>2. O que ocorre se o arquivo JSON omitir um objeto cujas folhas são obrigatórias mas possuem `Override = sim` (ex.: `"database"` omitido no arquivo, mas `IAS_CFG__DATABASE__CONNECTION_REF` e `IAS_CFG__DATABASE__MAX_CONNECTIONS` fornecidos no ambiente), versus omitir `"instance"` (cujas folhas `name` e `configuration_revision` são obrigatórias e têm `Override = não`)?<br>3. O que ocorre se o arquivo JSON contiver um objeto intermediário vazio como `"instance": {}` ou `"tokens": {}`? Em `11 §3.7`, *"Objetos obrigatórios não são sintetizados"*.<br>O plano diz em §2 item 6 que *"Campos obrigatórios supríveis via override só são exigidos no passo semântico apropriado da F01-002"*, e em §3 que `instance.configuration_revision` terá verificação semântica em F01-002, mas não explicita a regra exata de presença/omissão dos objetos intermediários (`instance`, `database`, `http`, `tokens`, `sessions`, `web`, `proxy`, `password`, `secrets`) e das propriedades obrigatórias imutáveis (`instance.name`, `instance.configuration_revision`) em `F01-001`. | Se a regra para objetos intermediários ausentes/vazios e campos obrigatórios imutáveis (`Override = não`) não estiver explícita no plano, o executor e o revisor de código poderão divergir sobre se um JSON mínimo `{"schema_version": "1"}` passa em `F01-001` (diferindo toda obrigatoriedade para `F01-002`) ou se objetos/campos universalmente obrigatórios e não sobrescrevíveis (`instance.name`, `instance.configuration_revision`) já devem ter presença exigida ou rastreada como ausentes (`SourceNone`/`Present=false`). | **MINOR** | **CONFIRMADO** | Explicitar em §2 (item 6) e §5 (item 1/3) a regra de proveniência para campos sem default omitidos no arquivo e não supridos por override: toda propriedade possui estado explícito de presença/proveniência (`none/omitted`, `default`, `file`, `override`), onde `default` só é atribuído às 13 propriedades com default na tabela `11 §3.7.1`, e propriedades sem default omitidas ficam marcadas como ausentes (`omitted`/`none`) para que `F01-002` valide obrigatoriedade por modo (ou definir explicitamente se `instance.name` e `instance.configuration_revision` já exigem presença estrutural em `F01-001`). Explicitar também se objetos intermediários vazios (`"proxy": {}` ou `"instance": {}`) são aceitos pelo parser estrutural. | §§2, 3, 5, 6 |
| **IAS-F01-001-REV-002** | `11 §3.7.1` (*"Tipos integer aceitam apenas representação decimal inteira sem expoente ou parte fracionária"*) vs. Plano §5 item 1 e §6 (`N07`, `N10`). | **Contraprova de Limites Léxicos de `integer` (Overflow, Zero à Esquerda e Sinal `+`):**<br>Ao usar `json.Decoder` com `UseNumber()`, o Go entrega `json.Number` (string com o token numérico aceito pela gramática RFC 8259). Na RFC 8259, `01` e `+1` já são erros sintáticos de JSON, mas `-0`, `-5` e `99999999999999999999999999999` (overflow de `int64`) são tokens JSON válidos sem ponto e sem expoente! Se o parser converter `json.Number` para o tipo inteiro do modelo tipado Go (`int` ou `int64`), um overflow estourará erro de conversão (`strconv.ErrRange`), e `-0` pode ser aceito como `0`. | Garantir determinismo entre plataformas e clareza sobre o tipo Go adotado para `integer` (`int64` ou `int`) e sobre a rejeição determinística de overflow numérico em `N07`/`N10`, sem confundir parsing de tipo `integer` (`F01-001`) com validação de faixa de negócio (`F01-002`). | **MINOR** | **CONFIRMADO** | Especificar em §5 (item 1/2) e §6 (`N07`/`N10`) que campos `integer` no modelo Go usam representação inteira determinística (`int64` ou `int` em `linux/amd64`), que o literal numérico JSON deve casar estritamente com dígitos decimais inteiros sem ponto ou expoente (`^-?(0|[1-9][0-9]*)$`) e caber no tipo inteiro sem overflow (`strconv.ParseInt`), rejeitando overflow em `N07`/`N10`. | §§5, 6 |
| **IAS-F01-001-REV-003** | `14 §20`, `14 §21` (DoD), `15 §4.2` (Cartão obrigatório), `15 §9.1–9.2`, `15 §12` (Rollback) e `AGENTS.md §§6, 9, 11` vs. Plano §§4, 6, 8. | **Omissão de Três Elementos Formais do Cartão de Execução (`15 §4.2` / `AGENTS.md §6`):**<br>1. **Estratégia de Rollback explícita no plano:** O plano menciona em §8 item 4 que o futuro prompt ativo conterá o rollback, mas `AGENTS.md §6` e `15 §4.2` exigem que o próprio cartão/plano executivo já declare a estratégia de rollback da tarefa (ex.: antes do merge, descartar branch/worktree isolada e fechar PR; após o merge, `git revert` do commit de merge em PR dedicado, sem impacto em banco/migrations).<br>2. **Invocação da esteira de evidências de `F00-004` (`scripts/evidence.sh`):** Em §6 (`REG01`), o plano cita `go test -race ./...`, formatação, vet e `quality.sh`, e em §4 menciona `evidence/F01/IAS-BL-F01-001/<SHA>/`, mas não menciona explicitamente a execução de `sh scripts/evidence.sh unit` (homologada na `F00-004` justamente para gerar `test-results.json`, `coverage.out`, `coverage.html`, `race-report.txt`, `manifest.json` e `SHA256SUMS`).<br>3. **Atualização de `docs/implementation/STATUS.md`:** `AGENTS.md §11` exige atualizar `docs/implementation/tasks/IAS-BL-F01-001.md` **e** `docs/implementation/STATUS.md` após a integração/execução aplicável; o §4 do plano listou apenas `docs/implementation/tasks/IAS-BL-F01-001.md` e `evidence/F01/IAS-BL-F01-001/<SHA>/`. | Ausência de autorização explícita para `docs/implementation/STATUS.md` no change budget documental de §4 bloquearia a atualização do registro operacional exigida por `AGENTS.md §11`, e a falta de menção a `scripts/evidence.sh unit` e à seção de rollback deixa o cartão `IAS-EX-F01-001` incompleto frente ao template de `15 §4.2`. | **MINOR** | **CONFIRMADO** | 1. Incluir `docs/implementation/STATUS.md` nos artefatos operacionais de rastreabilidade autorizados em §4;<br>2. Explicitar em §6 (`REG01`/Aceite) o uso de `sh scripts/evidence.sh unit` (ou `all` quando Docker estiver ativo) para geração do pacote normativo em `evidence/F01/IAS-BL-F01-001/<SHA>/`;<br>3. Adicionar subseção curta de **Estratégia de Rollback** em §7 ou §8. | §§4, 6, 7, 8 |
| **IAS-F01-001-REV-004** | Plano §9 (linha 115) vs. Ordem de Revisão R1 §5 e Prompt R1 linha 36. | Divergência menor na convenção do nome do arquivo do parecer de revisão independente: o texto da Ordem Ativa cita `IAS-F01-001-REVISAO-INDEPENDENTE-R1.md`, enquanto o Prompt R1 (linha 36) e o Plano §9 (linha 115) citam `IAS-EX-F01-001-REVISAO-INDEPENDENTE-R1.md`. | Meramente editorial/organizacional para arquivamento futuro no repositório. | **EDITORIAL** | **CONFIRMADO** | Padronizar na versão final do plano o nome único do arquivo de parecer a ser arquivado em `docs/implementation/tasks/`. | §9 |

---

## 5. Contraprovas Concretas de Parser/JSON, Precedência/Override e Fail-Fast

Para testar adversarialmente o desenho do plano (`§§2, 3, 5, 6`), foram aplicados 8 vetores de contraprova técnica contra as regras de `11 §3.7`:

### Contraprova 1 — Duplicidade de chave em profundidades variadas e com tipos distintos
- **Entrada adversarial:**
  ```json
  {
    "schema_version": "1",
    "tokens": {
      "human_ttl_seconds": "invalido",
      "human_ttl_seconds": 600
    }
  }
  ```
- **Comportamento do `encoding/json` padrão:** se usar apenas `json.Unmarshal` em struct ou `map[string]any`, a segunda chave pode sobrescrever a primeira ou falhar apenas por tipo dependendo da ordem; se a primeira for `300` e a segunda `600`, `encoding/json` aceita silenciosamente `600`.
- **Cobertura no plano revisado:** **ADEQUADA** (§2 item 3, §5 item 2 e §6 `N04` exigem validação estrutural tokenizada com estado por objeto em qualquer profundidade, rejeitando duplicidade imediatamente).

### Contraprova 2 — Literal `null` sobre campo com default (`tokens.human_ttl_seconds`) ou opcional sem default (`password.pepper_ref`)
- **Entrada adversarial:**
  ```json
  {
    "schema_version": "1",
    "tokens": { "human_ttl_seconds": null },
    "password": { "pepper_ref": null }
  }
  ```
- **Comportamento do `encoding/json` padrão:** em `json.Unmarshal`, `null` sobre um campo `int` pré-preenchido com `600` é ignorado (permanecendo `600`!), e sobre `*string` vira `nil` (indistinguível de campo omitido!).
- **Cobertura no plano revisado:** **ADEQUADA** (§2 itens 3 e 6, §5 item 2 e §6 `N06` proíbem expressamente converter `null` em ausência e exigem recusa de `null` em qualquer posição — campo obrigatório, campo com default, campo opcional sem default `pepper_ref`, objeto ou elemento de array).

### Contraprova 3 — Número com parte fracionária zero (`600.0`) ou expoente (`6e2`) em campo `integer`
- **Entrada adversarial:** `"human_ttl_seconds": 600.0` no arquivo JSON ou `IAS_CFG__TOKENS__HUMAN_TTL_SECONDS=6e2` no ambiente.
- **Regra normativa (`11 §3.7.1`):** *"Tipos integer aceitam apenas representação decimal inteira sem expoente ou parte fracionária."*
- **Cobertura no plano revisado:** **ADEQUADA** (§2 item 3, §5 item 2 e §6 `N07` e `N10` exigem `UseNumber` e recusa explícita de `1.0` e `1e2` tanto no arquivo quanto nos overrides; complementado pelo ajuste menor `IAS-F01-001-REV-002` quanto a overflow).

### Contraprova 4 — Override válido tentando encobrir erro no arquivo JSON (`11 §3.7.2`)
- **Entrada adversarial:** Arquivo JSON contém `"http": {"max_header_bytes": "32768"}` (tipo errado) ou `"http": {"campo_extra": 1}`, e o ambiente define `IAS_CFG__HTTP__MAX_HEADER_BYTES=32768`.
- **Regra normativa (`11 §3.7.2`):** *"Override não encobre erro sintático, campo desconhecido ou tipo inválido no arquivo."*
- **Cobertura no plano revisado:** **ADEQUADA** (§2 item 2 e §6 `N08` exigem que o erro do arquivo jamais seja mascarado por override válido para o mesmo campo).

### Contraprova 5 — Suprimento de campo obrigatório ausente no arquivo por override autorizado (`11 §3.7.2`)
- **Entrada adversarial:** Arquivo JSON omite `"listen_address"` dentro de `"http"`, mas o ambiente define `IAS_CFG__HTTP__LISTEN_ADDRESS='"127.0.0.1:8080"'`.
- **Regra normativa (`11 §3.7.2`):** *"Ordem obrigatória: selecionar arquivo → verificar sintaxe, versão, propriedades e tipos presentes → aplicar defaults de campos opcionais ausentes → aplicar overrides autorizados → validar obrigatoriedade, faixas e combinações da configuração efetiva... Campo obrigatório pode ser suprido por override somente quando a tabela o permite."*
- **Cobertura no plano revisado:** **ADEQUADA** (§2 item 6 e §6 `P04` garantem que a omissão de campo obrigatório no arquivo não falha prematuramente antes da aplicação dos overrides autorizados, complementado pelo esclarecimento de proveniência do achado `IAS-F01-001-REV-001`).

### Contraprova 6 — Valor de override `IAS_CFG__*` com trailing tokens ou string sem aspas JSON
- **Entrada adversarial:**
  - `IAS_CFG__HTTP__LISTEN_ADDRESS=127.0.0.1:8080` (string crua sem aspas JSON);
  - `IAS_CFG__TOKENS__HUMAN_TTL_SECONDS='600 700'` (dois valores JSON concatenados);
  - `IAS_CFG__WEB__ALLOWED_ORIGINS='["https://a.example.test"] extra'`.
- **Comportamento do `json.Decoder` padrão:** `Decoder.Decode(&v)` lê apenas o primeiro valor JSON válido (`600` ou o array) e **ignora** o restante da string se o código não verificar EOF após o primeiro valor!
- **Cobertura no plano revisado:** **ADEQUADA** (§5 item 4 exige *"valor JSON tipado com consumo integral"* e §6 `N10` testa *"override de string sem aspas JSON, vazio, null, fração/expoente, array de tipo errado ou valores concatenados: recusa"*).

### Contraprova 7 — Tentativa de override de propriedade imutável ou de objeto em bloco
- **Entrada adversarial:**
  - `IAS_CFG__PASSWORD__ARGON2_MEMORY_KIB=19456` (mesmo quando o valor é igual ao default!);
  - `IAS_CFG__HTTP__TRANSPORT='"trusted_proxy"'`;
  - `IAS_CFG__HTTP='{"listen_address":"127.0.0.1:8080"}'`;
  - `IAS_CFG__tokens__human_ttl_seconds=600` (case minúsculo).
- **Regra normativa (`11 §3.7.2`):** *"Objetos não admitem override em bloco. Variável com prefixo reservado IAS_CFG__ sem correspondência exata na allowlist é erro, inclusive tentativa de alterar campo marcado não; não ignorar typo ou diferença de case."*
- **Cobertura no plano revisado:** **ADEQUADA** (§2 item 5 e §6 `N09` cobrem integralmente os 4 casos).

### Contraprova 8 — Vazamento de valor sensível em mensagem de erro (`11 §3.6`, `13 §6.6 SEG-06`)
- **Entrada adversarial:** Um operador configura equivocadamente `"connection_ref": "postgres://user:SENHA_SECRETA_SENTINELA@db:5432/ias"` ou `IAS_CFG__DATABASE__CONNECTION_REF=postgres://user:SENHA_SECRETA_SENTINELA@db:5432/ias` (sem aspas JSON, provocando erro de sintaxe JSON no parser de override).
- **Risco:** Se o erro de parsing do override incluir o conteúdo bruto da variável de ambiente na mensagem (`fmt.Errorf("invalid JSON in %s: %q", envKey, rawVal)`), a `SENHA_SECRETA_SENTINELA` vazará nos logs/erros!
- **Cobertura no plano revisado:** **ADEQUADA** (§2 item 7 e §6 `SEC01` exigem que *"Nenhum erro contém DSN, valor de campo, conteúdo de variável secreta ou outro material sensível presente em fixture-sentinela"*).

---

## 6. Avaliação de Aderência ao Change Budget, Invariantes, Aceites e Dependências

1. **Change Budget (§4):**
   - **Código:** Até 5 arquivos `.go` restritos exclusivamente a `internal/config/` — **Plausível, coeso e suficiente** (ex.: `schema.go`, `defaults.go`, `parser.go`, `override.go`, `parser_test.go`).
   - **Zero novas dependências:** Uso exclusivo da standard library do Go (`go.mod` e `go.sum` intocados) — **Plausível e em total conformidade com `00 §7 IAS-DEC-036` e `AGENTS.md §10`**.
   - **Isolamento de superfície:** `cmd/ias/main.go`, `internal/clock/*`, `internal/testutil/*` e `scripts/*` permanecem inalterados. Zero SQL, zero migrations, zero HTTP.
   - **Rastreabilidade documental:** Apenas acrescentar `docs/implementation/STATUS.md` junto a `docs/implementation/tasks/IAS-BL-F01-001.md` e `evidence/F01/IAS-BL-F01-001/<SHA>/`, conforme achado `IAS-F01-001-REV-003`.
2. **Isolamento Git e Preservação da Checkout Primária (§1, §4, §7):**
   - A determinação de criar branch/worktree isolada a partir do SHA validado de `origin/main` (`b352fa28ea775580ce280b47cb4816faa15e2b96`), proibindo `git worktree prune`, `git reset --hard` ou limpeza da working tree primária, protege integralmente o trabalho preexistente na checkout principal e atende a `AGENTS.md §§8, 10, 13`.
3. **Preservação de Segredos e Fronteira com `F01-002` e `F01-003`:**
   - `F01-001` trata referências `env:` e `file:` como strings opacas: **não** lê a variável de ambiente referenciada por `env:NOME` nem abre o arquivo apontado por `file:CAMINHO`. Isso respeita rigorosamente a separação de `IAS-BL-F01-003` (`14 §6.3`).
   - A triagem `ANL-001` proposta em §3 do plano (realizar rejeição estrutural de campos desconhecidos e enforcement da allowlist `IAS_CFG__*` já em `F01-001`, deixando faixas, formatos, regras cruzadas, modos e mascaramento de diagnóstico para `F01-002`) é **tecnicamente correta e indispensável** para cumprir a ordem obrigatória de `11 §3.7.2`.

---

## 7. Reexame Crítico dos Achados Preventivos (`F01-001-ANL-001` a `007`)

Conforme determinado pelo item 10 da Ordem de Revisão R1, apresenta-se o status de cada item do relatório preventivo face ao plano `v0.1.0-proposta`:

| ID Preventivo | Tema | Status no Plano `v0.1.0-proposta` | Avaliação Crítica do Revisor Independente |
|---|---|---|---|
| `F01-001-ANL-001` | Sobreposição em `14 §6.3` entre `F01-001` e `F01-002` (campos desconhecidos e overrides de imutáveis). | **Incorporado / Resolvido** (§3, *Triagem ANL-001*) | **Solução correta.** A ordem de `11 §3.7.2` obriga que campos desconhecidos no JSON e variáveis `IAS_CFG__*` fora da allowlist falhem no parser (`F01-001`). Resta apenas o esclarecimento menor `IAS-F01-001-REV-001` sobre representação de campos sem default omitidos. |
| `F01-001-ANL-002` | Divergência `network.trusted_proxies` (`13 §6.5.2`) vs. `proxy.trusted_cidrs` / `proxy.header` (`11 §3.7.1`). | **Incorporado / Resolvido** (§7) | **Solução correta.** Prevalece `11 §3.7.1` pela hierarquia normativa (`11 > 13`). |
| `F01-001-ANL-003` | Nomenclatura `password.argon2_iterations` (`11 §3.7.1`). | **Incorporado / Resolvido** (§7) | **Item sem risco remanescente.** O plano adota a tabela literal de `11 §3.7.1`. |
| `F01-001-ANL-004` | Armadilhas de `encoding/json` (chaves duplicadas, `null`, floats/expoentes). | **Incorporado / Resolvido** (§2 item 3, §5 item 2, §6 `N04`/`N06`/`N07`/`N10`, §7) | **Solução correta.** Complementada apenas pelo detalhe de overflow de inteiro em `IAS-F01-001-REV-002`. |
| `F01-001-ANL-005` | Semântica de `instance.configuration_revision` no parser estático. | **Incorporado / Adiado para F01-002 a parte semântica** (§3) | **Solução correta.** Em `F01-001` é tratada como string obrigatória e imutável a override (`Override = não`), sem inventar formato/hash; validação semântica de não vazio/sem controles fica em `F01-002`. |
| `F01-001-ANL-006` | Checkout primário em branch antiga da F00-002 e ref `main` local defasada. | **Incorporado / Mitigado** (§1, §4, §7) | **Solução correta.** O plano resolve o risco operacional determinando o uso de worktree/branch isolada criada diretamente a partir do SHA validado de `origin/main` (`b352fa28ea775580ce280b47cb4816faa15e2b96`), sem tocar na checkout primária. |
| `F01-001-ANL-007` | Arquitetura do pacote `internal/config` e change budget. | **Incorporado / Resolvido** (§4, §5) | **Solução correta.** Fixa até 5 arquivos `.go` em `internal/config/`, zero novas dependências e `cmd/ias/main.go` inalterado. |

---

## 8. Classificação dos Itens Upstream e Fases Posteriores

| Item / Requisito Normativo | Enquadramento para `IAS-BL-F01-001` | Justificativa |
|---|---|---|
| Catálogo fechado de 31 folhas, 13 defaults, 20 overrides `IAS_CFG__*`, 11 imutáveis (`11 §3.7.1–3.7.2`) | **Incorporado** | Núcleo normativo de `IAS-BL-F01-001`. |
| Seleção por `IAS_CONFIG_FILE` absoluto e parser JSON UTF-8 estrito do schema `"1"` (`11 §3.7`) | **Incorporado** | Núcleo normativo de `IAS-BL-F01-001`. |
| Proveniência lógica por campo (`default`, `file`, `override`) sem vazamento de segredos (`11 §3.6`) | **Incorporado** | Estrutura de metadados criada em `F01-001` para consumo pelo diagnóstico/mascaramento de `F01-002`. |
| Validação semântica de faixas numéricas, formatos (URI, IP:porta, CIDR, enums), regras cruzadas (`tls` vs `trusted_proxy`, `absolute > idle`), obrigatoriedade por modo e renderização mascarada (`11 §3.5–3.7.4`) | **Adiado (`IAS-BL-F01-002`)** | Pertence expressamente à tarefa subsequente `IAS-BL-F01-002` (`14 §6.3`). |
| Resolução externa de referências `env:NOME` e `file:CAMINHO_ABSOLUTO`, validação Base64 canônico RFC 4648 `>= 32 bytes` de chaves HMAC e disjuntividade de material secreto (`11 §4`) | **Adiado (`IAS-BL-F01-003`)** | Pertence expressamente à tarefa `IAS-BL-F01-003` (`14 §6.3`). |
| Conexão `pgxpool`, migrations de `07`, modo `migrate`, probes HTTP `/v1/health/live` e `/v1/health/ready`, extração de IP de proxy e primitivas duráveis | **Fora de escopo (`IAS-BL-F01-004` a `011`)** | Pertencem às demais tarefas da Fase F01 (`14 §6.3`); proibido antecipar. |
| Aprovação da repartição operacional `F01-001`/`F01-002` (Triagem `ANL-001`), designação formal do executor e concessão de `TASK-READY` / `DEV-START` | **Requer decisão humana** | Exclusivo da autoridade humana (Project Owner) conforme `AGENTS.md §§7, 14` e `15 §3.2`. |
| Testes de integração com PostgreSQL via Testcontainers / Docker | **Não aplicável justificado** | O parser de configuração estática (`F01-001`) é puramente em memória/filesystem local e não acessa banco de dados (`11 §3.1`). |

---

## 9. Parecer Conclusivo

1. **Existem achados `BLOCKER` ou `MAJOR` em aberto?**
   - **Não.** Foram registrados **0 `BLOCKER`** e **0 `MAJOR`**.
2. **Quais ajustes mínimos são recomendados antes ou no ato da homologação?**
   - **`IAS-F01-001-REV-001` (`MINOR`):** Explicitar que propriedades sem default omitidas no arquivo e não supridas por override permanecem marcadas com proveniência ausente (`omitted`/`none`) no modelo carregado (para validação de obrigatoriedade por modo em `F01-002`), e esclarecer o tratamento de objetos intermediários ausentes ou vazios (`{}`).
   - **`IAS-F01-001-REV-002` (`MINOR`):** Explicitar o tipo inteiro Go determinístico (`int64` ou `int`) e a rejeição de overflow numérico em `N07`/`N10`.
   - **`IAS-F01-001-REV-003` (`MINOR`):** Incluir `docs/implementation/STATUS.md` nos artefatos documentais de rastreabilidade de §4, referenciar `sh scripts/evidence.sh unit` em §6 e registrar a subseção de **Estratégia de Rollback**.
   - **`IAS-F01-001-REV-004` (`EDITORIAL`):** Uniformizar o nome do arquivo de parecer em §9.
3. **O plano pode ser submetido ao gate humano?**
   - **Sim.** O plano executivo `IAS-EX-F01-001-v0.1.0-proposta.md` é tecnicamente consistente, completo nas invariantes normativas de `11 §3.7` e `14 §6.3`, seguro quanto ao isolamento do repositório e **está apto para triagem final do coordenador e submissão à homologação humana (`TASK-READY` / `DEV-START`) por Project Owner**.
