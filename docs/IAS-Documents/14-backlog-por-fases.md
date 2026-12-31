# 14 — Backlog por Fases

**Projeto:** Identity and Access Server — IAS  
**Versão:** 0.2.4  
**Estado:** Aprovado  
**Data:** 2026-10-08  
**Data de aprovação documental:** 2026-10-08  
**Origem:** baseline documental aprovada `00` a `13`  
**Escopo:** decomposição da implementação da V1 em fases pequenas, coesas, testáveis e reversíveis, com rastreabilidade, dependências lógicas saneadas, primitivas transversais antecipadas, entregáveis, critérios de aceite e gates de continuidade  
**Autorização:** documento aprovado de planejamento; **não autoriza implementação, migrations, deploy, operação ou declaração de validação executada**

---

## 0. Histórico de versões

| Versão | Data | Estado | Alteração |
|---|---|---|---|
| `0.1.0-proposta` | 2026-10-07 | superada | Primeira decomposição formal da baseline `00`–`13` em fases executivas de backlog, preservando fronteiras, contratos, invariantes, testes e gates sem antecipar a ordenação fina do plano mestre de implementação. |
| `0.2.0-proposta` | 2026-10-07 | superada | Saneamento estrutural e resolução consolidada dos achados REV-001 a REV-010: antecipação do writer transacional de auditoria, do core de idempotência e do core de rate limiting para F01; antecipação da coordenação de autorização e representabilidade (4096 bytes JWS) para F02; explicitação da ordem física global de locks no login humano em F04; correção das rotas reais de vínculos estruturais em F05; remoção de vocabulário genérico de criação/exclusão; refinamento de readiness (HTTP 503 com `not_ready`) em F10; expansão da alteração própria de senha em F06; consolidação da exportação JSONL em F09; alinhamento de CARGA-02 em F11 e erro contratual `service_authentication_failed` em F07. |
| `0.2.1-proposta` | 2026-10-07 | superada | Correção cirúrgica e regressiva dos achados IAS-14-R2-001 a IAS-14-R2-010: correção dos timeouts de sessão em F04 para a baseline de `10` (normal: idle 30 dias, absoluto 90 dias; administrativa: idle 12 h, absoluto 7 dias) e fórmula conceitual `min(T + idle, absolute)`; alinhamento da paginação administrativa de F05 ao contrato de `08` (cursor opaco, limit padrão 50 / máximo 100, envelope `items` e `next_cursor`, sem contagem de total ou flags não normatizadas); remoção de códigos de erro inventados em F04 (`authentication_failed`, `origin_not_allowed`, `authorization_not_representable`, `rate_limited`) e F05 (`not_found`, `forbidden`, `*_state_conflict`, `authorization_not_representable`, `idempotency_*` de `08 §34.3`); alinhamento estrito de todos os literais de `event_type` ao catálogo fechado de `12 §9.3` (`authentication.password`, `session.logout`, `credential.password_change`, `account.create`, `key.activate`, `bootstrap.initial_grant`, `authentication.service`, `service_credential.replace`, etc.); correção da taxonomia de `AuditEvent.result` em F01 para a tríade normativa de `12` (`success`, `denied`, `failure`); correção do mapeamento formal dos planos SEG-01 a SEG-06 conforme `13` (especialmente SEG-03 para serialização JWS <= 4096 bytes e SEG-05 para trusted proxies / anti-spoofing); adequação do limite geral de corpo de requisição JSON para 64 KiB conforme `08 §33.1`; neutralização tecnológica em F09 referenciando `12 §§21–23` sem portas dedicadas ou exportadores externos; substituição de referências a fases inexistentes na rastreabilidade por remissões ao backlog transversal (§17 / `IAS-BL-X-002` e `IAS-BL-X-006`); e substituição de declarações prematuras de fechamento absoluto em §23 por redação governável subordinada à revisão regressiva e aprovação humana; mantendo intactas as decisões canônicas, requisitos e schema, e preservando a implementação como estritamente não autorizada. |
| `0.2.2-proposta` | 2026-10-07 | superada | Correção cirúrgica e regressiva dos achados residuais IAS-14-R3-001 a IAS-14-R3-007: correção integral de todos os literais de `revocation_reason` para o catálogo fechado de `08` e `10 §8.2` (`authorization_reduced`, `refresh_reuse_detected`, `administrative_revocation`); alinhamento das claims JWT mínimas para tokens humanos (`08 §12`) e de serviço (`08 §23.3`, com `sub` como identificador e sem claim redundante `client_id`); correção dos atributos de segurança do cookie administrativo em `08 §10` (`SameSite=Lax`, sem persistência além da sessão); explicitação da ordem física global de locks no refresh (`IAS-BL-F06-001`) iniciando por `authorization_coordination (id=1)` conforme `07 §11.1` e `IAS-BL-X-002`; alinhamento estrito do envelope mínimo de logs operacionais a `12 §20` em `IAS-BL-F09-006` (`timestamp`, `level`, `component`, `operation`, `request_id`, `outcome`, `context`), removendo campos inventados; e substituição de afirmação absoluta em §23 por formulação governável; mantendo intactas as decisões canônicas `00`–`13` e a implementação como estritamente não autorizada. |
| `0.2.3-proposta` | 2026-10-07 | superada | Correção cirúrgica e finalista dos achados residuais IAS-14-R4-001 a IAS-14-R4-004: explicitação da obrigatoriedade de `Idempotency-Key` na criação de Role (`IAS-BL-F05-007`) e Capability (`IAS-BL-F05-008`), e consolidação estrita das exatamente cinco operações mutáveis normativas em `IAS-BL-F08-006` conforme `08 §26.1`; obrigatoriedade estrita de `initial_password` na criação de conta (`IAS-BL-F05-001`) e criação compulsória da credencial no mesmo efeito conforme `08 §16.1`; remoção da exigência indevida de access token no endpoint de logout (`IAS-BL-F06-004`) conforme `08 §14.3`; e reparo de delimitação de bloco de código (fence) em §1.4; preservando integralmente todas as decisões canônicas `00`–`13`, F00–F11 e a implementação como estritamente não autorizada. |
| `0.2.4` | 2026-10-08 | aprovado | Versão definitiva aprovada após revisão técnica regressiva (GATE A) e concessão formal de aprovação humana expressa. Homologação da versão 0.2.4-proposta com encerramento integral de todos os achados (REV-001–REV-010, IAS-14-R2-001–R2-010, IAS-14-R3-001–R3-007, IAS-14-R4-001–R4-004 e IAS-14-R5-001–R5-003). Libera exclusivamente a elaboração de `15-plano-mestre-de-implementacao.md`; implementação, migrations, testes executáveis e deploy permanecem estritamente não autorizados. |
| `0.2.4-proposta` | 2026-10-07 | superada | Correção cirúrgica e fechada dos achados residuais IAS-14-R5-001 a IAS-14-R5-003 e ajuste editorial de referência: adequação da redação de `Idempotency-Key` em `IAS-BL-F08-006` para operações fora das cinco de `08 §26.1` sem criar comportamento não normatizado de rejeição de header; distinção explícita entre campos obrigatórios (`type`, `title`, `status`, `code`, `request_id`) e opcionais (`detail`, `instance`, `errors`, `retryable`) de `ProblemDetails` em `IAS-BL-F05-012` conforme `08 §29`; remoção de exigência indevida de UUIDv7 no contrato HTTP de parâmetros de path em `IAS-BL-F08-005`, tratando-os como `OpaqueId` conforme `08 §34.1` e `§34.2`; e retificação editorial da referência de Problem Details em `IAS-BL-F08-008` de `08 §27` para `08 §29`; mantendo intactas as decisões canônicas `00`–`13` e a implementação como estritamente não autorizada. |

---

## 1. Finalidade, autoridade e limite

### 1.1 Finalidade

Este documento transforma a baseline normativa aprovada do IAS em um backlog executável por fases, sem alterar o comportamento definido nos documentos de maior precedência.

Seu objetivo é responder:

```text
Quais unidades de trabalho precisam existir para implementar a V1?
Quais dependências lógicas cada unidade possui?
Quais decisões e requisitos ela materializa?
Quais evidências e testes deverão acompanhá-la?
Qual é o gate mínimo para avançar para a fase seguinte?
```

O documento organiza **o que deverá ser implementado e validado por fase**. A ordenação fina de execução, paralelismo, marcos, estratégia de branches, sequência de releases, cronograma e gates executivos globais pertence a `15-plano-mestre-de-implementacao.md`.

### 1.2 Precedência

A interpretação deste documento segue a hierarquia vigente:

1. `00-decisoes-canônicas.md`;
2. `01-requisitos-consolidados.md`;
3. documentos especializados `02` a `12`;
4. `13-testes-e-validacao.md`;
5. este documento;
6. `15-plano-mestre-de-implementacao.md`;
7. `README.md`;
8. `identity-and-access-server-ias-arquitetura-proposta.md` como documento-base histórico.

Nenhum item de backlog pode introduzir estado, rota, erro, capacidade, comportamento de segurança, mecanismo de persistência ou responsabilidade não autorizado pelas fontes superiores.

### 1.3 Limite de autoridade

Este documento:

- **não** aprova código;
- **não** autoriza o início da implementação;
- **não** substitui o schema físico de `07`;
- **não** redefine contratos de `08`;
- **não** altera controles de `09`;
- **não** redefine sessões, tokens ou refresh de `10`;
- **não** substitui procedimentos operacionais de `11`;
- **não** cria catálogo de auditoria alternativo ao de `12`;
- **não** reduz os testes, planos de ensaio ou quality gates de `13`;
- **não** promove propostas históricas ou capacidades futuras para a V1.

Qualquer necessidade de alteração semântica descoberta durante o planejamento ou execução futura deverá interromper o item afetado e retornar ao fluxo de decisão canônica antes da continuidade.

### 1.4 Estado formal de implementação

Para que não haja dúvida quanto ao estado atual do projeto na versão `0.2.4` aprovada:

- **nenhum código de produto foi implementado**;
- **nenhuma migration de banco de dados foi executada**;
- **nenhum teste automatizado foi executado**;
- **nenhum ensaio de carga ou benchmark foi executado**;
- **nenhum deploy foi realizado**;
- **nenhuma prontidão produtiva está demonstrada**.

```text
Código implementado: não
Migrations executadas: não
Testes executados: não
Deploy realizado: não
Implementação autorizada: não
```

Este documento define exclusivamente o encadeamento documental e lógico do trabalho futuro. Nenhuma declaração de validação executável é feita nesta fase.

---

## 2. Princípios de decomposição do backlog

### 2.1 Unidade mínima

Cada item de backlog deverá ser pequeno o suficiente para possuir:

- objetivo único e verificável;
- conjunto explícito de arquivos ou componentes afetados;
- dependências lógicas e infraestruturais conhecidas;
- implementação reversível ou rollback definido quando aplicável;
- testes associados;
- evidência objetiva de conclusão;
- critério de aceite próprio.

Itens que misturam contrato, persistência, segurança e operação sem necessidade foram decompostos em unidades coesas.

### 2.2 Test-first e evidência

A implementação futura deverá obedecer à estratégia de `13-testes-e-validacao.md`.

Para cada item que altere comportamento observável:

1. identificar previamente o requisito, contrato ou invariante de origem;
2. definir ou materializar o teste correspondente;
3. demonstrar o estado de falha esperado antes da implementação quando tecnicamente aplicável;
4. implementar a menor mudança necessária;
5. executar testes relevantes;
6. preservar a evidência exigida;
7. não declarar validação além do que efetivamente foi executado.

### 2.3 Proibição de expansão silenciosa

Itens deliberadamente não promovidos em `00-decisoes-canônicas.md` §11 permanecem estritamente fora da implementação da V1, incluindo, entre outros:

- cadastro público;
- convites;
- aprovação de conta como fluxo implementável da V1;
- verificação de identificador / e-mail;
- recuperação autônoma de acesso / senha;
- senha temporária e fluxo de troca obrigatória associado;
- autenticação multifator (MFA);
- provedores externos de identidade (OIDC / OAuth2 / SAML / Social);
- introspecção de sessão;
- reautenticação;
- capacidades atribuídas diretamente à conta;
- eventos externos, outbox e reconciliação automatizada com aplicação consumidora;
- SDK proprietário;
- middleware dedicado;
- CLI dedicada separada do binário executável do IAS;
- painel administrativo gráfico;
- multi-tenancy central compartilhado.

A presença desses temas no documento-base histórico ou em propostas superadas não os torna implementáveis.

### 2.4 Fronteira de domínio

Nenhum item deste backlog poderá mover para o IAS:

- propriedade de recursos de negócio;
- matrícula em cursos;
- faturamento e pagamento;
- assinatura de planos e serviços;
- reserva de agendamentos;
- disponibilidade profissional;
- direito temporal de acesso a conteúdo;
- vínculo operacional de domínio;
- qualquer regra contextual específica da aplicação consumidora.

Chaves de capacidade podem usar vocabulário da aplicação consumidora, como `courses.read`, mas o IAS as processa estritamente como strings opacas de autorização estrutural. A autorização final no ecossistema permanece decomposta em:

```text
sessão válida
AND conta habilitada
AND capacidade presente
AND política genérica satisfeita
AND regra de domínio satisfeita
```

A última parcela pertence com exclusividade à aplicação consumidora.

### 2.5 Significado das fases

As fases abaixo representam **agrupamentos coesos por dependência lógica e responsabilidade**, não um cronograma rígido.

O documento 15 poderá:

- ordenar tarefas dentro de uma fase;
- autorizar paralelismo entre itens formalmente independentes;
- dividir uma fase em marcos executivos menores;
- estabelecer branches, releases intermediários e gates de integração;
- determinar quais gates são locais e quais são globais.

O documento 15 não poderá, contudo, eliminar entregáveis, inverter dependências lógicas de persistência/coordenação ou flexibilizar critérios normativos registrados aqui sem aprovação superior de governança.

---

## 3. Convenções de identificação

Os itens deste backlog usam identificadores no formato:

```text
IAS-BL-F<fase>-<sequência>
```

Exemplo:

```text
IAS-BL-F03-004
```

Os identificadores são locais a este documento e servem para rastreabilidade de planejamento. Eles não criam novos requisitos nem substituem IDs `IAS-DEC-*`, `IAS-REQ-*`, `IAS-UC-*`, planos `CONC-*`, `SEG-*`, `CARGA-*`, `OPS-*` ou quality gates `QG-*`.

Estados previstos para execução futura:

| Estado | Significado |
|---|---|
| `planned` | item definido documentalmente, ainda não iniciado; |
| `in_progress` | implementação autorizada e em andamento; |
| `blocked` | continuidade interrompida por dependência ou decisão documental pendente; |
| `implemented` | mudança implementada, aguardando validação integral do item; |
| `validated` | critérios de aceite do item comprovados por evidência de testes executada; |
| `done` | item aceito, evidências arquivadas e incorporado ao gate da fase. |

Nesta versão `0.2.4` aprovada, todos os itens permanecem **planejados documentalmente** (`planned`), sem qualquer autorização de execução.

---

## 4. Visão geral das fases

| Fase | Nome | Objetivo principal | Gate de saída |
|---|---|---|---|
| F00 | Fundação de engenharia | Criar a base mínima reproduzível do produto, tooling e infraestrutura de testes em Go sem comportamento funcional. | Compilação, qualidade estática e harness de testes operacionais; nenhuma regra funcional criada. |
| F01 | Configuração, runtime, persistência-base e primitivas transversais | Inicializar o executável, validar configuração, conectar ao PostgreSQL, aplicar migrations de `07`, expor health probes e antecipar o writer de auditoria (taxonomia `success`, `denied`, `failure`), o core de idempotência e o core de rate limiting. | Instância determinística, schema V1 aplicado, health probes expostos, persistência autoritativa de auditoria, idempotência e abuso operacionais e testadas na base. |
| F02 | Bootstrap, material inicial e coordenação de autorização | Inicializar instâncias vazias de forma segura, criar catálogos estruturais, primeira conta administrativa, SigningKey inicial, antecipar as primitivas de coordenação de autorização e executar a primeira concessão operacional (`bootstrap.initial_grant`) sem bypass. | Bootstrap determinístico, primeira autoridade e concessão coordenada sob lock singleton e auditoria, signing key ativa, repetição segura. |
| F03 | Autorização estrutural interna | Implementar leitura de catálogos, cálculo de projeção de papéis/capacidades, coordenação de mutações ordinárias, invariantes do último administrador completo e decisão administrativa interna. | Projeção determinística, `authorization_version` atômica, último administrador protegido, serviço interno apto para autenticação e rotas administrativas. |
| F04 | Autenticação humana e emissão inicial | Implementar login humano com senha (`authentication.password`), aptidão, conexão de rate limiting, ordem física global de locks, criação de sessões normais/administrativas com prazos normativos de `10`, refresh token inicial, prova CSRF, token curto ES256 e JWKS. | Login humano transacional sob ordem estrita de locks e erros de `08`, sessão persistente com timeouts de `10`, refresh e cookie CSRF seguros, token curto ES256 validável localmente via JWKS. |
| F05 | Administração de identidade e autorização | Implementar as operações autorizadas de contas, credenciais, papéis, capacidades e vínculos estruturais (`assign`/`remove`) sob autenticação administrativa, com envelope de paginação de `08`, erros canônicos de `08 §34.3` e proteção de representabilidade (4096 bytes JWS). | Superfícies administrativas V1 completas, paginação com `items` e `next_cursor`, vínculos atômicos com representabilidade garantida, último administrador protegido, sem termos ou ações de exclusão física. |
| F06 | Ciclo de sessão e renovação | Implementar rotação de refresh single-use, janela de 5s, contenção de reuse (`session.refresh_reuse`), logout (`session.logout`), alteração própria de senha (`credential.password_change`) com efeitos transacionais completos e administração de sessões. | Lifecycle de sessão completo, concorrente e transacional, alteração própria de senha atômica com rotação de refresh/CSRF e revogação das demais sessões com motivo canônico. |
| F07 | Integração de serviço | Implementar entidades `ServiceClient`, `ServiceCredential`, rotação de segredo de serviço, emissão de token curto de serviço (`POST /v1/service/token`), scopes aprovados e precisão contratual de erros (`service_authentication_failed`). | Integração máquina-a-máquina segura, credenciais com no máximo uma corrente, emissão com scopes fechados, erro contratual `service_authentication_failed` padronizado. |
| F08 | Hardening de segurança, borda e conformidade transversal | Consolidar controles transversais de borda: trusted proxies, canonicalização de IP efetivo (SEG-05), CORS/Origin estrito, parsing de requisição com limite geral de 64 KiB para JSON (`08 §33.1`), conformidade global de idempotência e fail-closed. | Borda protegida contra spoofing e bypass, CORS/Origin validados, parsing estrito de 64 KiB, idempotência transversalmente assegurada, fail-closed padronizado. |
| F09 | Auditoria avançada, exportação e observabilidade | Implementar consulta administrativa de auditoria (`audit.query`), exportação normativa em JSON Lines (`audit.export`), expurgo (`audit.purge`), retenção, reconciliação de `containment_evidence` (`containment.reconcile`), pseudonimização (`audit.pseudonymize`) e telemetria neutra de `12 §§21–23`. | Auditoria pesquisável e exportável em JSONL conforme `12 §12`, evidências contingenciais reconciliadas, expurgo seguro, métricas e tracing implementados de forma neutra sem segredos. |
| F10 | Operação, rotação, recovery e continuidade | Implementar rotação de SigningKey e HMAC, substituição de credencial de serviço, recovery de emergência (`administration.recovery`), backup, restore conservador e os nove cenários de reconciliação pós-restore de OPS-05 com readiness 503 (`not_ready`). | Rotações ordinárias e de contenção seguras, recover-admin estrito, backup/restore íntegros, prontidão negativa (`503 not_ready`) comprovada sob divergência temporal e 9 cenários OPS-05 validados. |
| F11 | Integração e homologação da V1 | Fechar OpenAPI 3.0 executável, executar suíte E2E, planos de concorrência (CONC-01 a 04), segurança (SEG-01 a 06), DR (OPS-01 a 05), ensaios de carga CARGA-01 e CARGA-02 (15min@100RPS + 5min@300RPS) e Quality Gates QG-01 a QG-05. | Pacote de evidências completo, zero data races, 100% de conformidade contratual, conformidade estrita de carga/latência, qualidade comprovada para decisão humana. |

Nenhuma fase concluída isoladamente constitui autorização de operação produtiva.

---

# 5. Fase F00 — Fundação de engenharia

## 5.1 Objetivo

Criar a base mínima de desenvolvimento, compilação, teste e automação necessária para implementar o IAS em Go sem antecipar comportamento funcional.

## 5.2 Dependências

- baseline documental `00`–`13` aprovada;
- linguagem Go já definida nas decisões e requisitos vigentes;
- arquitetura de artefato único modular de `06`;
- ferramental de qualidade e testes de `13`.

## 5.3 Decisões preservadas

- artefato modular único, sem microservices;
- PostgreSQL como único estado compartilhado obrigatório;
- `net/http` como base HTTP conforme arquitetura aprovada;
- `pgx/v5` e `pgxpool` para acesso PostgreSQL;
- SQL parametrizado sem ORM principal;
- `golang-migrate/migrate` para migrations;
- testes com race detector obrigatório na esteira relevante.

## 5.4 Backlog

### IAS-BL-F00-001 — Inicializar módulo Go e estrutura de pacotes

**Entregáveis futuros:**

- `go.mod` com dependências mínimas aprovadas;
- estrutura modular coerente com os componentes lógicos de `06`;
- ponto de entrada principal do executável do IAS;
- separação explícita entre domínio interno, HTTP, persistência, segredos, observabilidade e modos operacionais.

**Aceite:**

- compilação limpa sem dependências funcionais fictícias;
- nenhuma biblioteca cria fonte paralela de estado;
- nenhum framework impõe contratos incompatíveis com a baseline.

### IAS-BL-F00-002 — Configurar qualidade estática

Implementar automação de desenvolvimento para:

- `gofmt -s -l .`;
- `go vet ./...`;
- `staticcheck ./...`;
- build determinístico e reprodutível.

**Aceite:** compatível com Quality Gate QG-01 de `13`.

### IAS-BL-F00-003 — Estruturar harness de testes

Preparar infraestrutura reutilizável para:

- testes unitários table-driven;
- testes de integração com banco de dados;
- suporte a `testcontainers-go` com PostgreSQL 16+ oficial;
- execução parametrizada com `-race`;
- geração de relatórios `go test -json`;
- instrumentação de cobertura de código;
- relógio injetável (*mockable clock*) para testes determinísticos de tempo.

**Aceite:** infraestrutura capaz de suportar os planos `CONC-*`, `SEG-*`, `OPS-*` e `CARGA-*` sem ainda alegar sua execução.

### IAS-BL-F00-004 — Preparar esteira de evidências

Criar mecanismo automatizado para geração e preservação dos artefatos normativos de validação:

- `test-results.json`;
- `coverage.out`;
- `coverage.html`;
- `race-report.txt`;
- `openapi-validation.log`;
- `load-test-summary.json`.

**Aceite:** pipeline pronto para armazenar saídas sem alteração manual.

## 5.5 Testes mínimos da fase

- compilação do módulo Go;
- smoke tests do harness de teste;
- inicialização e destruição isolada de container PostgreSQL de teste;
- verificação de geração dos relatórios estruturados de teste.

## 5.6 Riscos

- antecipar arquitetura interna além do aprovado em `06`;
- adotar frameworks HTTP opinativos que violem o contrato estrito de `08`;
- criar abstrações genéricas antecipadas antes de existir comportamento real.

## 5.7 Gate F00

```text
estrutura Go compilável
AND qualidade estática configurada (QG-01 tooling)
AND harness de testes operacional com suporte a testcontainers
AND esteira de evidências preparada
AND nenhuma regra funcional inventada
```

---

# 6. Fase F01 — Configuração, runtime, persistência-base e primitivas transversais

## 6.1 Objetivo

Materializar as fundações operacionais que permitem iniciar uma instância, validar sua configuração estática, conectar-se com segurança ao PostgreSQL, aplicar as migrations completas de `07`, expor os health probes e **antecipar as primitivas transversais de persistência durável** exigidas pelas fases seguintes: o writer transacional de `AuditEvent` com a taxonomia normativa completa (`success`, `denied`, `failure`), o core durável de `IdempotencyRecord` e o core transacional de rate limiting e controle de abuso.

Com esta antecipação, nenhuma fase funcional subsequente dependerá de primitivas transversais alocadas tardiamente.

## 6.2 Fontes principais

- `06-arquitetura-e-integracoes.md`;
- `07-esquema-do-banco.md` §§4–12;
- `08-contratos-da-api.md` §§24–25, 28;
- `09-seguranca-e-ameacas.md` §§3–5, 12, 24, 31, 33–36;
- `11-provisionamento-e-configuracao.md` §§2–6, 12 e 15–16;
- `12-observabilidade-auditoria-e-retencao.md` §§4–6, 9, 10;
- `13-testes-e-validacao.md` §§3.3, 7.3, planos SEG-01, SEG-06 e Quality Gates QG-01/QG-02.

## 6.3 Backlog

### IAS-BL-F01-001 — Parser e schema de configuração estática

Implementar rigorosamente a precedência hierárquica aprovada em `11`:

```text
safe defaults embutidos
→ arquivo declarativo JSON UTF-8
→ overrides de variáveis de ambiente com allowlist estrita
```

Incluir suporte à variável de seleção `IAS_CONFIG_FILE`, validação determinística e encerramento imediato (*fail-fast*) em caso de divergência estrutural.

### IAS-BL-F01-002 — Validação de configuração e mascaramento

Implementar validações para:

- tipos e faixas numéricas de parâmetros;
- combinações mutuamente exclusivas ou proibidas;
- rejeição de campos desconhecidos no arquivo declarativo;
- parâmetros imutáveis que não podem ser sobrescritos por ambiente;
- mascaramento obrigatório de segredos e credenciais de conexão em logs de diagnóstico e inicialização.

### IAS-BL-F01-003 — Adaptador de segredos

Implementar a interface de recuperação de segredos de `11`:

- isolamento entre dados de configuração operacional e material criptográfico confidencial;
- suporte à injeção segura de chaves privadas e segredos HMAC;
- ausência absoluta de segredos persistidos indevidamente em tabelas de configuração do PostgreSQL;
- garantia de que dumps e saídas de diagnóstico não exponham material secreto.

### IAS-BL-F01-004 — Pool PostgreSQL e fronteira transacional

Implementar infraestrutura de acesso a dados:

- gerenciamento de conexões via `pgxpool` (`pgx/v5`);
- configuração estrita de limites de pool, timeouts de conexão, acquire e statement timeout;
- mapeamento de erros PostgreSQL para tipos de erro internos;
- utilitários transacionais explícitos para blocos atômicos;
- isolamento padrão `READ COMMITTED` com suporte a locks explícitos;
- política fail-closed sob perda de conectividade com o banco.

### IAS-BL-F01-005 — Migrations V1 completas de `07`

Transcrever integralmente e sem divergências o schema físico aprovado em `07`:

- todas as tabelas normativas: `accounts`, `credentials`, `roles`, `capabilities`, `account_roles`, `role_capabilities`, `sessions`, `refresh_token_families`, `refresh_tokens`, `service_clients`, `service_client_audiences`, `service_client_scopes`, `service_credentials`, `signing_keys`, `authorization_coordination`, `rate_limit_subjects`, `rate_limit_attempts`, `login_failure_states`, `session_csrf_states`, `idempotency_records`, `audit_events`, `containment_evidence`;
- criação do registro singleton `authorization_coordination (id=1)` com check `id=1`;
- constraints físicas, checks de formato, constraints de unicidade e foreign keys;
- foreign key diferida (`DEFERRABLE INITIALLY DEFERRED`) em `refresh_tokens(family_id, replaced_by)`;
- índices estruturais de `07 §12`.

Nenhuma tabela de domínio, coluna `tenant_id` ou mecanismo paralelo de persistência poderá ser adicionado.

### IAS-BL-F01-006 — Executor de migrations

Implementar modo operacional dedicado (`migrate`) no mesmo executável do IAS:

- aplicação linear e atômica de versões de migration;
- detecção de versões divergentes ou incompatíveis;
- tratamento seguro de estado `dirty` com bloqueio de inicialização;
- serialização determinística de execução via locks de migração;
- rollback somente quando documentado e seguro.

### IAS-BL-F01-007 — Liveness e readiness de infraestrutura

Implementar os contratos de health check públicos de `08 §§25.1–25.2` e `11`:

- probe `GET /v1/health/live`: responde `HTTP 200 OK` com `{"status":"live"}` indicando a saúde do processo em execução, sem depender do estado de dependências funcionais externas;
- probe `GET /v1/health/ready`: responde `HTTP 200 OK` com `{"status":"ready"}` quando o PostgreSQL está conectado, schema íntegro e instância apta a atender requisições; responde `HTTP 503 Service Unavailable` com o payload minimizado e canônico `{"status":"not_ready"}` caso o banco esteja inacessível, schema desatualizado ou inconsistência detectada;
- ausência de vazamento de detalhes técnicos sensíveis no payload de resposta de readiness.

### IAS-BL-F01-008 — Configuração de trusted proxies

Implementar módulo de parsing e identificação de rede de `09 §12` e `11`:

- configuração declarativa de blocos CIDR de proxies confiáveis (*trusted proxies*);
- parsing de cabeçalhos de encaminhamento;
- distinção operacional clara entre endereço imediato do peer de rede e endereço IP efetivo do cliente para fins de segurança (base para o Plano SEG-05).

### IAS-BL-F01-009 — Writer transacional de AuditEvent e base de contenção

Antecipar a infraestrutura de escrita durável de auditoria de `07 §10` e `12 §5`:

- persistência na tabela `audit_events` com o envelope canônico:
  - `id` (UUIDv7 gerado pelo IAS);
  - `event_type` (pertencente estritamente ao catálogo fechado de `12 §9.3`);
  - `result` (pertencente à taxonomia normativa fechada de `12`: `success`, `denied` ou `failure`; cada `event_type` aceita somente os resultados previstos na matriz do próprio evento em `12 §9.3`);
  - `occurred_at` (capturado via `clock_timestamp()`);
  - pares lógicos `(actor_kind, actor_reference)` e `(target_kind, target_reference)` consistentes;
  - `session_reference` (UUID opcional);
  - `technical_origin` (JSONB minimizado com allowlist estrita);
  - `request_id` (não nulo, obrigatório);
  - `correlation_id` (opcional);
  - `metadata` (JSONB submetido à allowlist específica por `event_type`);
- garantia de persistência dentro da **mesma transação PostgreSQL** da operação que causou o evento;
- proibição terminante de senhas, tokens brutos, refresh tokens, chaves privadas, segredos HMAC ou dados de domínio em qualquer coluna;
- suporte transacional a `containment_evidence` (`07 §10.2`) em falhas recuperáveis do caminho normal de auditoria durante contenções obrigatórias de segurança via `SAVEPOINT`;
- comportamento *fail-closed*: falha de persistência de evento obrigatório cancela e reverte a operação de negócio dependente;
- concessão de privilégios de runtime no PostgreSQL restrita estritamente a `INSERT` e `SELECT` nas tabelas de auditoria, sem concessão de `UPDATE` ou `DELETE`.

### IAS-BL-F01-010 — Core durável de IdempotencyRecord

Antecipar a infraestrutura transacional de idempotência de `07 §9` e `08 §28`:

- persistência na tabela `idempotency_records` com chave primária e escopo lógico por `(requester_account_id, operation_key, key_digest)`;
- cálculo determinístico do `key_digest` via HMAC do valor do cabeçalho `Idempotency-Key`;
- cálculo determinístico do fingerprint HMAC sobre o payload e parâmetros relevantes da requisição;
- sequência de reserva e concorrência sob `READ COMMITTED`:
  - execução de `INSERT ... ON CONFLICT (requester_account_id, operation_key, key_digest) DO NOTHING RETURNING id`;
  - se a linha for inserida com sucesso, transação obtém a reserva com estado transitório `reserved`;
  - se houver conflito de inserção, execução de `SELECT ... FOR UPDATE` em comando posterior com novo snapshot;
  - validação estrita de `expires_at` pós-lock contra `clock_timestamp()`;
- constraint trigger diferida no PostgreSQL que valida no momento do commit que nenhuma linha permaneça em estado `reserved` (rejeitando e abortando a transação se a linha não tiver transitado para `completed` ou se não tiver sido removida);
- detecção de requisição conflitante com mesmo cabeçalho mas fingerprint divergente, rejeitando com erro padronizado (`idempotency_key_conflict`);
- detecção de operação em andamento com resposta contratual (`idempotency_in_progress`);
- armazenamento da referência do resultado completado em `result_reference` (objeto JSON com discriminador);
- capacidade de reprodução (*replay*) do resultado gravado sem repetição dos efeitos colaterais de negócio;
- classificação entre resultados recuperáveis e irrecuperáveis (`idempotency_result_unrecoverable`);
- tratamento de commit conhecido, commit ambíguo e respostas perdidas sem reemissão insegura de segredos efêmeros.

### IAS-BL-F01-011 — Core durável de rate limiting e controle de abuso

Antecipar a infraestrutura reutilizável de controle de abuso baseada em estado PostgreSQL de `07 §8.1-8.2` e `09 §§3-5`:

- persistência compartilhada em `rate_limit_subjects`, `rate_limit_attempts` e `login_failure_states`;
- derivação determinística de chaves por HMAC com segredo dedicado e separação de finalidade e dimensão (`login_account`, `login_ip`, `refresh_session`, `admin_account`);
- algoritmo de aquisição ordenada contra deadlocks:
  - cálculo de todos os pares `(dimension, subject_digest)` aplicáveis à requisição;
  - ordenação binária estrita dos pares de sujeitos;
  - criação atômica via `INSERT ... ON CONFLICT DO NOTHING` e bloqueio com `SELECT ... FOR UPDATE` de cada sujeito ordenadamente;
  - criação/bloqueio subsequente da linha correspondente em `login_failure_states` quando aplicável (sujeitos sempre antes de `login_failure_states`);
- contagem de tentativas em janela móvel exata `(T - W, T]` utilizando `clock_timestamp()` obtido após os bloqueios;
- avaliação conjunta de todas as dimensões concorrentes antes de qualquer inserção;
- política de curto-circuito (*fail-closed*): se qualquer dimensão exceder a quota, a requisição é recusada sem inserção de nova tentativa em nenhuma dimensão, registrando evento de auditoria `security.rate_limit_exceeded` com `result = 'denied'`;
- inserção atômica de exatamente uma ocorrência em `rate_limit_attempts` por dimensão admitida com o mesmo timestamp T no mesmo commit;
- rastreamento de falhas consecutivas e cálculo de `blocked_until` em `login_failure_states`;
- garantia de que falha de banco de dados ou indisponibilidade de locks fecha o fluxo de autenticação (*fail-closed*);
- core pronto para conexão de políticas específicas de autenticação humana em F04 e autenticação de serviço em F07.

## 6.4 Testes e evidências

- aplicação bem-sucedida de todas as migrations em banco vazio com validação de constraints e índices;
- migração idempotente (reexecução de migrations sem erro e sem efeitos redundantes);
- testes de parsing de configuração: arquivos válidos, inválidos, ranges violados e campos desconhecidos rejeitados;
- falha imediata por segredo ausente ou ilegível;
- falha determinística sob PostgreSQL indisponível;
- liveness retornando 200 e readiness retornando 503 quando o banco está inoperante;
- gravação transacional de `audit_events` com validação de envelope, allowlist e taxonomia (`success`, `denied`, `failure`);
- reversão de `audit_events` quando transação de negócio sofre rollback;
- salvamento de `containment_evidence` via savepoint em contingência simulada;
- reserva, confirmação e detecção de conflito em `idempotency_records`;
- rejeição de transação que mantenha linha `reserved` no commit pela trigger diferida;
- aquisição ordenada e avaliação conjunta de rate limiting em janela móvel exata;
- execução completa da suíte de F01 sob `go test -race`.

## 6.5 Gate F01

```text
configuração determinística e fail-fast validada
AND schema V1 completo aplicado via migrations reais de 07
AND singleton authorization_coordination (id=1) ativo
AND health probes (live e ready) conformes ao contrato de 08
AND writer transacional de AuditEvent operacional (taxonomia success, denied, failure) e integrado
AND core durável de IdempotencyRecord funcional com trigger diferida
AND core durável de rate limiting operacional com aquisição ordenada
AND comportamento fail-closed validado em todas as fundações
```

---

# 7. Fase F02 — Bootstrap, material inicial e coordenação de autorização

## 7.1 Objetivo

Permitir que uma instância recém-provisionada e vazia saia do estado inicial para um estado operacional seguro e reprodutível: criar catálogos estruturais aprovados, provisionar a primeira conta administrativa, preparar a `SigningKey` inicial, **antecipar as primitivas de coordenação de autorização e representabilidade** e executar a primeira concessão operacional (`bootstrap.initial_grant`) sem recorrer a bypass administrativo temporário ou concessão implícita.

## 7.2 Fontes principais

- `05-modelo-de-autorizacao.md` §§4–7;
- `07-esquema-do-banco.md` §§5, 7.3, 10.1, 11;
- `08-contratos-da-api.md` §§15, 22, 28;
- `09-seguranca-e-ameacas.md` §§21–22, 34–35;
- `11-provisionamento-e-configuracao.md` §§7–10;
- `12-observabilidade-auditoria-e-retencao.md` §§8, 9;
- Plano OPS-04 de `13`.

## 7.3 Backlog

### IAS-BL-F02-001 — Modo operacional de bootstrap

Implementar o modo de execução dedicado `bootstrap` no próprio executável do IAS:

- verificação obrigatória de que a instância encontra-se em estado vazio (sem contas prévias e sem concessões administrativas ativas);
- validação prévia de integridade de configuração e schema;
- execução atômica em transação única de banco de dados;
- repetição segura: se executado sobre instância já inicializada, reconhece o estado existente sem duplicar contas, chaves ou papéis;
- recusa terminante e encerramento seguro sob estado parcial ambíguo;
- ausência de privilégios implícitos permanentes ou backdoors administrativos.

### IAS-BL-F02-002 — Criação dos catálogos estruturais iniciais autorizados

Criar no banco os papéis e capacidades estruturais definidos pela configuração aprovada da instância:

- inserção dos papéis iniciais configurados;
- inserção das capacidades estruturais aprovadas;
- preservação das chaves de capacidade como strings opacas para o IAS;
- proteção das 21 capacidades reservadas do catálogo embutido `ias.*` de `IAS-DEC-043`;
- proibição de inclusão de regras ou papéis exemplificativos do documento-base histórico.

### IAS-BL-F02-003 — Primeira conta administrativa

Provisionar a primeira conta administrativa conforme o fluxo formal de `11 §7`:

- inserção da conta em `accounts` com status `active` e e-mail canonicamente normalizado;
- obtenção da credencial de senha inicial através de fonte segura de segredos;
- geração de verificador criptográfico Argon2id com parâmetros conformes a `13`;
- persistência atômica da credencial em `credentials` com status `active`;
- registro do evento de auditoria canônico `bootstrap.initial_admin_provision`;
- ausência de exposição da senha inicial em telas, logs ou eventos de auditoria.

### IAS-BL-F02-004 — Primitivas transacionais de coordenação de autorização e representabilidade

Implementar, antes da primeira concessão operacional, as primitivas internas necessárias para mutações estruturais de autorização:

- aquisição obrigatória do lock transacional no singleton `authorization_coordination (id=1)` antes de qualquer acesso ou lock em linhas de `accounts`;
- aplicação estrita da ordem física global de locks de `07 §11.1`: `authorization_coordination (id=1) -> accounts (por UUID crescente) -> roles/capabilities -> vínculos -> auditoria`;
- projeção transacional da autoridade resultante (conjunto de papéis e capacidades efetivas);
- cálculo pré-commit da representação serializada do token e verificação estrita do limite de **4096 bytes ASCII da serialização compacta JWS final** (`IAS-DEC-052` e Plano SEG-03 de `13`);
- rejeição integral da mutação com `HTTP 409 Conflict` e `code = authorization_not_representable` caso a autoridade resultante exceda 4096 bytes, proibindo terminantemente truncamento de claims, roles ou capabilities;
- incremento atômico do contador `accounts.authorization_version` da conta afetada exatamente uma vez na operação;
- proteção contra Time-of-Check to Time-of-Use (TOCTOU): reavaliação de todas as precondições e ausência de conflitos sob o lock de coordenação imediatamente antes do commit;
- gravação durável do evento de auditoria correspondente via writer transacional de F01 na mesma transação;
- nota formal de modelo: a verificação de proteção de "último administrador completo" não é forçada artificialmente na primeira concessão, pois neste ponto inaugural ainda não existe administrador ordinário anterior.

### IAS-BL-F02-005 — Primeira concessão operacional

Implementar o procedimento formal de primeira concessão de `11 §§8–9`:

- execução orientada a manifesto declarativo, explícito e revisável, sem senha ou material secreto;
- validação de schema do manifesto, instância alvo, beneficiários e capacidades atribuídas;
- validação estrita de que não existe delegador apto a realizar a concessão pela via administrativa ordinária;
- utilização mandatória das primitivas coordenadas de `IAS-BL-F02-004` (lock no singleton `authorization_coordination (id=1)`, bloqueio de contas por UUID crescente, cálculo de autoridade, limite de 4096 bytes JWS, incremento de `authorization_version`, revalidação TOCTOU e auditoria);
- inserção atômica dos vínculos estruturais em `account_roles`;
- registro do evento de auditoria canônico `bootstrap.initial_grant` (`12 §9.3`);
- repetição segura do mesmo manifesto sem duplicação de vínculos ou efeitos adicionais;
- proibição de concessão implícita ou automática durante o bootstrap.

### IAS-BL-F02-006 — SigningKey inicial e ativação

Implementar o ciclo de vida inicial da chave criptográfica ES256 conforme `09` e `11`:

- recuperação da referência opaca da chave privada no mecanismo de segredos;
- validação de estrutura do material público da chave (curva P-256 / secp256r1);
- persistência em `signing_keys` com identificador `kid` estável, algoritmo `ES256`, `lifecycle_state = 'active'` e `activated_at = now()`;
- garantia física de que no máximo uma chave esteja ativa (`UNIQUE((1)) WHERE lifecycle_state='active'`);
- material público em formato JSONB preparado para publicação subsequente via JWKS;
- registro do evento de auditoria canônico `key.activate` (`12 §9.3`).

### IAS-BL-F02-007 — Eventos de auditoria de bootstrap e primeira concessão

Registrar os eventos de auditoria do catálogo fechado utilizando o writer transacional de F01:

- evento `bootstrap.execute` com resultado e metadados permitidos;
- evento `bootstrap.initial_admin_provision` para o provisionamento da primeira conta;
- evento `bootstrap.initial_grant` para a primeira concessão operacional;
- evento `key.activate` para a ativação da chave criptográfica inicial;
- garantia de que falha na gravação do evento reverte atomicamente toda a inicialização.

## 7.4 Testes

- execução bem-sucedida de bootstrap em instância vazia;
- repetição de bootstrap sobre instância já inicializada (comportamento determinístico e idempotente sem efeitos extras);
- execuções concorrentes de bootstrap disputando o mesmo banco (uma vence, outra falha de forma segura sem corrupção);
- rollback transacional completo sob simulação de falha antes do commit;
- primeira concessão operacional via manifesto executada sob coordenação e ordem correta de locks, registrando `bootstrap.initial_grant`;
- rejeição de concessão que exceda 4096 bytes no token simulado com `authorization_not_representable` (Plano SEG-03);
- verificação de TOCTOU na primeira concessão com mutação concorrente injetada;
- persistência íntegra dos eventos de auditoria obrigatórios em `audit_events` com taxonomia `success`, `denied`, `failure`;
- execução dos cenários de teste aplicáveis do Plano OPS-04 de `13`.

## 7.5 Gate F02

```text
instância vazia sai para estado inicial determinístico
AND catálogos estruturais provisionados
AND primeira conta administrativa criada com senha segura (bootstrap.initial_admin_provision)
AND primitivas de coordenação de autorização e limite de 4096 bytes operacionais (SEG-03)
AND primeira concessão operacional executada sob coordenação e auditoria (bootstrap.initial_grant)
AND SigningKey inicial ativa com unicidade garantida (key.activate)
AND repetição de bootstrap segura e idempotente comprovada
AND nenhum bypass de autorização ou concessão implícita introduzida
```

---

# 8. Fase F03 — Autorização estrutural interna

## 8.1 Objetivo

Implementar o núcleo interno de autorização estrutural necessário para a autenticação humana e para as futuras rotas administrativas: leitura de catálogos, projeção determinística de papéis e capacidades, serialização de mutações ordinárias sob coordenação global, aplicação rigorosa do invariante do último administrador completo, incremento controlado de `authorization_version` e serviço interno de decisão administrativa.

Esta fase não expõe endpoints administrativos públicos, mas fornece a lógica e os serviços internos que garantem que nenhuma mutação ou emissão viole os invariantes de autorização.

## 8.2 Fontes principais

- `03-entidades-e-relacionamentos.md` §§4–5;
- `04-estados-e-transicoes.md` §§4–7;
- `05-modelo-de-autorizacao.md` §§3–9;
- `07-esquema-do-banco.md` §§5, 11;
- `09-seguranca-e-ameacas.md` §§15, 25–29;
- `11-provisionamento-e-configuracao.md` §§8–9;
- `12-observabilidade-auditoria-e-retencao.md` §§8, 9;
- Plano CONC-04 de `13`.

## 8.3 Backlog

### IAS-BL-F03-001 — Repositórios e leitura de Role/Capability

Implementar a camada de acesso a dados para leitura de catálogos e vínculos:

- consultas otimizadas às tabelas `roles`, `capabilities`, `account_roles` e `role_capabilities`;
- filtragem estrita de entidades ativas para novos vínculos;
- preservação de vínculos históricos para fins de rastreabilidade;
- tratamento de chaves de capacidade como identificadores textuais opacos.

### IAS-BL-F03-002 — Cálculo e projeção de autorização efetiva

Implementar a função de projeção determinística de autoridade:

- agregação de papéis vigentes associados à conta;
- expansão de todas as capacidades associadas aos papéis da conta;
- deduplicação estrita de capacidades e ordenação lexicográfica determinística;
- separação clara de contexto entre contexto normal e administrativo;
- cálculo da versão corrente de autorização (`authorization_version`);
- cálculo da autoridade administrativa do solicitante com base em `administrator_only` e capacidades administrativas canônicas.

### IAS-BL-F03-003 — Coordenação transacional ordinária de mutações de autorização

Expandir as primitivas de coordenação de F02 para suportar operações administrativas com múltiplos alvos e solicitantes:

- aquisição obrigatória do lock transacional no singleton `authorization_coordination (id=1)` antes de qualquer lock em contas;
- bloqueio ordenado de contas por `id` UUID em ordem crescente, incluindo solicitante, alvos diretos e todas as contas que tenham papéis ou capacidades afetados;
- bloqueio ordenado de sessões e famílias de refresh pertinentes antes da alteração de seus estados;
- reavaliação de autoridade do solicitante e dos alvos sob lock antes de aplicar qualquer alteração;
- serialização determinística de alterações de catálogo que impeça visões fragmentadas ou estados intermediários.

### IAS-BL-F03-004 — Invariantes do último administrador completo

Implementar a guarda transacional que impede a remoção do último administrador da instância:

- predicado de administrador completo: conta com status `active`, credencial de senha `active`, permissão de contexto administrativo e conjunto pleno de capacidades administrativas canônicas;
- avaliação do conjunto total de administradores completos **após** a simulação da mutação pretendida no estado composto;
- rejeição imediata da operação caso a mutação resulte em zero administradores completos na instância;
- aplicação do predicado em desativação de conta, remoção de papel administrativo e desassociação de capacidades administrativas;
- garantia de que contas temporariamente bloqueadas por rate limit não são excluídas da contagem de administradores completos.

### IAS-BL-F03-005 — Atualização transacional de authorization_version

Implementar a lógica de incremento de versão de autorização por conta:

- comparação entre o conjunto de papéis/capacidades efetivos antes e depois da operação;
- incremento de exatamente uma unidade em `accounts.authorization_version` se houver alteração efetiva nos conjuntos;
- ausência de incremento caso a operação seja idempotente ou resulte no mesmo conjunto de autoridade;
- revogação imediata de todas as sessões administrativas e famílias da conta caso a alteração resulte em perda de privilégio administrativo com o motivo canônico `authorization_reduced` (`10 §8.2`), inclusive a sessão do solicitante se este alterar a si próprio;
- realização de todos os efeitos, revogações e eventos na mesma transação atômica.

### IAS-BL-F03-006 — Serviço interno de decisão administrativa

Implementar serviço interno reutilizável para decisão de controle de acesso:

- validação de sessão/token administrativo ativo;
- verificação de status da conta do solicitante (`active`);
- verificação de presença da capacidade canônica requerida para a operação;
- retorno de decisões determinísticas (permitido ou negado) sem vazamento de existência ou dados de domínio.

## 8.4 Testes

- testes unitários de projeção determinística de papéis e capacidades (ordenação e deduplicação);
- testes de separação estrita entre contexto normal e administrativo;
- capacidade opaca tratada sem semântica de curso ou matrícula;
- execução do Plano CONC-04 de `13`: duas transações concorrentes tentando remover simultaneamente dois administradores restantes (exatamente uma vence e a outra é rejeitada para preservar o último administrador completo);
- verificação da ordem física de locks e ausência de deadlocks sob concorrência intensa;
- incremento exato de `authorization_version` e revogação atômica de sessões sob perda de privilégio;
- rollback atômico sob falha de auditoria ou violação de invariante.

## 8.5 Gate F03

```text
projeção determinística de autoridade implementada e testada
AND coordenação global de mutações via singleton id=1 operacional
AND invariante do último administrador completo validado sob concorrência (CONC-04)
AND authorization_version incrementada atomicamente por conta afetada
AND revogação de sessões administrativas sob perda de privilégio funcional
AND serviço interno de decisão administrativa pronto para suportar F04 e F05
```

---

# 9. Fase F04 — Autenticação humana e emissão inicial

## 9.1 Objetivo

Implementar o fluxo humano de autenticação: login com e-mail/senha, verificação de aptidão da conta e credencial, conexão ao mecanismo de rate limiting, aplicação estrita da ordem física de locks, criação de sessões persistentes com prazos normativos de `10`, emissão de refresh token family inicial, entrega de cookie de renovação e prova CSRF, emissão de access token curto ES256, publicação do JWKS público e tratamento de respostas de erro conforme matriz de `08 §34.3`.

## 9.2 Fontes principais

- `04-estados-e-transicoes.md` §§3, 5, 6;
- `05-modelo-de-autorizacao.md` §§4–7;
- `06-arquitetura-e-integracoes.md` §3;
- `07-esquema-do-banco.md` §§6, 8, 11;
- `08-contratos-da-api.md` §§10–14, 24, 34.3;
- `09-seguranca-e-ameacas.md` §§3–5, 11–18, 21–22, 24, 27, 33;
- `10-sessoes-tokens-e-reauth.md` §§2–6, 9;
- `12-observabilidade-auditoria-e-retencao.md` §§8, 9;
- `13-testes-e-validacao.md` CONC-02, CONC-03, SEG-01 a SEG-06.

## 9.3 Backlog

### IAS-BL-F04-001 — Normalização canônica de e-mail para autenticação

Implementar rotina determinística de normalização de e-mail de `09 §11` e `08 §10.1` (testada sob o Plano SEG-04 de `13`):

- conversão rigorosa para minúsculas;
- remoção de espaços em branco no início e fim (*trim*);
- compatibilidade com a constraint de unicidade `accounts.UQ(normalized_email)`;
- validação de formato sintático mínimo antes de qualquer consulta ao banco.

### IAS-BL-F04-002 — Verificação humana de senha

Implementar verificação com resistência a enumeração e temporização constante (Plano SEG-02 de `13`):

- verificação de hash Argon2id de acordo com os parâmetros mínimos e calibração de `13`;
- caminho resistente a enumeração: caso a conta não exista ou não possua credencial de senha ativa, executar cálculo simulado de verificação Argon2id com custo equivalente;
- prevenção de temporização diferencial entre contas existentes e inexistentes;
- ausência de logs ou registros de auditoria contendo a senha informada.

### IAS-BL-F04-003 — Avaliação de aptidão para autenticação

Implementar avaliação independente das guardas de estado de `04`:

- conta com status `active`;
- credencial com status `active`;
- ausência de bloqueio temporal em `login_failure_states` (`blocked_until` no passado ou nulo);
- preservação da independência das máquinas de estado sem colapsá-las em um único indicador público.

### IAS-BL-F04-004 — Conexão de rate limiting de login humano

Conectar as dimensões de autenticação humana ao mecanismo durável de rate limiting de `IAS-BL-F01-011` (Plano SEG-01 de `13`):

- sujeitos avaliados simultaneamente: e-mail normalizado (dimensão `login_account`) e endereço IP confiável extraído conforme `IAS-BL-F01-008` (dimensão `login_ip`);
- avaliação conjunta em janela móvel exata de 15 minutos: limite de 5 tentativas por conta e 100 tentativas por IP;
- se qualquer teto for atingido, recusa imediata com `HTTP 429 Too Many Requests` (`code = rate_limited`), auditando o excesso via `security.rate_limit_exceeded` com `result = 'denied'` sem registrar novas tentativas em nenhuma dimensão;
- contagem de 10 falhas consecutivas em `login_failure_states` gerando bloqueio temporal de 15 minutos e evento `security.lockout`;
- zeramento do contador de falhas consecutivas mediante login bem-sucedido na mesma transação;
- comportamento *fail-closed*: erro no banco ao avaliar o abuso recusa a autenticação.

### IAS-BL-F04-005 — Criação de sessão normal/administrativa

Implementar a persistência de sessões em `sessions` (`07 §6.1` e `10 §§2–3`):

- geração de `id` UUIDv7 (servindo como claim `sid` do token);
- categoria explícita: `normal` ou `administrative`;
- registro de `created_at = T` e `last_used_at = T` com o timestamp efetivo pós-locks;
- aplicação da regra temporal e parâmetros normativos aprovados em `10 §3`:
  - sessão normal: padrões `idle_timeout = 30 dias` e `absolute_timeout = 90 dias` (respeitando faixas configuráveis de `10 §3.1`);
  - sessão administrativa: padrões `idle_timeout = 12 horas` e `absolute_timeout = 7 dias` (respeitando faixas configuráveis de `10 §3.1`);
  - invariante mandatória de configuração: `absolute_timeout > idle_timeout`;
  - cálculo determinístico das datas de expiração:
    ```text
    created_at = T
    last_used_at = T
    absolute_expires_at = T + absolute_timeout_da_categoria
    idle_expires_at = min(T + idle_timeout_da_categoria, absolute_expires_at)
    ```
- armazenamento de contexto técnico de origem minimizado e filtrado por allowlist.

### IAS-BL-F04-006 — Limites simultâneos de sessão e política FIFO

Aplicar os tetos de sessões ativas por conta de `07 §6.1` e `10 §4`:

- máximo de 5 sessões ativas no total por conta;
- subteto de no máximo 2 sessões administrativas ativas por conta;
- contagem realizada sob lock da conta e de coordenação;
- se o teto for excedido, revogação automática da sessão ativa mais antiga do conjunto excedente (política FIFO);
- revogação atômica da família de refresh associada com motivo `session_limit_exceeded`;
- gravação durável da revogação e auditoria na mesma transação do login.

### IAS-BL-F04-007 — Criação de refresh token family e membro inicial

Implementar a cadeia de renovação de `07 §§6.2–6.3` e `10 §5`:

- criação do registro em `refresh_token_families` com relação estrita 1:1 com a sessão;
- geração de segredo de refresh token opaco criptograficamente seguro (mínimo 256 bits de entropia);
- cálculo do digest SHA-256 do segredo (32 bytes exatos);
- persistência em `refresh_tokens` com `consumed_at` e `replaced_by` nulos;
- expiração do membro truncada no menor valor entre a validade do refresh e o limite absoluto da sessão.

### IAS-BL-F04-008 — Prova CSRF e cookie de renovação

Implementar a entrega de cookies e prova CSRF conforme `08 §10` e `08 §11`:

- isolamento rigoroso entre cookies de contexto normal e administrativo, com seus nomes contratuais exatos de `08 §10`:
  - cookie normal: `__Secure-ias_normal_refresh` (`08 §10.1`), persistente conforme duração da sessão normal;
  - cookie administrativo: `__Secure-ias_admin_refresh` (`08 §10.2`), que não deve persistir além da sessão do navegador;
- atributos normativos de segurança para ambos os cookies:
  - `HttpOnly`;
  - `Secure`;
  - `SameSite=Lax`;
  - `Path=/v1/auth`;
  - `Domain` não é emitido (mantendo o cookie estritamente *host-only*);
- alinhamento estrito a `SameSite=Lax` para ambos os cookies conforme `08 §10`, sem adoção de atributos restritivos ou parâmetros adicionais não normatizados;
- refresh token nunca trafega em corpos JSON nem em URLs;
- endpoint `POST /v1/auth/csrf`: exige body `CsrfBootstrapRequest` com campo `context` (`normal | administrative`), valida o cookie de refresh correspondente e gera nova prova `X-CSRF-Token`;
- geração de prova CSRF efêmera associada à sessão entregue no payload de resposta.

### IAS-BL-F04-009 — Emissão de access token humano ES256

Implementar a emissão do token JWT de `08 §12` e `10 §6` (Plano SEG-03 de `13`):

- cabeçalho: `alg = ES256`, `typ = at+jwt`, `kid` da SigningKey ativa;
- claims mínimas normativas (`08 §12.2`): `iss`, `aud`, `sub` (`account_id`), `exp` (10 minutos padrão), `iat`, `nbf`, `jti`, `sid` (`session_id`), `roles`, `capabilities`, `authorization_version`, `token_use` (com valor compulsório `human`);
- distinção entre contexto normal e administrativo decorre exclusivamente da sessão (`sid`), audiência (`aud`) e da projeção autorizada de papéis e capacidades (`08 §§12.3–12.4`), sem criação de claim pública obrigatória `context`;
- projeção estrutural obtida sob coordenação;
- verificação estrita do limite de **4096 bytes ASCII da serialização compacta JWS final** (`IAS-DEC-052`);
- assinatura utilizando a chave privada ES256 ativa.

### IAS-BL-F04-010 — Publicação GET /v1/jwks

Implementar o endpoint público de chaves de `08 §24`:

- consulta exclusiva a chaves em `signing_keys` com estado `active` ou `verification_only`;
- exclusão de chaves aposentadas (`retired`) ou comprometidas;
- serialização RFC 7517 (JWKS) contendo apenas parâmetros públicos (`kty: EC`, `crv: P-256`, `x`, `y`, `kid`, `use: sig`, `alg: ES256`);
- cabeçalhos de controle de cache adequados;
- ausência absoluta de qualquer parâmetro privado.

### IAS-BL-F04-011 — Endpoint POST /v1/auth/login e ordem física global de locks

Integrar o login humano aplicando compulsoriamente a ordem física global de locks de `07 §11.1`:

```text
authorization_coordination (id=1)
→ idempotência, quando aplicável
→ controles de abuso, quando aplicáveis (rate_limit_subjects ordenados binariamente → login_failure_states)
→ accounts
→ roles/capabilities, quando aplicáveis
→ credentials
→ sessions
→ refresh_token_families
→ refresh_tokens
→ escritas posteriores / CSRF / auditoria
```

Regras de execução e conformidade contratual:

- conjuntos não aplicáveis ao fluxo são omitidos;
- um conjunto anterior da cadeia nunca é adquirido após um conjunto posterior;
- toda emissão de token humano que projeta autorização estrutural adquire obrigatoriamente `authorization_coordination (id=1)` antes do bloqueio da linha da conta em `accounts`;
- registro de auditoria via evento canônico `authentication.password` de `12 §9.3`:
  - sucesso: `result = 'success'`;
  - recusa por credencial/conta inapta ou inexistente: `result = 'denied'` ou `'failure'`;
- resposta de sucesso `200 OK` entrega access token, dados da sessão, prova CSRF e define o cookie de refresh;
- respostas de erro mapeadas estritamente conforme `08 §34.3`:
  - falha de autenticação (resistente a enumeração): `HTTP 401 Unauthorized` com `code = authentication_failed`;
  - violação de origem: `HTTP 403 Forbidden` com `code = origin_not_allowed`;
  - token resultante acima do limite: `HTTP 409 Conflict` com `code = authorization_not_representable`;
  - controle de abuso saturado: `HTTP 429 Too Many Requests` com `code = rate_limited`;
  - requisição inválida/JSON malformado: `HTTP 400 Bad Request` (`malformed_json` ou `invalid_request`).

## 9.4 Testes

- SEG-01: exaustão de força bruta, rate limiting distribuído e fail-closed com bloqueio em 5 tentativas e lockout em 10 falhas consecutivas;
- SEG-02: resistência a enumeração de contas e ataques de temporização (timing attacks) com análise estatística;
- SEG-03: validação da serialização compacta JWS final (teto de 4096 bytes) e claims na emissão;
- SEG-04: normalização canônica de e-mail e rejeição de e-mails sintaticamente malformados;
- SEG-05: validação de trusted proxies e extração segura de IP efetivo (`X-Forwarded-For`);
- SEG-06: auditoria e ausência absoluta de segredos nos sinks normativos;
- CONC-02A e CONC-02B: múltiplos logins concorrentes disputando o teto global de 5 sessões e o subteto de 2 sessões administrativas (política FIFO);
- CONC-03A e CONC-03B: login concorrente com desativação administrativa ou alteração de credencial;
- validação dos timeouts de sessão de `10 §3` e fórmulas de expiração;
- testes de separação entre sessão normal e administrativa e validação local contra JWKS.

## 9.5 Gate F04

```text
login humano atômico sob ordem física estrita de locks de 07 §11.1
AND erros contratuais estritos de 08 §34.3 (401 authentication_failed, 403 origin_not_allowed, etc.)
AND auditoria via evento canônico authentication.password com taxonomia success/denied/failure
AND sessões persistentes respeitando limites de 5 totais e 2 administrativas (FIFO)
AND timeouts de sessão normativos de 10 (normal 30d/90d, admin 12h/7d) e fórmula min(T+idle, absolute)
AND refresh token family inicial persistida com digest SHA-256 seguro
AND access token curto ES256 contendo autorização projetada e <= 4096 bytes JWS (SEG-03)
AND GET /v1/jwks validável localmente sem expor material privado
AND contexto administrativo autenticável apto para suportar as rotas de F05
```

---

# 10. Fase F05 — Administração de identidade e autorização

## 10.1 Objetivo

Expor, sob autenticação e autorização administrativas já funcionais, as operações administrativas da V1: criação, consulta e desativação de contas; gerenciamento de credenciais de senha; operações autorizadas sobre papéis e capacidades (sem terminologia ou ações de exclusão física); e gestão de vínculos estruturais através das rotas contratuais reais de `assign` e `remove`, garantindo a proteção do limite de representabilidade de token (4096 bytes JWS), os envelopes de paginação de `08` e a matriz de erros estáveis de `08 §34.3`.

## 10.2 Fontes principais

- `01-requisitos-consolidados.md` §§3–5;
- `02-casos-de-uso-e-atores.md` §§4–5;
- `03-entidades-e-relacionamentos.md` §§2–5;
- `04-estados-e-transicoes.md` §§3–5, 7;
- `05-modelo-de-autorizacao.md` §§4–8;
- `07-esquema-do-banco.md` §§4, 5, 11;
- `08-contratos-da-api.md` §§16–21, 28, 34.2, 34.3;
- `09-seguranca-e-ameacas.md` §§15, 25–29;
- `12-observabilidade-auditoria-e-retencao.md` §§8, 9;
- Planos CONC-03, CONC-04, SEG-03 e SEG-04 de `13`.

## 10.3 Backlog

### IAS-BL-F05-001 — Criação administrativa de conta

Implementar `POST /v1/admin/accounts` exatamente conforme `08 §16.1`:

- autenticação administrativa obrigatória e verificação da capacidade requerida (`ias.accounts.create`);
- política `administrator_only` como única política implementável da V1;
- suporte obrigatório a `Idempotency-Key` utilizando o core durável de `IAS-BL-F01-010`;
- contrato estrito do payload `AccountCreateRequest`:
  - campos obrigatórios: `email` e `initial_password`;
  - campos opcionais: `display_name` (string ou `null`) e `role_ids` (array de identificadores);
- normalização canônica do e-mail informado e checagem de unicidade física;
- inserção da conta com status `active` e campos de identidade mínima;
- criação compulsória da credencial de senha correspondente a partir de `initial_password` no mesmo efeito transacional da criação da conta;
- gravação do evento de auditoria canônico `account.create` (`12 §9.3`);
- respostas conforme matriz de `08 §34.3`: `201 Created` com header `Location`, ou erros canônicos `400 invalid_request`, `401 authentication_failed`, `403 forbidden`, `404 not_found` (papel inicial inexistente), `409 account_state_conflict`, `role_state_conflict`, `authorization_not_representable`, `idempotency_key_conflict`, `idempotency_in_progress`.

### IAS-BL-F05-002 — Consulta administrativa de conta

Implementar `GET /v1/admin/accounts/{account_id}` conforme `08 §16.2`:

- autenticação e autorização administrativa com capacidade requerida;
- retorno da representação `AccountRepresentation` contendo identidade mínima, status, papéis diretamente atribuídos e capacidades efetivas resultantes;
- ausência de rota dedicada para papéis por conta na V1, uma vez que a representação canônica de conta já agrega diretamente os papéis vigentes e capacidades efetivas;
- registro do evento de auditoria `account.read`;
- minimização de dados e ausência de segredos no payload;
- respostas conforme matriz de `08 §34.3`: `200 OK`, `401 authentication_failed`, `403 forbidden`, `404 not_found`.

### IAS-BL-F05-003 — Desativação administrativa de conta

Implementar `POST /v1/admin/accounts/{account_id}/disable` conforme `08 §16.3`:

- transição de status da conta para `disabled`;
- verificação transacional sob coordenação do invariante do último administrador completo;
- revogação imediata e atômica de todas as sessões ativas da conta com motivo canônico de desabilitação de conta (`10` §8.2) e das respectivas famílias de refresh;
- gravação do evento de auditoria canônico `account.disable` (`12 §9.3`);
- proibição terminante de exclusão física ou de reativação não aprovada na V1;
- respostas conforme matriz de `08 §34.3`: `204 No Content`, `401 authentication_failed`, `403 forbidden` (incluindo violação de último administrador), `404 not_found`, `409 account_state_conflict`.

### IAS-BL-F05-004 — Parâmetros e calibração de Argon2id para senhas administrativas

Implementar rotina de hashing e verificação para operações administrativas de credencial:

- parâmetros mínimos calibrados conforme `13` (mínimo de memória, iterações e paralelismo);
- geração de salt criptográfico seguro por credencial;
- suporte a pepper quando configurado no adaptador de segredos;
- ausência de texto plano de senha em dumps, logs ou auditoria.

### IAS-BL-F05-005 — Substituição administrativa de senha

Implementar `POST /v1/admin/accounts/{account_id}/credentials/password/replace` conforme `08 §17.1`:

- suporte a `Idempotency-Key` com o core durável de F01;
- atualização do hash Argon2id na tabela `credentials`;
- revogação atômica de todas as sessões ativas da conta (normais e administrativas) com o motivo canônico `password_replaced` e de suas respectivas famílias;
- gravação do evento de auditoria canônico `credential.replace` (`12 §9.3`);
- respostas conforme matriz de `08 §34.3`: `204 No Content`, `401 authentication_failed`, `403 forbidden`, `404 not_found`, `409 account_state_conflict`, `credential_state_conflict`, `idempotency_key_conflict`, `idempotency_in_progress`.

### IAS-BL-F05-006 — Desabilitação e comprometimento administrativo de credencial

Implementar as operações de ciclo de vida de credencial de `08 §§17.2–17.3`:

- desabilitação: `POST /v1/admin/accounts/{account_id}/credentials/password/disable`, transicionando status para `disabled`, revogando todas as sessões ativas da conta com motivo `credential_disabled` e famílias associadas, registrando evento `credential.disable`;
- comprometimento: `POST /v1/admin/accounts/{account_id}/credentials/password/mark-compromised`, transicionando para `compromised` com revogação das sessões por `credential_compromised`, registrando evento `credential.mark_compromised`;
- transações atômicas com respostas de `08 §34.3` (`204 No Content`, `401 authentication_failed`, `403 forbidden`, `404 not_found`, `409 account_state_conflict`, `credential_state_conflict`).

### IAS-BL-F05-007 — Operações autorizadas de Role e idempotência

Implementar exclusivamente as operações administrativas autorizadas de papéis conforme `08 §19` e `08 §26.1`:

- criação: `POST /v1/admin/roles`, recebendo `name` (obrigatório), `description` (opcional/nullable) e `capability_ids` (opcional), gravando status `active`, auditando via `role.create`:
  - suporte obrigatório a cabeçalho `Idempotency-Key` (`08 §26.1`) utilizando a infraestrutura transacional de `IAS-BL-F01-010`;
  - validação de concorrência e retorno de `409 Conflict` com `code = idempotency_key_conflict` ou `idempotency_in_progress` quando aplicável;
  - repetição segura (*replay*) devolvendo a representação original e cabeçalho `Idempotency-Replayed: true`;
- listagem: `GET /v1/admin/roles`, suportando paginação por cursor, auditando via `role.read`;
- consulta: `GET /v1/admin/roles/{role_id}`, auditando via `role.read`;
- atualização restrita de descrição: `PATCH /v1/admin/roles/{role_id}`, permitindo atualizar exclusivamente o campo `description` (mantendo `name` estritamente imutável e sem alterar versão de autorização), auditando via `role.update_description`;
- desativação: `POST /v1/admin/roles/{role_id}/deactivate`, transicionando status para `inactive`, auditando via `role.deactivate`;
- respostas conforme matriz de `08 §34.3` (`201 RoleRepresentation` com header `Location`, `200 CursorPageRoles`, `200 RoleRepresentation`, `204 No Content`, com erros `401 authentication_failed`, `403 forbidden`, `404 not_found`, `409 role_state_conflict`, `capability_state_conflict`, `authorization_not_representable`, `idempotency_key_conflict`, `idempotency_in_progress`);
- proibição de exclusão física, proibição de reativação na V1 e proteção contra alteração/desativação de papéis reservados do sistema.

### IAS-BL-F05-008 — Operações autorizadas de Capability e idempotência

Implementar exclusivamente as operações administrativas autorizadas de capacidades conforme `08 §20` e `08 §26.1`:

- criação: `POST /v1/admin/capabilities`, recebendo `key` (obrigatório) e `description` (opcional/nullable), validando sintaxe conforme regex de `07`, auditando via `capability.create`:
  - suporte obrigatório a cabeçalho `Idempotency-Key` (`08 §26.1`) utilizando a infraestrutura transacional de `IAS-BL-F01-010`;
  - validação de concorrência e retorno de `409 Conflict` com `code = idempotency_key_conflict` ou `idempotency_in_progress` quando aplicável;
  - repetição segura (*replay*) devolvendo a representação original e cabeçalho `Idempotency-Replayed: true`;
- listagem: `GET /v1/admin/capabilities`, suportando paginação por cursor, auditando via `capability.read`;
- consulta: `GET /v1/admin/capabilities/{capability_id}`, auditando via `capability.read`;
- atualização restrita de descrição: `PATCH /v1/admin/capabilities/{capability_id}`, permitindo atualizar exclusivamente o campo `description` (mantendo `key` imutável e sem alterar versão de autorização), auditando via `capability.update_description`;
- desativação: `POST /v1/admin/capabilities/{capability_id}/deactivate`, transicionando status para `inactive`, auditando via `capability.deactivate`;
- respostas conforme matriz de `08 §34.3` (`201 CapabilityRepresentation` com header `Location`, `200 CursorPageCapabilities`, `200 CapabilityRepresentation`, `204 No Content`, com erros `401 authentication_failed`, `403 forbidden`, `404 not_found`, `409 capability_state_conflict`, `authorization_not_representable`, `idempotency_key_conflict`, `idempotency_in_progress`);
- proibição de exclusão física, proibição de reativação na V1 e proteção estrita contra criação, alteração ou desativação das 21 capacidades reservadas do catálogo embutido `ias.*`.

### IAS-BL-F05-009 — Vínculos de papéis de conta: assign e remove

Implementar as operações de vínculo entre Conta e Papel utilizando estritamente as rotas reais de `08 §21.1–21.2`:

- atribuição: `POST /v1/admin/accounts/{account_id}/roles/assign`, registrando evento canônico `account_role.assign`;
- remoção: `POST /v1/admin/accounts/{account_id}/roles/remove`, registrando evento canônico `account_role.remove`;
- utilização estrita dos endpoints vigentes de vinculação (`assign` e `remove`), sem criar rotas alternativas de revogação ou consultas redundantes;
- execução sob a ordem física global de locks: lock transacional no singleton `authorization_coordination (id=1)` antes de contas, seguido de bloqueio de contas por UUID crescente;
- cálculo da autoridade resultante e verificação pré-commit de representabilidade: se a serialização compacta JWS final do token projetado exceder **4096 bytes ASCII** (`IAS-DEC-052` e Plano SEG-03 de `13`), a operação é **rejeitada integralmente** com `HTTP 409 Conflict` e `code = authorization_not_representable`, sem qualquer truncamento de dados;
- incremento atômico de `accounts.authorization_version` da conta se o conjunto de autoridade efetiva mudar;
- verificação da proteção do último administrador completo na remoção;
- revogação imediata de sessões administrativas e famílias da conta em caso de perda de privilégio administrativo;
- respostas conforme matriz de `08 §34.3`: `204 No Content`, `401 authentication_failed`, `403 forbidden` (incluindo último administrador), `404 not_found`, `409 account_state_conflict`, `role_state_conflict`, `authorization_not_representable`.

### IAS-BL-F05-010 — Vínculos de capacidades de papéis: assign e remove

Implementar as operações de vínculo entre Papel e Capacidade utilizando estritamente as rotas reais de `08 §21.3–21.4`:

- associação: `POST /v1/admin/roles/{role_id}/capabilities/assign`, registrando evento canônico `role_capability.assign`;
- desassociação: `POST /v1/admin/roles/{role_id}/capabilities/remove`, registrando evento canônico `role_capability.remove`;
- utilização estrita dos endpoints vigentes de vinculação (`assign` e `remove`), sem criar rotas alternativas;
- execução sob lock transacional no singleton `authorization_coordination (id=1)` e bloqueio ordenado de todas as contas com titulares afetados pela alteração do papel;
- cálculo de representabilidade para todas as contas afetadas, rejeitando com `HTTP 409 Conflict` (`code = authorization_not_representable`) caso qualquer conta tenha token excedendo 4096 bytes JWS compactos (Plano SEG-03);
- incremento de `authorization_version` para cada conta cujo conjunto efetivo seja alterado;
- verificação da proteção do último administrador completo na desassociação;
- respostas conforme matriz de `08 §34.3`: `204 No Content`, `401 authentication_failed`, `403 forbidden`, `404 not_found`, `409 role_state_conflict`, `capability_state_conflict`, `authorization_not_representable`.

### IAS-BL-F05-011 — Paginação e listagens administrativas

Implementar o padrão de paginação por cursor de `08 §7` e `08 §34.2`:

- parâmetro opaco `cursor` (string maxLength 2048) e parâmetro `limit` com valor padrão **50** e valor máximo **100** (mínimo 1);
- envelopes de resposta padronizados conforme schemas de `08 §34.2` (`CursorPageSessions`, `CursorPageRoles`, `CursorPageCapabilities`):
  ```json
  {
    "items": [],
    "next_cursor": null
  }
  ```
- campo `next_cursor = null` indica inequivocamente o fim da coleção;
- envelope estritamente delimitado a `items` e `next_cursor`, sem campos de totalização ou flags de continuidade não padronizados por padrão na V1;
- não expor a representação física interna do cursor como contrato público.

### IAS-BL-F05-012 — Problem Details e catálogo estável de erros administrativos

Implementar respostas de erro conforme especificação RFC 7807 (`application/problem+json`) e a matriz exata de `08 §29` e `08 §34.3`:

- formato padronizado com `Content-Type: application/problem+json` e `type = urn:ias:problem:{code}`;
- campos obrigatórios (`08 §29.2`):
  - `type`
  - `title`
  - `status`
  - `code`
  - `request_id`
- campos opcionais (`08 §29.3`), cuja opcionalidade não implica permissão arbitrária de `null`:
  - `detail` (informação humana explicativa, sem uso lógico pelo cliente);
  - `instance` (URI de referência da ocorrência);
  - `errors` (array de objetos `FieldError` contendo `field` e `code` conforme `08 §29.6`);
  - `retryable` (booleano indicando aptidão para nova tentativa);
- utilização estrita dos códigos de erro contratuais: `not_found`, `forbidden` (incluindo guardas de autoridade e último administrador), `account_state_conflict`, `credential_state_conflict`, `role_state_conflict`, `capability_state_conflict`, `session_state_conflict`, `authorization_not_representable`, `idempotency_key_conflict`, `idempotency_in_progress`, `idempotency_result_unrecoverable`;
- ausência absoluta de códigos inventados ou não padronizados;
- ausência de vazamento de existência de contas em endpoints não autorizados.

## 10.4 Testes

- SEG-03: rejeição integral com `HTTP 409 authorization_not_representable` quando o token afetado ultrapassa 4096 bytes ASCII na atribuição ou alteração de papéis/capacidades;
- SEG-04: validação de normalização e sintaxe de e-mail na criação de contas;
- constraint de unicidade física `accounts.UQ(normalized_email)`;
- hashing e verificação de senha sob pisos mínimos de calibração;
- operações autorizadas de Role e Capability (criação, listagem, consulta, atualização de descrição e desativação);
- verificação de que `PATCH /v1/admin/capabilities/{capability_id}` atualiza apenas descrição e não afeta chaves;
- rotas reais de vínculos estruturais (`assign` e `remove`) validadas;
- paginação com `items` e `next_cursor`, limit padrão 50 / máximo 100 conforme `08`;
- CONC-03: mutações administrativas concorrentes com login ou renovação;
- CONC-04: proteção concorrente do último administrador completo em desativações e remoções de vínculos;
- testes de idempotência nas operações administrativas com `Idempotency-Key`.

## 10.5 Gate F05

```text
administrador autenticado e autorizado operando contas e credenciais
AND operações autorizadas de Role e Capability funcionais sem semântica de exclusão física
AND rotas reais de vínculos estruturais (assign e remove) operacionais sob coordenação
AND paginação conforme contrato de 08 §34.2 (limit padrão 50, envelope items e next_cursor)
AND matriz de respostas e códigos de erro de 08 §34.3 aplicada integralmente
AND limite de representabilidade de token (4096 bytes JWS) rigorosamente aplicado (SEG-03)
AND invariante do último administrador completo preservado
AND idempotência durável comprovada nas operações mutáveis aplicáveis
AND nenhum endpoint ou fluxo fora da V1 exposto
```

---

# 11. Fase F06 — Ciclo de sessão e renovação

## 11.1 Objetivo

Completar o ciclo de vida humano pós-autenticação: rotação segura de refresh token single-use, tratamento de concorrência não punitiva na janela técnica de 5 segundos, detecção e contenção imediata de reuso fora da janela (`session.refresh_reuse`), logout atômico (`session.logout`), **alteração própria de senha com efeitos transacionais completos** (`credential.password_change`), listagem e revogações administrativas de sessões e avaliação consistente de expiração temporal.

## 11.2 Fontes principais

- `04-estados-e-transicoes.md` §§5, 6;
- `07-esquema-do-banco.md` §§6, 11;
- `08-contratos-da-api.md` §§14, 18, 28, 34.3;
- `09-seguranca-e-ameacas.md` §§13–14, 16–18, 23, 27;
- `10-sessoes-tokens-e-reauth.md` §§3–6;
- `12-observabilidade-auditoria-e-retencao.md` §§8, 9;
- Planos CONC-01, CONC-02 e CONC-03 de `13`.

## 11.3 Backlog

### IAS-BL-F06-001 — Refresh single-use com rotação

Implementar `POST /v1/auth/refresh` conforme `08 §14.2`, `10 §5` e `07 §11.1`:

- autenticação via cookie HttpOnly de renovação (`__Secure-ias_normal_refresh` ou `__Secure-ias_admin_refresh`) e cabeçalho `X-CSRF-Token`;
- validação de `Origin` presente e permitido contra a allowlist configurada (`08 §11`);
- execução transacional aplicando compulsoriamente a ordem física global de locks de `07 §11.1` e `IAS-BL-X-002`, necessária porque a emissão do novo access token requer a projeção consistente de autorização:
  ```text
  authorization_coordination (id=1)
  → idempotência, quando aplicável
  → controles de abuso, quando aplicáveis
  → accounts
  → roles e capabilities, quando necessárias à projeção
  → credentials, quando aplicável
  → sessions
  → refresh_token_families
  → refresh_tokens
  → CSRF / auditoria / escritas posteriores
  ```
  respeitando as regras de que conjuntos não aplicáveis são omitidos e nenhum conjunto anterior é adquirido após um conjunto posterior;
- validação de membro não consumido (`consumed_at IS NULL`), não expirado, sessão não revogada e limites válidos sob locks;
- consumo do membro predecessor: atualização de `consumed_at = now()` e `replaced_by = novo_id`;
- inserção atômica de exatamente um sucessor na mesma família com novo digest SHA-256 (32 bytes);
- atualização de `sessions.last_used_at` e extensão de `idle_expires_at` (calculada como `min(now() + idle_timeout, absolute_expires_at)`);
- rotação do cookie de refresh e entrega de novo access token e nova prova CSRF na resposta;
- gravação do evento de auditoria canônico `session.refresh` (`12 §9.3`);
- respostas conforme matriz de `08 §34.3`: `200 OK`, `401 refresh_failed`, `403 origin_not_allowed`, `csrf_validation_failed`, `409 refresh_conflict`, `authorization_not_representable`, `429 rate_limited`.

### IAS-BL-F06-002 — Janela técnica de reapresentação de 5 segundos

Implementar o tratamento de concorrência não punitiva de `07 §6.3` e `10 §5.3`:

- identificação de apresentação repetida do token já consumido dentro do intervalo de até **5 segundos** após o consumo (`now() - consumed_at <= 5s`);
- resposta segura com `HTTP 409 Conflict` e `code = refresh_conflict`;
- proibição de emissão de novos tokens e proibição de entrega do segredo vencedor;
- proibição de revogação punitiva da sessão ou da família dentro desta janela técnica legítima.

### IAS-BL-F06-003 — Detecção e contenção de reuse fora da janela

Implementar o mecanismo de defesa contra furto de refresh token de `10 §5.4`:

- detecção de apresentação de token já consumido com intervalo superior a 5 segundos (`now() - consumed_at > 5s`);
- contenção atômica imediata: revogação da sessão e revogação da família de refresh com motivo canônico `refresh_reuse_detected` (`10 §8.2`);
- registro do evento de auditoria canônico `session.refresh_reuse` com `result = 'denied'` (`12 §9.3`);
- resposta contratual `HTTP 401 Unauthorized` com `code = refresh_failed`;
- limpeza dos cookies de renovação na resposta.

### IAS-BL-F06-004 — Logout

Implementar `POST /v1/auth/logout` conforme `08 §14.3`:

- request contendo `context` explícito (`normal | administrative`);
- cookie de refresh correspondente ao contexto (`__Secure-ias_normal_refresh` ou `__Secure-ias_admin_refresh`);
- validação obrigatória de `Origin` presente e permitido (`08 §11`);
- validação obrigatória de `X-CSRF-Token` válido;
- ausência de exigência de Bearer ou access token humano;
- revogação transacional da sessão e da família correspondente com motivo canônico `logout` (`10 §8.2`);
- gravação do evento de auditoria canônico `session.logout` (`12 §9.3`);
- emissão de cabeçalho `Set-Cookie` com expiração no passado para limpeza do cookie de refresh no cliente;
- resposta `204 No Content`, com comportamento convergente previsto por `08 §14.3` quando a sessão já se encontra revogada, expirada ou o cookie já não referencia membro utilizável após validação do envelope de segurança.

### IAS-BL-F06-005 — Alteração própria de senha e efeitos transacionais completos

Implementar `POST /v1/auth/password/change` conforme `08 §14.4`, `07 §11.2`, `10 §6` e `08 §34.3`:

- autenticação obrigatória composta:
  - access token humano válido da sessão autora;
  - refresh cookie da sessão autora;
  - validação de `Origin` permitido;
  - cabeçalho `X-CSRF-Token` válido;
  - cabeçalho `Idempotency-Key` obrigatório;
- execução em transação única PostgreSQL respeitando rigorosamente a ordem global de locks:
  1. verificação da senha atual informada contra o verificador Argon2id existente da conta;
  2. cálculo do novo verificador Argon2id para a nova senha informada;
  3. **preservação obrigatória da mesma `Session` autora**, que permanece ativa;
  4. **preservação obrigatória da mesma `RefreshTokenFamily` autora**;
  5. consumo do membro corrente de refresh da família autora (`consumed_at` e `replaced_by` atualizados);
  6. criação de **exatamente um membro sucessor** de refresh na mesma família;
  7. rotação do refresh cookie correspondente no cliente;
  8. rotação e entrega de nova prova CSRF (`X-CSRF-Token`);
  9. **revogação atômica de todas as demais sessões ativas da conta** (normais e administrativas);
  10. revogação atômica das famílias de refresh correspondentes a essas demais sessões;
  11. preenchimento compulsório do **motivo canônico `password_changed`** nas demais sessões revogadas;
  12. gravação durável do evento de auditoria canônico `credential.password_change` via writer transacional de F01 (`12 §9.3`);
  13. persistência do registro de idempotência em estado `completed`;
- resposta contratual de sucesso `200 OK` contendo novo `access_token`, `token_type = "Bearer"`, `expires_in`, `csrf_token`, objeto da sessão autora e novo cookie de renovação;
- respostas de erro conforme matriz de `08 §34.3`: `401 authentication_failed`, `403 forbidden`, `origin_not_allowed`, `csrf_validation_failed`, `409 credential_state_conflict`, `authorization_not_representable`, `idempotency_result_unrecoverable`;
- tratamento de resposta perdida sob `Idempotency-Key`: repetição com mesma chave e mesmo body devolve o resultado seguro; caso o efeito tenha confirmado mas o segredo efêmero do cookie seja irrecuperável, responder `HTTP 409 Conflict` com `code = idempotency_result_unrecoverable`, instruindo limpeza de estado local e novo login com a nova senha, sem reverter efeitos e sem reemitir segredo inseguramente;
- proibição terminante de fluxos de recuperação autônoma de senha ou reautenticação.

### IAS-BL-F06-006 — Listagem administrativa de sessões

Implementar `GET /v1/admin/accounts/{account_id}/sessions` conforme `08 §18.1`:

- autenticação administrativa e verificação de autoridade;
- paginação por cursor e minimização de dados técnicos, utilizando envelope `CursorPageSessions` (`items`, `next_cursor`, limit padrão 50 / máximo 100);
- gravação do evento de auditoria `session.read`;
- status ativo, revogado ou expirado avaliado deterministicamente em relação a `revoked_at`, `idle_expires_at` e `absolute_expires_at`.

### IAS-BL-F06-007 — Revogação administrativa unitária de sessão

Implementar `POST /v1/admin/sessions/{session_id}/revoke` conforme `08 §18.2`:

- revogação atômica da sessão especificada com motivo `administrative_revocation`;
- revogação da família de refresh associada;
- gravação do evento de auditoria canônico `session.revoke` (`12 §9.3`);
- resposta `204 No Content` ou erro `409 session_state_conflict`.

### IAS-BL-F06-008 — Revogação administrativa de todas as sessões da conta

Implementar `POST /v1/admin/accounts/{account_id}/sessions/revoke` conforme `08 §18.3`:

- revogação em massa atômica de todas as sessões ativas da conta informada com motivo canônico `administrative_revocation` (`10 §8.2`);
- revogação de todas as famílias de refresh correspondentes;
- gravação do evento de auditoria canônico `session.revoke_all` (`12 §9.3`);
- resposta `204 No Content` ou erro `409 account_state_conflict`, `session_state_conflict`.

### IAS-BL-F06-009 — Avaliação de expiração idle e absolute

Implementar decisão consistente de expiração temporal em tempo de execução conforme `10 §3`:

- captura de `clock_timestamp()` imediatamente após os bloqueios de linha;
- comparação consistente contra `idle_expires_at` e `absolute_expires_at`;
- recusa segura de tokens ou renovações caso qualquer dos limites esteja vencido, sem depender de updates fictícios de revogação.

## 11.4 Testes

- CONC-01A: duas renovações concorrentes utilizando o mesmo membro dentro da janela de 5s (uma consome com sucesso, a outra recebe `409 refresh_conflict`);
- CONC-01B: renovação após 5s de consumo anterior (revogação imediata da família/sessão com motivo canônico `refresh_reuse_detected` (`10 §8.2`), evento `session.refresh_reuse` e erro `401 refresh_failed`);
- CONC-03: alteração própria de senha concorrente com renovação ou logout;
- validação integral da alteração própria de senha: nova senha comprovada, sessão autora ativa com novo cookie/CSRF, todas as demais sessões revogadas com motivo canônico `password_changed` e auditoria `credential.password_change`;
- tratamento de resposta perdida em alteração de senha e comportamento sob `idempotency_result_unrecoverable`;
- revogação administrativa unitária (`session.revoke`) e bulk (`session.revoke_all`);
- expiração por inatividade e limite absoluto testadas deterministicamente com clock injetável.

## 11.5 Gate F06

```text
rotação de refresh single-use atômica e segura (session.refresh)
AND janela técnica de concorrência de 5s operacional sem revogação indevida
AND contenção imediata de refresh token reuse fora da janela validada (session.refresh_reuse)
AND logout atômico com limpeza de cookies comprovado (session.logout)
AND alteração própria de senha transacional validada com todos os 13 efeitos (credential.password_change)
AND revogações administrativas (session.revoke e session.revoke_all) e expiração temporal consistentes
AND ciclo de vida humano completo sem introspecção ou reautenticação
```

---

# 12. Fase F07 — Integração de serviço

## 12.1 Objetivo

Implementar a autenticação de clientes de serviço da aplicação consumidora (M2M) na V1: gerenciamento de entidades `ServiceClient`, controle de credenciais `ServiceCredential`, rotação segura de segredos de serviço, emissão de tokens JWT curtos de serviço via `POST /v1/service/token`, escopos autorizados, auditoria via `authentication.service` e **precisão contratual estrita de códigos de erro (`service_authentication_failed`)**.

## 12.2 Fontes principais

- `03-entidades-e-relacionamentos.md` §6;
- `04-estados-e-transicoes.md` §8;
- `06-arquitetura-e-integracoes.md` §4;
- `07-esquema-do-banco.md` §7;
- `08-contratos-da-api.md` §§23, 34.3;
- `09-seguranca-e-ameacas.md` §§19–20, 35;
- `11-provisionamento-e-configuracao.md` §11;
- `12-observabilidade-auditoria-e-retencao.md` §§8, 9.

## 12.3 Backlog

### IAS-BL-F07-001 — Persistência e gerenciamento de ServiceClient

Implementar acesso e persistência da entidade `ServiceClient` de `07 §7.1`:

- tabela `service_clients`: `client_id` único, status `active` ou `inactive`;
- tabelas normalizadas `service_client_audiences` e `service_client_scopes`;
- desativação unilateral na V1 (sem reativação automática);
- escopos de serviço tratados como strings opacas de autorização entre serviços, sem misturar com capacidades humanas.

### IAS-BL-F07-002 — ServiceCredential e comparação segura

Implementar gerenciamento de credenciais de serviço de `07 §7.2`:

- tabela `service_credentials` com hash HMAC do segredo gerado externamente;
- garantia física de que no máximo uma credencial esteja corrente por cliente (`UNIQUE(service_client_id) WHERE superseded_at IS NULL`);
- substituição atômica: descarte do digest da credencial anterior (`secret_digest = NULL`, `status = 'inactive'`, `superseded_at = now()`) sob lock do cliente no mesmo commit da nova credencial corrente;
- verificação segura em tempo constante contra ataques de temporização.

### IAS-BL-F07-003 — POST /v1/service/token e precisão contratual de erros

Implementar o endpoint de emissão de token de serviço conforme `08 §23.2` e `08 §34.3`:

- autenticação via `client_id` e `client_secret`;
- validação de que o cliente e a credencial corrente estão ativos;
- validação da audiência solicitada contra as audiências configuradas para o cliente;
- validação dos escopos solicitados contra a lista de escopos autorizados do cliente;
- aplicação estrita dos códigos de erro contratuais:
  - credencial inválida, inexistente ou inativa: compulsoriamente **`HTTP 401 Unauthorized` com `code = service_authentication_failed`**;
  - audiência não permitida ou escopo não autorizado/não configurado: compulsoriamente **`HTTP 403 Forbidden` com `code = service_authorization_denied`** (sem revelar a causa específica);
  - se a serialização compacta JWS do token de serviço exceder 4096 bytes ASCII: **`HTTP 409 Conflict` com `code = authorization_not_representable`**;
  - saturação de limite de taxa: **`HTTP 429 Too Many Requests` com `code = rate_limited`**;
  - proibição de aplicação indiscriminada de erros genéricos ou códigos de falha humana;
- resposta de sucesso `200 OK` entregando `access_token`, `token_type = "Bearer"`, `expires_in` (faixa 60 a 600 segundos, padrão 300), `audience` e lista de `scopes` emitidos;
- registro do evento de auditoria canônico `authentication.service` (`12 §9.3`) com `result = 'success'` em caso de emissão, ou `result = 'denied'` / `'failure'` em caso de falha.

### IAS-BL-F07-004 — Emissão e claims do token de serviço

Implementar a estrutura do JWT de serviço de `08 §23.3` (Plano SEG-03 de `13`):

- cabeçalho: `alg = ES256`, `typ = at+jwt`, `kid` da SigningKey ativa;
- claims mínimas normativas (`08 §23.3`): `iss`, `aud`, `sub`, `exp` (conforme TTL configurado, padrão 5 minutos), `iat`, `nbf`, `jti`, `token_use` (com valor compulsório `service`), `scopes`;
- `sub` identifica o `ServiceClient` emissor, sem inclusão de claim redundante `client_id`;
- preservação estrita da ausência de claims de sessão ou humanas: não contém `sid`, não contém `roles`, não contém `capabilities` humanas;
- verificação estrita do limite de 4096 bytes JWS compactos.

### IAS-BL-F07-005 — Conexão de rate limiting de serviço

Conectar a autenticação de serviço ao mecanismo durável de rate limiting de `IAS-BL-F01-011`:

- aplicação de limites por `client_id` utilizando chave derivada por HMAC;
- ausência de segredos ou credenciais em texto claro na chave de quota;
- fail-closed determinístico sob indisponibilidade do banco.

### IAS-BL-F07-006 — Auditoria durável de eventos de serviço

Registrar os eventos de auditoria do catálogo fechado via writer transacional de F01:

- evento canônico `authentication.service` sob sucesso (`result = 'success'`) ou falha (`result = 'denied'` ou `'failure'`);
- evento canônico `service_credential.replace` sob substituição de credencial de serviço (`12 §9.3`);
- auditoria atômica no mesmo commit da operação.

## 12.4 Testes

- autenticação com credencial de serviço válida: sucesso `200 OK` e auditoria `authentication.service`;
- autenticação com credencial inválida ou inativa: validação estrita de `HTTP 401 Unauthorized` (`service_authentication_failed`);
- solicitação com audiência não configurada: validação estrita de `HTTP 403 Forbidden` (`service_authorization_denied`);
- solicitação com escopo não permitido: validação estrita de `HTTP 403 Forbidden` (`service_authorization_denied`);
- token curto validável localmente pela aplicação consumidora contra o JWKS público;
- teste da faixa de TTL de `expires_in` (60s a 600s, padrão 300s);
- substituição de credencial garantindo descarte do digest anterior e ausência de sobreposição, auditada como `service_credential.replace`;
- fail-closed do serviço sob falha simulada de persistência.

## 12.5 Gate F07

```text
ServiceClient e ServiceCredential gerenciados com no máximo uma corrente ativa
AND POST /v1/service/token operacional com códigos contratuais exatos (service_authentication_failed)
AND auditoria via evento canônico authentication.service (com taxonomia success, denied, failure)
AND substituição auditada como service_credential.replace
AND token curto ES256 emitido com scopes fechados e validável localmente (SEG-03)
AND rate limiting de serviço conectado ao core com fail-closed
AND nenhuma credencial de serviço utilizável como bypass de autorização humana
```

---

# 13. Fase F08 — Hardening de segurança, borda e conformidade transversal

## 13.1 Objetivo

Consolidar o endurecimento de segurança de borda e transversal para todas as superfícies da V1: canonicalização de IP efetivo e proteção contra spoofing de trusted proxies conforme Plano SEG-05; aplicação transversal estrita de CORS, Origin e CSRF; parsing estrito de requisição com teto geral de 64 KiB para body JSON conforme `08 §33.1`; verificação global de conformidade de idempotência; padronização de tratamento de falhas fail-closed; e sanitização de respostas e sinks de observabilidade.

Esta fase não introduz a persistência do rate limiting ou da idempotência pela primeira vez (já estabelecidas em F01), mas realiza o fechamento dos controles especializados de borda.

## 13.2 Fontes principais

- `08-contratos-da-api.md` §§9, 11, 26, 28–33;
- `09-seguranca-e-ameacas.md` §§11–14, 16–17, 23–31, 34–36;
- `07-esquema-do-banco.md` §§8, 9, 11;
- `11-provisionamento-e-configuracao.md` §§5, 6;
- Planos SEG-01, SEG-02, SEG-05 e CONC-03 de `13`.

## 13.3 Backlog

### IAS-BL-F08-001 — Hardening de rate limiting e políticas transversais de borda

Consolidar as políticas de limitação de taxa em todas as rotas expostas (Plano SEG-01 de `13`):

- validação de aplicação das quotas por rota, método e perfil;
- contagem e auditoria de recusas por saturação (`security.rate_limit_exceeded`);
- garantia de que nenhuma chamada funcional ignore a camada de abuso;
- testes de resiliência e medição de contenção do PostgreSQL sob carga de quotas.

### IAS-BL-F08-002 — Bloqueios de abuso e proteção contra enumeração

Consolidar as defesas contra ataques de enumeração e força bruta distribuída (Plano SEG-02 de `13`):

- sincronização de `login_failure_states` sob rotação de chaves digest;
- equalização de tempos de resposta (*timing equalization*) em todas as rotas de autenticação;
- garantia de que respostas de erro não revelem se o identificador ou conta existe no sistema.

### IAS-BL-F08-003 — Trusted proxies, canonicalização de IP efetivo e anti-spoofing

Consolidar a extração e validação do endereço IP efetivo conforme o Plano SEG-05 de `13` e `09 §12`:

- validação estrita da cadeia de cabeçalhos `X-Forwarded-For`;
- parsing da direita para a esquerda (*rightmost untrusted peer*);
- descarte de IPs injetados por clientes fora da lista de CIDRs de proxies confiáveis;
- fallback seguro para o endereço físico da conexão TCP caso o proxy não seja confiável;
- canonicalização de representações IPv4 e IPv6.

### IAS-BL-F08-004 — CORS, Origin e CSRF transversais

Aplicar os controles de origem de `08 §§11, 26` e `09 §16`:

- verificação de cabeçalho `Origin` em todas as requisições mutáveis baseadas em cookie de sessão/refresh;
- rejeição imediata com `HTTP 403 Forbidden` (`code = origin_not_allowed`) para origens não cadastradas na allowlist;
- validação do token CSRF (`X-CSRF-Token`) sincronizada com o cookie e contexto da requisição;
- headers CORS mínimos e restritivos nos endpoints públicos aplicáveis.

### IAS-BL-F08-005 — Parsing estrito e limites de requisição

Aplicar proteções na camada de transporte HTTP conforme `08 §33.1` e `09 §24`:

- limite máximo de tamanho de corpo de requisição JSON de **64 KiB** conforme o contrato geral de `08 §33.1` (salvo limites menores específicos expressamente definidos);
- rejeição de requisições com media type incompatível com `HTTP 415 Unsupported Media Type`;
- parser JSON estrito: rejeição de campos duplicados, estruturas truncadas e tipos incompatíveis com `HTTP 400 Bad Request` (`code = malformed_json` ou `invalid_request`);
- validação de parâmetros de path conforme os tipos e regras contratuais de `08`, tratando identificadores públicos como `OpaqueId` (`08 §34.1` e `§34.2`) sem impor formato UUID, UUIDv7 ou detalhe de representação física do banco no contrato HTTP público;
- rejeição de parâmetros desconhecidos em endpoints de mutação estrita;
- sem fixar limites globais de cabeçalhos ou transporte não normatizados pelas fontes superiores.

### IAS-BL-F08-006 — Consolidação transversal de idempotência

Assegurar a conformidade em todas as exatamente cinco operações mutáveis que exigem `Idempotency-Key` conforme `08 §26.1`:
1. `POST /v1/admin/accounts`;
2. `POST /v1/admin/roles`;
3. `POST /v1/admin/capabilities`;
4. `POST /v1/admin/accounts/{id}/credentials/password/replace`;
5. `POST /v1/auth/password/change`.

Nenhuma outra operação da V1 exige `Idempotency-Key` nem possui semântica contratual de idempotência persistente por chave definida em `08 §26`. A presença eventual de header não autoriza aplicar replay, fingerprint, reserva de `IdempotencyRecord` ou códigos `idempotency_*` a operações fora das cinco declaradas em `08 §26.1` (tais como `login`, `refresh`, `logout`, emissão de token de serviço, `disable`, `deactivate`, `revoke`, `assign` e `remove`):

- validação de cobertura dos códigos de conflito de `08 §34.3` (`idempotency_key_conflict`, `idempotency_in_progress`, `idempotency_result_unrecoverable`);
- testes de repetição (*replay*) e detecção de conflitos de payload em larga escala;
- validação de recuperação após falha de transporte sem reexecução de efeitos de negócio.

### IAS-BL-F08-007 — Padronização de fail-closed e classificação de falhas

Consolidar a taxonomia de tratamento de falhas de `08 §28` e `09 §36`:

- tratamento padronizado para:
  - falha antes do commit: rollback seguro e retorno de erro limpo;
  - commit conhecido: resposta normal ou replay via idempotência;
  - commit ambíguo: verificação durável de estado antes de retry pelo cliente;
  - resposta perdida: recuperação via `Idempotency-Key` ou orientação a novo login;
- garantia de que falhas internas ou de dependência obrigatória resultem em fechamento seguro (*fail-closed*).

### IAS-BL-F08-008 — Sanitização central de respostas e sinks de observabilidade

Garantir a minimização de dados e proteção de segredos em todas as saídas (Plano SEG-06 de `13`):

- interceptor global de erros gerando respostas Problem Details conforme `08 §29`;
- mascaramento de traces internos, detalhes de SQL ou paths de arquivos em respostas públicas;
- filtros de sanitização assegurando ausência de senhas, tokens ou segredos em logs e telemetria.

## 13.4 Testes

- SEG-01: saturação de limites e fail-closed sob bloqueio do banco;
- SEG-02: temporização constante comprovada estatisticamente;
- SEG-05: testes de trusted proxies, canonicalização de IP efetivo e proteção contra spoofing de `X-Forwarded-For`;
- testes de Origin proibido retornando `403 origin_not_allowed`;
- envio de payloads JSON oversized (> 64 KiB), malformados ou com chaves duplicadas;
- CONC-03: concorrência e idempotência transversal sob falha de rede induzida.

## 13.5 Gate F08

```text
controles de abuso consolidados em todas as rotas aplicáveis (SEG-01)
AND parsing de trusted proxies imune a spoofing de IP comprovado conforme SEG-05
AND Origin, CORS e CSRF aplicados estritamente nas superfícies com cookie
AND parsing HTTP estrito aplicando o teto geral de 64 KiB para body JSON de 08 §33.1
AND conformidade transversal de idempotência garantida com códigos canônicos de 08 §34.3
AND interceptor de Problem Details e sanitização de segredos operacional (SEG-06)
```

---

# 14. Fase F09 — Auditoria avançada, exportação e observabilidade

## 14.1 Objetivo

Materializar os recursos avançados de governança de evidências e sinais operacionais do IAS: consulta administrativa com filtros fechados (`audit.query`), **exportação normativa de auditoria em JSON Lines (`audit.export`)** conforme `12 §12`, procedimentos de retenção e expurgo programado (`audit.purge`), pseudonimização determinística de identificadores (`audit.pseudonymize`), reconciliação de `containment_evidence` (`containment.reconcile`) e instrumentação de logs estruturados, métricas e tracing conforme `12 §§21–23`, preservando estrita neutralidade tecnológica e topológica.

Esta fase não é responsável por introduzir a gravação transacional básica de auditoria (já antecipada em F01), focando nas operações de ciclo de vida, consulta, exportação e telemetria.

## 14.2 Fontes principais

- `07-esquema-do-banco.md` §§10, 12;
- `09-seguranca-e-ameacas.md` §28;
- `12-observabilidade-auditoria-e-retencao.md` integralmente, com ênfase em §§5, 9, 10, 12, 16, 21–23;
- `13-testes-e-validacao.md` SEG-06 e matrizes de auditoria de §8.

## 14.3 Backlog

### IAS-BL-F09-001 — Consulta administrativa autorizada de auditoria

Implementar a interface de consulta interativa de auditoria de `12 §11`:

- autenticação administrativa sob capacidade requerida;
- modelo fechado de filtros: intervalo temporal `occurred_at`, `event_type`, `actor_reference`, `target_reference`, `result`;
- paginação determinística por cursor composto `(occurred_at, id)` com ordenação decrescente;
- minimização dos campos retornados;
- gravação obrigatória do evento de auditoria canônico `audit.query` (`12 §9.3`) para cada consulta executada.

### IAS-BL-F09-002 — Exportação normativa de auditoria

Implementar a operação privilegiada de exportação em lote de auditoria de `12 §12` (recurso normativo integrante da V1):

- especificação do artefato gerado:
  - **formato:** JSON Lines (JSONL);
  - **encoding:** UTF-8 estrito sem BOM;
  - **timestamp:** UTC em representação inequívoca compatível com RFC 3339;
  - **ordenação obrigatória:** `occurred_at DESC, id DESC`;
  - **integridade:** hash SHA-256 calculado sobre os bytes exatos do artefato final fechado;
  - **campo `artifact_digest_sha256`:** representação hexadecimal minúscula de 64 caracteres;
- limites e processamento:
  - processamento interno em lotes de no máximo **500 registros**;
  - limite máximo por operação: **100.000 registros** OU **256 MiB** de artefato final (prevalecendo o primeiro atingido);
  - proibição de sucesso parcial: qualquer falha em lote intermediário invalida o artefato temporário e encerra a operação como falha lógica, sem entrega de exportação parcial;
- ciclo de vida do artefato temporário:
  - armazenamento em diretório restrito e não público;
  - acesso restrito à autoridade de exportação;
  - vida máxima de **24 horas**, com remoção automática após entrega ou erro;
- sem criação de pipeline externo automático, filas, buckets ou mecanismos de outbox;
- geração obrigatória do evento de auditoria canônico `audit.export` (`12 §9.3`) com o digest gerado.

### IAS-BL-F09-003 — Reconciliação operacional de containment_evidence

Implementar o procedimento de reconciliação para evidências contingenciais de `07 §10.2` e `12 §10`:

- consulta a registros em `containment_evidence` com `reconciliation_state = 'pending'`;
- criação de novo registro append-only em `audit_events` correspondente à evidência contingencial;
- atualização atômica na mesma transação de `reconciliation_state = 'reconciled'`, `reconciled_at = now()` e `audit_event_id` apontando para o novo evento;
- gravação do evento de auditoria canônico `containment.reconcile` (`12 §9.3`);
- execução sob role operacional dedicada com privilégios específicos.

### IAS-BL-F09-004 — Retenção e expurgo programado de registros

Implementar os procedimentos operacionais de purga de `12 §§13–15`:

- aplicação das janelas de retenção aprovadas por categoria de evento;
- execução em lotes controlados com locks seguros para evitar contenção com o runtime principal;
- proteção e preservação de registros sujeitos a retenção estendida ou legal hold;
- gravação do evento de auditoria canônico `audit.purge` (`12 §9.3`) com contagem de registros removidos.

### IAS-BL-F09-005 — Pseudonimização determinística de identificadores

Implementar o procedimento operacional de pseudonimização de `07 §10.1` e `12 §16`:

- operação sob role operacional dedicada com concessão estrita de `UPDATE(actor_reference, target_reference)` em `audit_events` (sem concessão de `DELETE` ou edição de outras colunas);
- substituição de identificadores de contas excluídas/anonimizadas por pseudônimos determinísticos no namespace reservado `urn:ias:pseudonym:<hash>`;
- irreversibilidade prática e preservação da integridade estrutural e temporal dos registros;
- gravação do evento de auditoria canônico `audit.pseudonymize` (`12 §9.3`).

### IAS-BL-F09-006 — Logs estruturados

Implementar emissão de logs operacionais conforme `12 §20`:

- formato JSON estruturado UTF-8 em `stdout`/`stderr`;
- envelope mínimo normativo de `12 §20`:
  - `timestamp`: instante UTC;
  - `level`: severidade normativa (`debug`, `info`, `warn`, `error`);
  - `component`: componente IAS de baixa cardinalidade;
  - `operation`: operação técnica estável;
  - `request_id`: correlação quando houver requisição/operação correlacionável;
  - `outcome`: resultado técnico operacional;
  - `context`: campos técnicos allowlisted;
- severidades normativas estritas: `debug`, `info`, `warn`, `error` (`debug` desabilitável em produção sem autorizar conteúdo adicional);
- campo `context` como mapa raso de escalares com teto de **2 KiB serializado**, restrito à allowlist de chaves de `12 §20.1` (`http_method`, `route_template`, `status_class`, `duration_ms`, `db_operation`, `db_outcome`, `rate_limit_class`, `retry_class`, `trace_sampled`, `worker_operation`);
- remoção de campos inventados ou não normatizados como obrigatórios no envelope (tais como `message` ou `correlation_id`);
- preferência por `request_id` e contexto técnico minimizado em vez de identificadores pessoais, preservando `AuditEvent` como a fonte apropriada para evidência de ator/alvo;
- proibições estritas de `12 §20.2`: ausência absoluta de senhas, verifiers, peppers, tokens completos (access, refresh, service), digests de refresh/serviço, chaves privadas/HMAC, cookies, CSRF em texto claro ou dados de domínio.

### IAS-BL-F09-007 — Métricas normativas

Implementar e expor o catálogo normativo de métricas definido em `12 §21`, preservando nomes, tipos, unidades, labels permitidos, cardinalidade e minimização:

- contadores e histogramas essenciais de requisições, latências p95/p99, erros e status de conexões;
- proibição estrita de labels de alta cardinalidade (endereços IP, identificadores de usuário, e-mails, tokens);
- implementação neutra conforme a especificação de `12`, sem fixar previamente ferramentas ou portas não normatizadas.

### IAS-BL-F09-008 — Tracing distribuído

Instrumentar tracing conforme `12 §§22–23`, cobrindo as operações normativas, respeitando sampling, minimização, baixa cardinalidade e proibição de uso como segunda auditoria:

- propagação de contexto de rastreamento conforme a baseline normativa;
- spans cobrindo handlers HTTP, fronteiras transacionais e operações criptográficas;
- amostragem determinística e sanitização de atributos contra vazamento de segredos;
- sem fixar collectors ou protocolos além dos especificados nas fontes superiores.

### IAS-BL-F09-009 — Sinais de alerta e neutralidade topológica

Implementar a emissão de sinais para monitoramento operacional:

- exposição dos sinais operacionais para detecção de anomalias (taxa de falha de login, saturação de locks, falhas de contingência);
- garantia de neutralidade topológica: coletores de telemetria externos são observadores passivos e não dependências autoritativas nem bloqueantes para o funcionamento do IAS quando a evidência durável obrigatória já foi preservada.

## 14.4 Testes

- SEG-06: validação exaustiva de ausência de segredos nos cinco sinks normativos (banco, logs, métricas, traces, exportação);
- consulta de auditoria validando paginação por cursor, filtros e evento `audit.query`;
- exportação de auditoria validando formato JSONL, encoding UTF-8, ordenação `occurred_at DESC, id DESC`, hash SHA-256 exato e limite de 24h do artefato (`audit.export`);
- teste de rejeição de exportação parcial sob falha forçada;
- reconciliação de `containment_evidence` validando transição para `reconciled` e evento `containment.reconcile`;
- expurgo (`audit.purge`) e pseudonimização (`audit.pseudonymize`) testados com role de privilégios restritos.

## 14.5 Gate F09

```text
consulta administrativa de auditoria operacional com filtros fechados (audit.query)
AND exportação de auditoria em JSONL validada com SHA-256 conforme 12 §12 (audit.export)
AND reconciliação de containment_evidence funcional e atômica (containment.reconcile)
AND expurgo (audit.purge) e pseudonimização determinística (audit.pseudonymize) operacionais
AND logs, métricas e tracing conformes sem dados de alta cardinalidade ou segredos (SEG-06)
AND coletores externos comprovadamente não autoritativos para o runtime
```

---

# 15. Fase F10 — Operação, rotação, recovery e continuidade

## 15.1 Objetivo

Implementar os procedimentos operacionais de alto privilégio e continuidade: rotação ordinária e de emergência de `SigningKey`, rotação de HMACs com separação de finalidade, substituição de `ServiceCredential`, recuperação emergencial de administração (`recover-admin`), rotinas de backup, restore conservador e validação dos **nove cenários mandatórios de reconciliação pós-restore do Plano OPS-05 com readiness negativa (`HTTP 503 not_ready`) sob divergência**, assegurando comportamento estritamente fail-closed.

## 15.2 Fontes principais

- `09-seguranca-e-ameacas.md` §§22, 32, 35;
- `10-sessoes-tokens-e-reauth.md` §§6, 8;
- `11-provisionamento-e-configuracao.md` §§4.4–4.5, 10–14, 18–19;
- `12-observabilidade-auditoria-e-retencao.md` §§8, 9;
- Planos OPS-01, OPS-02, OPS-04 e OPS-05 de `13`.

## 15.3 Backlog

### IAS-BL-F10-001 — Rotação ordinária de SigningKey

Implementar o procedimento de rotação programada de `11 §10`:

- preparação de nova chave em `signing_keys` com estado `prepared`;
- ativação transacional da nova chave (`active`) com transição da anterior para `verification_only`, auditando via `key.activate`;
- publicação no JWKS de ambas as chaves durante o período de sobreposição;
- aposentadoria definitiva da chave antiga (`retired`) após o prazo de expiração de todos os tokens emitidos por ela, auditando via `key.retire`;
- auditoria durável de cada transição.

### IAS-BL-F10-002 — Contenção por comprometimento de SigningKey

Implementar a retirada emergencial de chave de `11 §10.6`:

- transição imediata da chave comprometida para `retired`, auditando via `key.retire`;
- remoção imediata da chave do JWKS público;
- invalidação de tokens assinados pela chave retirada;
- ativação de nova chave substituta não comprometida, auditando via `key.activate`;
- registro de auditoria de contenção de segurança.

### IAS-BL-F10-003 — Rotação de chaves HMAC por finalidade

Implementar o cutover isolado para cada família de segredos HMAC de `09 §4` e `11 §12`:

- rotação independente para sujeitos de rate limit (`abuse_subject`) e fingerprints de idempotência (`idempotency`), auditando via `key.hmac_cutover`;
- proibição de compartilhamento do mesmo segredo entre finalidades distintas;
- suporte à coexistência controlada de versões durante o cutover sem anulação indevida de bloqueios ativos de força bruta;
- fail-closed determinístico caso uma versão não possa ser avaliada com segurança.

### IAS-BL-F10-004 — Substituição de ServiceCredential

Implementar a substituição operacional de credencial de serviço de `11 §11`:

- geração externa do novo segredo e inserção da nova credencial corrente;
- descarte atômico do digest da credencial anterior sob lock de `service_clients`;
- garantia de que a credencial anterior não volte a autenticar chamadas após o commit;
- gravação do evento de auditoria canônico `service_credential.replace` (`12 §9.3`).

### IAS-BL-F10-005 — Recuperação administrativa emergencial (recover-admin)

Implementar o modo operacional `recover-admin` de `IAS-DEC-061` e `11 §13`:

- procedimento restrito de último recurso quando a instância perder todos os administradores completos aptos;
- suporte às modalidades aprovadas (modalidade A: restabelecimento de conta administrativa existente; modalidade B: provisionamento emergencial);
- contenção administrativa global durante a execução;
- proibição terminante de reversão de conta com status `disabled` para `active` (violação da máquina de estados de 04);
- proibição de utilização do recover-admin como rota ordinária de administração;
- gravação do evento de auditoria canônico `administration.recovery` (`12 §9.3`).

### IAS-BL-F10-006 — Backup e procedimentos de cópia de segurança

Implementar procedimentos executáveis de backup de `11 §14`:

- captura consistente e íntegra do estado compartilhado PostgreSQL (pg_dump / snapshot com arquivamento contínuo de WALs);
- documentação operacional de sincronização temporal com o material externo de segredos e KMS;
- gravação do evento de auditoria canônico `backup.execute`;
- verificação de integridade e checksums dos artefatos de backup.

### IAS-BL-F10-007 — Restore conservador e readiness durante inconsistência

Implementar a restauração conservadora de `11 §14` e `13` (Plano OPS-02):

- restauração do snapshot e recuperação pontual de transações (*point-in-time recovery*), auditando via `restore.execute`;
- comportamento determinístico em estado inconsistente, durante o restore ou antes do término da reconciliação:
  - probe `/v1/health/live` responde `HTTP 200 OK` (`{"status":"live"}`) indicando saúde do processo;
  - probe `/v1/health/ready` responde compulsoriamente **`HTTP 503 Service Unavailable`** com o payload público minimizado e canônico de `08 §25.2`:
    ```json
    {
      "status": "not_ready"
    }
    ```
  - todas as rotas funcionais permanecem em falha fechada (*fail-closed*), recusando tráfego funcional;
  - proibição de fechamento físico de porta TCP no executável;
  - proibição de inventar proxies ou intermediários de rede para mascarar o estado;
  - ausência de vazamento de causas de falha sensíveis no payload público;
  - probe `/v1/health/ready` transita para `HTTP 200 OK` (`{"status":"ready"}`) exclusivamente após a conclusão comprovada e íntegra de toda a reconciliação.

### IAS-BL-F10-008 — Reconciliação pós-restore e validação da matriz de 9 cenários OPS-05

Implementar a suíte executável para os nove cenários mandatórios de reconciliação pós-restore de `11 §§14.9, 19` e `13 §7.5`:

1. **Restore dentro do RPO:** replay de WALs bem-sucedido até o ponto nominal -> readiness transita para `200 OK`, fluxos operam normalmente;
2. **Backup parcialmente indisponível / corrompido:** aborto imediato fail-closed -> readiness permanece em `503 not_ready`, chamadas funcionais bloqueadas;
3. **PostgreSQL restaurado mais antigo que segredo externo vigente:** incompatibilidade de chaves externas -> readiness permanece em `503 not_ready`, rotas dependentes falham fechadas;
4. **Segredo externo mais antigo que PostgreSQL restaurado:** ausência de chave privada no cofre para chave ativa no banco -> bloqueio de emissão de novos tokens, readiness `503 not_ready`, log de auditoria emitido;
5. **SigningKey comprometida pós-snapshot:** proibição de revivescência de chave retirada -> procedimento atualiza status para inativo, readiness `503 not_ready` até regularização, tokens da chave comprometida rejeitados;
6. **ServiceCredential rotacionada pós-snapshot:** prevalência do cutover -> credenciais antigas recebem estritamente `HTTP 401 Unauthorized` (`service_authentication_failed`);
7. **Sessão revogada pós-snapshot:** aplicação do procedimento conservador de invalidação em massa -> tentativas de refresh recebem `HTTP 401 Unauthorized` (`refresh_failed`);
8. **Migration DDL executada entre backup e restore:** detecção de schema incompatível N-1 ou estado dirty -> recusa de inicialização, readiness `503 not_ready`;
9. **Falha / Crash durante procedimento de reconciliação:** interrupção do script/comando de reconciliação -> quarentena operacional ininterrupta com readiness `503 not_ready` até conclusão com sucesso.

## 15.4 Testes

- OPS-01: comprovação de RTO <= 2h e RPO <= 15min na infraestrutura de referência;
- OPS-02: execução de restore conservador com invalidação preventiva de sessões;
- OPS-04: execução de `recover-admin` em modalidade aprovada sem violação de estados;
- OPS-05: execução dos 9 cenários da matriz de reconciliação pós-restore;
- rotação ordinária e emergencial de SigningKey com verificação do JWKS (`key.activate`, `key.retire`);
- validação de que `/v1/health/ready` devolve compulsoriamente 503 com `{"status":"not_ready"}` durante todas as fases de inconsistência.

## 15.5 Gate F10

```text
rotação de SigningKey (key.activate, key.retire) e HMACs (key.hmac_cutover) validada
AND substituição de ServiceCredential segura sem sobreposição (service_credential.replace)
AND recover-admin validado sem violar estados proibidos (administration.recovery)
AND procedimentos de backup (backup.execute) e restore conservador (restore.execute) comprovados
AND os 9 cenários mandatórios de reconciliação de OPS-05 validados com readiness 503 (not_ready)
AND metas de RTO <= 2h e RPO <= 15min demonstráveis em ambiente de referência
```

---

# 16. Fase F11 — Integração e homologação da V1

## 16.1 Objetivo

Integrar todos os módulos desenvolvidos, transcrever a especificação OpenAPI 3.0 executável, executar a bateria integral de testes de conformidade, concorrência, segurança, operação e ensaios de carga de `13`, e consolidar o pacote final de evidências normativas para permitir a decisão humana formal de prontidão e release da V1.

Esta fase não declara prontidão produtiva automaticamente.

## 16.2 Backlog

### IAS-BL-F11-001 — OpenAPI 3.0 executável e validação por kin-openapi

Transcrever integralmente os contratos de `08` para especificação OpenAPI 3.0 oficial:

- transcrição exata de rotas, métodos, parâmetros, corpos de requisição e respostas;
- transcrição completa de esquemas Problem Details e códigos de erro estáveis;
- integração do validador `kin-openapi` na suíte de testes automatizados para checagem estrita de compatibilidade de todas as chamadas HTTP.

### IAS-BL-F11-002 — Suíte de testes E2E completa

Implementar e executar bateria de testes ponta a ponta sobre o binário compilado do IAS:

- fluxos humanos completos (login -> csrf -> refresh -> password change -> logout);
- fluxos administrativos completos (criação de conta -> atribuição/remoção de papéis -> alteração de senha -> desativação);
- fluxos de integração de serviço (autenticação M2M -> validação local de token);
- validação de headers, cookies, códigos de status e payloads de erro.

### IAS-BL-F11-003 — Matriz de rastreabilidade executada

Consolidar o mapeamento formal de rastreabilidade bidirecional de `13 §8`:

```text
IAS-DEC / IAS-REQ / IAS-UC
→ entidade / máquina de estado
→ schema físico do banco
→ endpoint e contrato de API
→ contramedida de segurança
→ evento de auditoria
→ plano de teste automatizado
→ artefato de evidência gerado
```

Confirmar que 100% dos requisitos normativos possuem testes e evidências correspondentes.

### IAS-BL-F11-004 — Planos de concorrência completos (CONC-01A a CONC-04)

Executar os ensaios de concorrência automatizados sob race detector:

- **CONC-01A:** reapresentação concorrente de refresh token dentro da janela de 5s;
- **CONC-01B:** reapresentação concorrente de refresh token fora da janela técnica (reuse);
- **CONC-02A:** múltiplos logins concorrentes disputando o teto global de 5 sessões (FIFO);
- **CONC-02B:** múltiplos logins administrativos disputando o subteto de 2 sessões;
- **CONC-03A:** mutações concorrentes de credencial/conta com login humano;
- **CONC-03B:** alteração própria de senha concorrente com renovação de refresh;
- **CONC-04:** mutações concorrentes de autorização disputando o último administrador completo.

### IAS-BL-F11-005 — Planos de segurança completos (SEG-01 a SEG-06)

Executar a suíte de ensaios de segurança e abuso de `13`:

- **SEG-01:** exaustão de força bruta, rate limiting distribuído e fail-closed;
- **SEG-02:** resistência a enumeração de contas e ataques de temporização (timing attacks);
- **SEG-03:** validação estrita da serialização compacta JWS final (teto de 4096 bytes) e claims;
- **SEG-04:** normalização e validação sintática de e-mail;
- **SEG-05:** validação de proxy reverso, IP efetivo e proteção contra spoofing de `X-Forwarded-For`;
- **SEG-06:** auditoria e ausência absoluta de segredos nos cinco sinks normativos.

### IAS-BL-F11-006 — Carga, desempenho e ensaio de pico temporário CARGA-02

Executar ensaios na infraestrutura de referência com base pré-populada de 20.000 MAU:

- **CARGA-01:** regime sustentado de **100 requisições por segundo (RPS) durante 30 minutos** contínuos;
- **CARGA-02 (Ensaio de pico temporário):** aplicação estrita da metodologia de `13 §5.3.1`:
  - **15 minutos de operação sustentada a 100 RPS**, imediatamente seguidos por
  - **5 minutos de pico temporário a 300 RPS**;
  - composição homologada do tráfego conforme rotas canônicas de `08`:
    - 60% de Renovações (`POST /v1/auth/refresh`) — 180 RPS no pico;
    - 15% de Consultas administrativas autorizadas (`GET /v1/admin/accounts/{account_id}`, `GET /v1/admin/accounts/{account_id}/sessions`) — 45 RPS no pico;
    - 10% de Leitura pública de JWKS (`GET /v1/jwks`) — 30 RPS no pico;
    - 10% de Login humano com senha (`POST /v1/auth/login`) — 30 RPS no pico;
    - 5% de Logout (`POST /v1/auth/logout`) — 15 RPS no pico;
- **Quality Gates normativos vinculantes:**
  - zero quedas ou crashes no processo Go (zero *panics*, zero encerramentos por *OOM killer* no IAS ou PostgreSQL);
  - preservação absoluta da integridade transacional e comportamento fail-closed;
- **Metas diagnósticas recomendadas de engenharia:**
  - erros HTTP 5xx abaixo de 1% durante os 5 minutos de pico;
  - retorno das latências p95 aos patamares nominais de regime sustentado em menos de 30 segundos após a redução da carga;
- **Metas normativas de latência p95 em regime sustentado:**
  - login humano: p95 <= 600 ms;
  - renovação de token: p95 <= 250 ms;
  - logout: p95 <= 250 ms;
  - leitura administrativa: p95 <= 400 ms;
  - escrita administrativa: p95 <= 600 ms.

### IAS-BL-F11-007 — Execução dos planos de operação e DR (OPS-01 a OPS-05)

Executar os ensaios de continuidade operacional de `13`:

- **OPS-01:** validação de RTO <= 2h e RPO <= 15min;
- **OPS-02:** restore conservador com invalidação em massa;
- **OPS-03:** compatibilidade e segurança de evolução de migrations de esquema;
- **OPS-04:** recuperação administrativa de emergência via `recover-admin`;
- **OPS-05:** execução completa dos 9 cenários de divergência pós-restore com verificação de prontidão negativa 503.

### IAS-BL-F11-008 — Quality Gate QG-01 (qualidade de código)

Comprovar a aprovação das ferramentas de análise estática de código:

- `gofmt -s -l .` sem nenhuma divergência;
- `go vet ./...` com zero avisos;
- `staticcheck ./...` com zero achados.

### IAS-BL-F11-009 — Quality Gate QG-02 (ausência de data races)

Executar toda a suíte de testes unitários, de integração e de concorrência com a flag `-race` ativada no Go e comprovar **zero data races** no relatório `race-report.txt`.

### IAS-BL-F11-010 — Quality Gate QG-03 (cobertura de código)

Comprovar através do relatório de cobertura:

- cobertura global de código da aplicação >= 85%;
- **100% de cobertura nos caminhos críticos normativos** (autenticação, rotação de refresh, cálculo de autorização, ordem física de locks, contingência e último administrador).

### IAS-BL-F11-011 — Quality Gate QG-04 (conformidade OpenAPI 100%)

Validar que 100% das requisições e respostas trocadas durante a suíte de testes E2E estejam em conformidade estrita com o documento OpenAPI 3.0 via `kin-openapi`, com zero violações de contrato registradas em `openapi-validation.log`.

### IAS-BL-F11-012 — Quality Gate QG-05 (homologação de carga e desempenho)

Produzir o relatório consolidado `load-test-summary.json` comprovando o cumprimento de todas as metas normativas de rendimento, picos de tráfego e latências p95.

### IAS-BL-F11-013 — Pacote final de evidências reproduzíveis

Compilar e arquivar na esteira de validação o pacote completo de evidências documentais e técnicas:

- `test-results.json`;
- `coverage.out` e `coverage.html`;
- `race-report.txt`;
- `openapi-validation.log`;
- `load-test-summary.json`;
- relatórios de execução dos planos OPS-01 a OPS-05;
- inventário fechado de versões (SHA de commit, versão de compilador Go, versão de imagem PostgreSQL, versão de migrations e configurações testadas).

### IAS-BL-F11-014 — Revisão técnica independente pré-release

Submeter o pacote compilado e todas as evidências a uma auditoria e revisão técnica independente adversarial, verificando:

- conformidade estrita com a baseline normativa `00` a `13`;
- segurança e ausência de regressões;
- integridade do esquema e transações do PostgreSQL;
- fidelidade absoluta aos contratos públicos da API;
- análise de riscos operacionais residuais.

### IAS-BL-F11-015 — Gate humano explícito de homologação e prontidão

A decisão de declarar a V1 concluída e apta para produção deverá ser uma decisão humana, formal, explícita e registrada, fundamentada na aprovação comprovada de todos os quality gates e planos de teste.

## 16.3 Gate F11

```text
QG-01 PASS (gofmt, go vet, staticcheck limpos)
AND QG-02 PASS (zero data races em race-report.txt)
AND QG-03 PASS (cobertura global >= 85% e 100% nos caminhos críticos)
AND QG-04 PASS (100% de conformidade com OpenAPI 3.0 via kin-openapi)
AND QG-05 PASS (100 RPS sustentados, CARGA-02 com 15min@100RPS + 5min@300RPS e p95 aprovados)
AND CONC PASS (planos CONC-01A a CONC-04 aprovados)
AND SEG PASS (planos SEG-01 a SEG-06 aprovados com SEG-06 limpo)
AND OPS PASS (planos OPS-01 a OPS-05 aprovados com matriz de 9 cenários)
AND rastreabilidade bidirecional 100% comprovada
AND revisão técnica independente concluída
AND decisão humana formal registrada
```

Sem a totalidade dessas evidências aprovadas, nenhuma declaração de prontidão de produção é autorizada.

---

## 17. Backlog transversal obrigatório

Os itens abaixo atravessam todas as fases da implementação e devem ser tratados como requisitos contínuos de desenvolvimento:

### IAS-BL-X-001 — Atomicidade e fronteira transacional

Toda operação cujo conjunto de efeitos seja definido como atômico por `00`, `07`, `09`, `10`, `11` ou `12` deverá confirmar ou reverter integralmente no PostgreSQL. Nenhuma escrita fora da transação exigida poderá ser confirmada.

### IAS-BL-X-002 — Ordem física global de locks

Toda rotina que execute operações concorrentes no PostgreSQL deverá obedecer compulsoriamente à ordem física global de locks de `07 §11.1`:

```text
(1) authorization_coordination (id=1)
(2) chave idempotente (idempotency_records)
(3) rate_limit_subjects ordenados binariamente por (dimension, subject_digest)
    → login_failure_states
(4) accounts em ordem crescente de UUID
(5) roles e capabilities ordenados por tabela e ID sob coordenação
(6) credentials / service_clients e service_credentials
(7) sessions em ordem crescente de ID
(8) refresh_token_families em ordem crescente de ID
(9) refresh_tokens em ordem crescente de ID
(10) escritas posteriores de vínculos, CSRF, auditoria e resultado
```

Regras permanentes de locks:

- conjuntos não aplicáveis a uma operação são omitidos;
- um conjunto anterior da ordem física nunca é adquirido após um conjunto posterior;
- toda emissão de token humano que projeta autorização e toda mutação estrutural de autorização adquire obrigatoriamente `authorization_coordination (id=1)` antes de qualquer lock em `accounts`.

### IAS-BL-X-003 — Clock controlável e tempo determinístico

Todas as decisões temporais (criação de timestamps, avaliação de janelas móveis, expirações de token/sessão/refresh, prazos de retenção) deverão utilizar fonte de tempo abstrata e injetável (*mockable clock*), garantindo testes determinísticos e reproduzíveis sem dependência de sleeps.

### IAS-BL-X-004 — Respostas de erro padronizadas em Problem Details

Todo e qualquer erro gerado pela API HTTP do IAS deverá seguir rigorosamente o padrão RFC 7807 (`application/problem+json`) e o catálogo estável de erros de `08 §34.3`, sem vazamento de stack traces ou diagnósticos internos.

### IAS-BL-X-005 — Minimização estrita de dados

Respostas HTTP, tokens JWT, cookies, logs operacionais, métricas e registros de auditoria deverão conter exclusivamente os campos estritamente autorizados para sua finalidade pelas fontes superiores.

### IAS-BL-X-006 — Ausência absoluta de segredos em observabilidade

Senhas em texto claro, hashes intermediários, segredos brutos de refresh tokens, chaves privadas, segredos HMAC, cookies e tokens de acesso brutos nunca poderão ser registrados em sinks de observabilidade (logs, métricas, traces, eventos de auditoria ou dumps de depuração), conforme Plano SEG-06 de `13`.

### IAS-BL-X-007 — Compatibilidade e governança de mudanças

Mudanças de schema de banco de dados, arquivos de configuração ou contratos públicos da API dentro da V1 deverão respeitar as políticas de compatibilidade e versionamento aprovadas, exigindo deliberação formal antes de qualquer alteração.

### IAS-BL-X-008 — Comportamento fail-closed determinístico

Quando qualquer dependência obrigatória (PostgreSQL, KMS/adaptador de segredos) estiver inacessível ou retornar erro, ou quando um controle de segurança não puder decidir de forma segura, o IAS deverá falhar compulsoriamente de forma fechada (*fail-closed*), recusando a operação.

### IAS-BL-X-009 — Instância exclusiva e proibição de multi-tenancy central

Nenhum módulo ou tabela poderá introduzir abstração de múltiplos tenants lógicos, colunas `tenant_id` ou compartilhamento de estado entre aplicações distintas. O IAS opera sob o modelo de uma instância exclusiva por aplicação consumidora.

### IAS-BL-X-010 — Independência absoluta de regras contextuais de domínio

Nenhum item de código poderá introduzir conceitos, entidades ou regras pertencentes ao domínio de negócio da aplicação consumidora (matrículas, pagamentos, assinaturas, cursos, propriedades). Chaves de autorização são processadas como identificadores textuais opacos.

---

## 18. Grafo de dependências lógicas entre fases

O grafo abaixo representa o encadeamento lógico de dependências e responsabilidades entre as fases saneadas, garantindo que nenhuma fase dependa de primitivas ou contratos inexistentes:

```text
F00 Fundação de engenharia
  ↓
F01 Configuração, runtime, persistência-base e primitivas transversais
  ├── (fornece schema, pgxpool, health checks, AuditEvent writer, Idempotency core, Rate Limit core)
  ↓
F02 Bootstrap, material inicial e coordenação de autorização
  ├── (utiliza AuditEvent writer de F01; antecipa coordenação id=1 e limite 4096 bytes JWS)
  ↓
F03 Autorização estrutural interna
  ├── (utiliza coordenação de F02; provê projeção de autoridade e invariante do último admin)
  ↓
F04 Autenticação humana e emissão inicial
  ├── (utiliza coordenação de F03, rate limit de F01, AuditEvent writer de F01; aplica ordem de locks de 07 §11.1)
  ↓
F05 Administração de identidade e autorização
  ├── (utiliza autorização de F03, autenticação de F04, Idempotency core de F01, rotas reais assign/remove)
  ↓
F06 Ciclo de sessão e renovação
  ├── (utiliza sessões de F04, Idempotency core de F01; implementa rotação, 5s window e alteração própria de senha)

F01 / F02
  ↓
F07 Integração de serviço
  ├── (utiliza schema de F01, signing key de F02, rate limit de F01; erro contratual service_authentication_failed)

F04 a F07
  ↓
F08 Hardening de segurança, borda e conformidade transversal
  ├── (consolidação de trusted proxies, CORS/Origin, limites de request de 64 KiB, fail-closed transversal)

F01 a F08
  ↓
F09 Auditoria avançada, exportação e observabilidade
  ├── (utiliza audit_events de F01; provê consulta de auditoria, exportação JSONL, expurgo, pseudonimização)

F09
  ↓
F10 Operação, rotação, recovery e continuidade
  ├── (utiliza auditoria de F09; executa rotações, recover-admin, backup/restore, 9 cenários OPS-05 com readiness 503)

F10
  ↓
F11 Integração e homologação da V1
  └── (executa OpenAPI 3.0, E2E, CONC-01 a 04, SEG-01 a 06, CARGA-01/02, QG-01 a QG-05)
```

Notas sobre o grafo saneado:

1. **Eliminação de dependências impossíveis:** o writer de `audit_events`, o core durável de `idempotency_records` e o core de `rate_limit_subjects` foram antecipados para F01. O bootstrap (F02), a autenticação humana (F04) e a administração (F05) já encontram essas primitivas disponíveis;
2. **Coordenação antes da concessão:** as primitivas de bloqueio singleton `authorization_coordination (id=1)`, cálculo de representabilidade de token (4096 bytes JWS) e proteção TOCTOU foram antecipadas para F02 antes da primeira concessão operacional, eliminando qualquer necessidade de bypass temporário;
3. **Fechamento transversal:** F08 e F09 representam especialização, consolidação e operações avançadas de borda e observabilidade, não adiamento de segurança básica;
4. **Subordinação ao Documento 15:** a divisão em sprints, branches, releases internos, marcos executivos e eventual paralelismo entre tarefas independentes será definida no futuro `15-plano-mestre-de-implementacao.md`.

---

## 19. Matriz resumida de rastreabilidade por documento

| Documento normativo | Principal materialização no backlog saneado |
|---|---|
| `00-decisoes-canônicas.md` | Escopo rigoroso da V1, exclusões de escopo futuro em §2.3, limites de domínio em §2.4, artefato único modular em F00/F01, isolamento de instância em F01 e em todas as fases. |
| `01-requisitos-consolidados.md` | Requisitos funcionais e não funcionais decompostos nas tarefas de F01 a F11, parâmetros mínimos de segurança e tempos de sessão. |
| `02-casos-de-uso-e-atores.md` | Casos de uso de autenticação humana em F04, casos de uso administrativos em F05, casos de uso de ciclo de sessão em F06, casos de uso de serviço em F07, casos de uso operacionais em F02 e F10. |
| `03-entidades-e-relacionamentos.md` | Modelo de dados refletido em F01 (migrations), persistência e relacionamentos estruturais em F02, F03, F05, F06, F07. |
| `04-estados-e-transicoes.md` | Máquinas de estado de contas, credenciais, sessões, clientes de serviço e chaves aplicadas estritamente em F03, F04, F05, F06, F07 e F10. |
| `05-modelo-de-autorizacao.md` | Projeção determinística de autoridade em F03, representabilidade de token (4096 bytes JWS) em F02 e F05, autorização administrativa em F05, proteção do último administrador em F03 e F05. |
| `06-arquitetura-e-integracoes.md` | Estrutura modular em Go em F00/F01, integração HTTP e persistência sem ORM em F01, integração da aplicação consumidora em F07. |
| `07-esquema-do-banco.md` | Migrations físicas em F01, ordem física global de locks em F01, F04 e no backlog transversal (§17 / `IAS-BL-X-002`), constraints de refresh em F04/F06, persistência de rate limit e idempotência em F01, auditoria e contingência em F01 e F09. |
| `08-contratos-da-api.md` | Health checks em F01 e F10, autenticação humana e erros contratuais em F04, contratos administrativos, paginação e rotas reais de vínculos (`assign`/`remove`) em F05, alteração própria de senha e sessões em F06, `service_authentication_failed` em F07, limite de 64 KiB para body JSON em F08, OpenAPI em F11. |
| `09-seguranca-e-ameacas.md` | Parâmetros de Argon2id em F04 e F05, rate limiting em F01, F04 e F08, anti-spoofing em F08, emissão ES256 em F04 e F07, ausência de segredos em observabilidade em F01, F08, F09 e no backlog transversal (§17 / `IAS-BL-X-006`). |
| `10-sessoes-tokens-e-reauth.md` | Sessões persistentes com timeouts normativos (30d/90d e 12h/7d) e limites FIFO em F04, rotação single-use, janela de 5s e contenção de reuse em F06, cookies e CSRF em F04 e F06, exclusão de reauth e introspecção em F04/F06. |
| `11-provisionamento-e-configuracao.md` | Parser e validação em F01, bootstrap e manifesto da primeira concessão em F02, rotação de chaves e substituição de credenciais em F10, matriz de 9 cenários de divergência pós-restore de OPS-05 com readiness 503 em F10. |
| `12-observabilidade-auditoria-e-retencao.md` | Writer transacional, envelope e taxonomia (`success`, `denied`, `failure`) em F01, catálogo normativo fechado de eventos em F02–F10, consulta e exportação normativa em JSONL conforme §12 em F09, reconciliação de containment em F09, expurgo e pseudonimização em F09, telemetria neutra de §§21–23 em F09. |
| `13-testes-e-validacao.md` | Ferramental em F00, critérios de aceite por fase, suíte de concorrência (CONC-01 a 04), segurança (SEG-01 a 06), carga CARGA-01 e CARGA-02 (15min@100RPS + 5min@300RPS) e Quality Gates QG-01 a QG-05 em F11. |

---

## 20. Critérios para criação de tarefas de implementação a partir deste backlog

Antes de abrir uma tarefa executiva derivada de qualquer item `IAS-BL-*`, o futuro plano mestre (`15`) deverá exigir que a tarefa contenha obrigatoriamente:

1. **Objetivo:** delimitação clara da mudança de código observável ou infraestrutura a ser criada.
2. **Fontes normativas:** referências exatas a artigos, seções e parágrafos dos documentos `00` a `13`.
3. **Componentes/arquivos afetados:** delimitação dos pacotes Go, arquivos SQL ou scripts envolvidos.
4. **Dependências lógicas:** itens predecessores obrigatórios e migrations necessárias.
5. **Invariantes:** restrições explícitas sobre o que não pode ser alterado ou relaxado.
6. **Contrato:** método HTTP, caminho de rota, esquemas de payload e erros contratuais exatos conforme `08 §34.3`.
7. **Persistência e locks:** tabelas manipuladas, ordem física exata de locks de `07 §11.1`, fronteira de transação e rollback.
8. **Controles de segurança:** ameaças mitigadas, validações de entrada, parâmetros criptográficos e fail-closed.
9. **Auditoria e observabilidade:** eventos de auditoria emitidos com envelope e catálogo de `12`, logs estruturados e métricas geradas.
10. **Testes automatizados:** testes unitários, testes de integração, testes negativos, testes de concorrência com `-race` e testes de carga aplicáveis.
11. **Evidências:** logs, relatórios JSON ou saídas de esteira exigidas para comprovar o aceite.
12. **Estratégia de rollback:** procedimento técnico de reversão da alteração em caso de falha.
13. **Critérios de aceite:** lista verificável de condições binárias necessárias para conclusão.
14. **Gate de aprovação:** critério de autorização para integração ao branch principal.

Uma tarefa não deverá ser iniciada ou mantida se a análise revelar:

- contrato público ambíguo ou em divergência com `08`;
- ausência de regra de segurança em `09`;
- conflito ou inversão na ordem física de locks de `07 §11.1`;
- tentativa de introduzir funcionalidade deliberadamente excluída da V1;
- necessidade de alterar decisão canônica de `00`.

Nesses casos, a tarefa deverá ser marcada imediatamente como `blocked` e submetida ao fluxo de governança superior.

---

## 21. Definition of Done por item

Um item deste backlog somente poderá transicionar para o estado `done` quando todas as condições abaixo forem comprovadamente satisfeitas:

```text
implementação de código concluída no repositório
AND análise estática (gofmt, go vet, staticcheck) sem nenhum achado ou aviso
AND testes unitários aplicáveis aprovados
AND testes de integração com banco de dados real aprovados
AND testes negativos e de abuso de segurança aplicáveis aprovados
AND testes de concorrência executados sob race detector (-race) com zero data races
AND conformidade estrita com o contrato OpenAPI 3.0 via kin-openapi quando aplicável
AND migrations executadas e validadas quanto a rollback quando aplicável
AND eventos de auditoria durável persistidos no envelope canônico quando aplicável
AND ausência absoluta de segredos comprovada nos sinks de observabilidade (SEG-06)
AND artefatos de evidência gerados e arquivados na esteira de validação
AND documentação de código e arquitetura sincronizada
AND nenhum desvio normativo aberto contra a baseline 00–13
```

A simples compilação de código ou término de digitação não autoriza a marcação de um item como concluído.

---

## 22. Riscos de execução e controles

| Risco identificado | Controle preventivo mandatário |
|---|---|
| Implementar funcionalidades futuras excluídas da V1 (convites, cadastro público, MFA, reauth, etc.) | Auditoria do escopo da tarefa contra §2.3 deste documento e `00 §11` antes de qualquer codificação. |
| Misturar lógica de domínio da aplicação consumidora (cursos, pagamentos, matrículas) com identidade | Aplicação estrita dos itens `IAS-BL-X-009` e `IAS-BL-X-010`; revisão de código barrando termos de domínio no IAS. |
| Inversão ou desrespeito à ordem física global de locks do PostgreSQL gerando deadlocks | Implementação mandatória do item `IAS-BL-X-002`; execução contínua dos planos CONC sob concorrência e `-race`. |
| Divergência entre código implementado e os contratos da API de `08` | Validação contínua de 100% dos payloads e códigos de erro via `kin-openapi` (QG-04) na esteira de testes E2E. |
| Vazamento de material sensível (senhas, segredos HMAC, tokens, chaves privadas) em logs ou auditoria | Execução do Plano SEG-06 sobre os cinco sinks; validação por regex e testes automatizados de inspeção de saída. |
| Tratar auditoria durável como log assíncrono passivo que pode ser descartado | Persistência mandatória na tabela `audit_events` na mesma transação PostgreSQL com fail-closed via F01. |
| Alegação de validação ou qualidade sem evidências executadas | Proibição de marcação de testes sem a geração dos artefatos normativos (`test-results.json`, `race-report.txt`). |
| Introdução inadvertida de dependências de concorrência ou topologias de worker não normatizadas | Preservação da neutralidade topológica do executável modular único sem impor schedulers complexos. |
| Saturação e degradação do PostgreSQL sob concorrência intensa de quotas de abuso | Validação da aquisição ordenada binária de sujeitos em F01/F08 e medição sob CARGA-01 e CARGA-02. |
| Utilização deste documento 14 como cronograma executivo rígido | Subordinação explícita da ordenação fina de tarefas e paralelismo ao documento `15-plano-mestre-de-implementacao.md`. |

---

## 23. Pontos em aberto identificados nesta decomposição

A versão `0.2.4` aprovada consolida as correções cirúrgicas e regressivas dos achados REV-001 a REV-010, IAS-14-R2-001 a IAS-14-R2-010, IAS-14-R3-001 a IAS-14-R3-007, IAS-14-R4-001 a IAS-14-R4-004 e IAS-14-R5-001 a IAS-14-R5-003:

- adequação da formulação contratual de `Idempotency-Key` em `IAS-BL-F08-006` para operações fora das cinco de `08 §26.1`, sem impor rejeição de header não normatizada (IAS-14-R5-001);
- distinção explícita entre campos obrigatórios (`type`, `title`, `status`, `code`, `request_id`) e opcionais (`detail`, `instance`, `errors`, `retryable`) de `ProblemDetails` em `IAS-BL-F05-012` conforme `08 §29` (IAS-14-R5-002);
- remoção de imposição de UUIDv7 no contrato HTTP público de parâmetros de path em `IAS-BL-F08-005`, tratando-os como `OpaqueId` conforme `08 §34.1` e `§34.2` (IAS-14-R5-003);
- correção editorial da referência normativa de Problem Details em `IAS-BL-F08-008` de `08 §27` para `08 §29`;
- explicitação da obrigatoriedade de `Idempotency-Key` em `POST /v1/admin/roles` e `POST /v1/admin/capabilities`, e consolidação exata das cinco operações que exigem chave na V1 conforme `08 §26.1` (IAS-14-R4-001);
- obrigatoriedade do campo `initial_password` em `POST /v1/admin/accounts` e criação compulsória da credencial no mesmo efeito transacional da conta conforme `08 §16.1` (IAS-14-R4-002);
- remoção da exigência de access token no endpoint `POST /v1/auth/logout`, restringindo as proteções a `context`, cookie de refresh, `Origin` e `X-CSRF-Token` conforme `08 §14.3` (IAS-14-R4-003);
- correção de fence de código corrompido em §1.4 (IAS-14-R4-004);
- conformidade integral do catálogo fechado de `revocation_reason` de `08` e `10 §8.2` em todo o documento (`authorization_reduced`, `refresh_reuse_detected`, `administrative_revocation`) (IAS-14-R3-001);
- alinhamento estrito das claims JWT mínimas para tokens humanos (`08 §12`) e de serviço (`08 §23.3`, com `sub` como identificador e sem claim redundante `client_id`) (IAS-14-R3-002);
- correção dos atributos de segurança do cookie administrativo em `08 §10` (`SameSite=Lax`, sem persistência além da sessão) (IAS-14-R3-003);
- explicitação da ordem física global de locks no refresh (`IAS-BL-F06-001`) iniciando por `authorization_coordination (id=1)` conforme `07 §11.1` e `IAS-BL-X-002` (IAS-14-R3-004);
- adequação estrita do envelope mínimo de logs operacionais a `12 §20` (`timestamp`, `level`, `component`, `operation`, `request_id`, `outcome`, `context`), removendo campos inventados (IAS-14-R3-005);
- correção dos parâmetros de sessão em F04 para a baseline de `10` e cálculo `min(T + idle, absolute)` (IAS-14-R2-001);
- alinhamento do envelope de paginação em F05 ao contrato de `08 §34.2` (`items`, `next_cursor`, limit padrão 50 / máximo 100) (IAS-14-R2-002);
- erradicação de códigos de erro HTTP inventados e adoção estrita das matrizes de `08 §34.3` para login e administração (IAS-14-R2-003);
- confronto e correção exaustiva de todos os literais de `event_type` contra o catálogo fechado de `12 §9.3` (IAS-14-R2-004);
- correção da taxonomia de `AuditEvent.result` para a tríade normativa `success`, `denied`, `failure` de `12 §5` (IAS-14-R2-005);
- correção do mapeamento formal dos planos de segurança de `13`, alinhando SEG-03 ao teto de 4096 bytes JWS e SEG-05 a trusted proxies / anti-spoofing (IAS-14-R2-006);
- adequação do limite geral de corpo de requisição JSON para 64 KiB conforme `08 §33.1` (IAS-14-R2-007);
- neutralização tecnológica e topológica da instrumentação de métricas e tracing em F09 conforme `12 §§21–23` (IAS-14-R2-008);
- correção de referências na matriz de rastreabilidade, apontando para o backlog transversal de §17 (IAS-14-R2-009);
- substituição de afirmação absoluta por formulação governável (IAS-14-R3-007).

A inexistência de divergências residuais foi atestada pela revisão técnica regressiva (GATE A) e homologada por aprovação humana formal expressa.

Permanecem sob a competência exclusiva do próximo documento (`15-plano-mestre-de-implementacao.md`):

- a definição das estratégias de branches do Git e convenções de commit;
- a decomposição fina de cada item `IAS-BL-*` em tarefas atômicas de engenharia (Pull Requests);
- o mapeamento do paralelismo seguro de desenvolvimento entre itens independentes;
- o cronograma executivo, marcos de release internos e ambiente de integração contínua.

Não foi identificada, nesta decomposição, necessidade conhecida de nova decisão de arquitetura, contrato, persistência ou segurança.

Essa conclusão foi formalmente homologada pela revisão regressiva (GATE A) e pela aprovação humana formal expressa.

---

## 24. Critérios documentais de aceite desta versão

Na homologação formal da versão `0.2.4` de `14-backlog-por-fases.md`, a revisão técnica regressiva (GATE A) e a aprovação humana formal expressa confirmaram que:

1. todas as doze fases (F00 a F11) derivam estritamente da baseline documental aprovada `00` a `13`;
2. nenhum item de escopo futuro excluído da V1 foi promovido a requisito implementável;
3. a fronteira de domínio entre o IAS e a aplicação consumidora permaneceu rigorosamente intacta;
4. o writer transacional de `AuditEvent` (taxonomia `success`, `denied`, `failure`), o core durável de idempotência e o core de rate limiting estão operacionais desde F01;
5. as primitivas de coordenação de autorização e o limite de representabilidade de token (4096 bytes JWS) estão disponíveis antes da primeira concessão em F02 (`bootstrap.initial_grant`);
6. a ordem física global de locks de `07 §11.1` está explicitada no fluxo de login em F04 e no backlog transversal;
7. todas as rotas administrativas e códigos de erro correspondem exatamente aos contratos de `08`, com envelopes de paginação normatizados (`items`, `next_cursor`);
8. os prazos de sessão em F04 refletem rigorosamente a baseline de `10 §3` (normal 30d/90d, admin 12h/7d) e fórmula `min(T + idle, absolute)`;
9. todos os literais de `event_type` correspondem exclusivamente ao catálogo fechado de `12 §9.3`;
10. os planos SEG-01 a SEG-06 refletem fielmente as especificações de `13`;
11. o limite de requisição JSON em F08 respeita os 64 KiB de `08 §33.1`, sem tecnologias ou portas inventadas em F09;
12. o documento declara expressamente que nenhum código foi implementado e nenhuma implementação foi iniciada;
13. o documento permanece subordinado a `15-plano-mestre-de-implementacao.md` para ordenação executiva fina.

---

## 25. Gate de continuidade

Estado documental consolidado deste artefato:

```text
14 v0.2.4
→ revisão regressiva técnica concluída
→ GATE A aprovado
→ aprovação humana concedida
→ documento 14 APROVADO
→ elaboração de 15-plano-mestre-de-implementacao.md LIBERADA
→ implementação do IAS ainda NÃO AUTORIZADA
```

Declaração expressa de limites:

- **Código implementado:** não.
- **Migrations executadas:** não.
- **Testes executados:** não.
- **Benchmarks executados:** não.
- **Deploy realizado:** não.
- **Implementação do IAS autorizada:** não.

A aprovação formal desta versão `0.2.4` de `14-backlog-por-fases.md` libera **exclusivamente** a elaboração de `15-plano-mestre-de-implementacao.md`.

A implementação física do produto permanece estritamente bloqueada até que o documento 15 seja elaborado, revisado, aprovado e receba autorização humana explícita para início do desenvolvimento.

---

## 26. Próximo documento

Com a conclusão da revisão técnica regressiva (GATE A) e a aprovação humana formal desta versão `0.2.4`, o próximo documento normativo da esteira documental do IAS a ser elaborado é:

```text
15-plano-mestre-de-implementacao.md
```

A elaboração deste documento está **liberada**.

O documento 15 transformará este backlog funcional em uma estratégia executiva completa de engenharia, definindo:

- decomposição atômica de tarefas e estratégia de branches do repositório;
- sequência crítica de execução e mapeamento de paralelismo seguro entre tarefas;
- ordenação fina de migrations e testes de regressão;
- marcos executivos de integração e validação contínua;
- critérios operacionais de merge e políticas de code review;
- ambientes de homologação e infraestrutura de referência;
- automação e preservação da esteira de evidências;
- procedimentos de rollback por marco;
- portão humano formal para autorização de início da codificação da V1.

Até a aprovação do documento 15 e a emissão formal desse portão humano, todo o projeto Identity and Access Server (IAS) permanece exclusivamente em fase de especificação e planejamento documental.
