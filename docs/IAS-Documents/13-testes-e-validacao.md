# 13 — Estratégia de Testes e Validação

**Projeto:** Identity and Access Server — IAS  
**Versão:** 1.0.0  
**Estado:** Aprovado  
**Data:** 2026-10-07  
**Data de aprovação documental:** 2026-10-07  
**Origem:** baseline documental aprovada `00` a `12`  
**Escopo:** especificação normativa da estratégia executável de testes, planos de ensaio críticos de concorrência e transacionalidade, validação de desempenho e carga, segurança e abuso, recuperação operacional (RTO/RPO), matrizes de rastreabilidade e critérios de evidência preservada  
**Autorização:** documento normativo de especificação; **não autoriza implementação nem declara que testes foram executados**

---

## 0. Histórico de versões

| Versão | Data | Estado | Alteração |
|---|---|---|---|
| `1.0.0` | 2026-10-07 | aprovado | Versão definitiva aprovada após revisão técnica independente e encerramento integral de todos os achados (REV1 a REV6): inclusão de `refresh_token_families` na ordem física de locks em CONC-02A (IAS-13-REV6-001) e neutralidade estrita de topologia de rede/portas em OPS-05 (IAS-13-REV6-002). Baseline de testes e validação formalmente consolidada. |
| `0.2.4-proposta` | 2026-10-07 | superada | Saneamento normativo fechado e resolução cirúrgica dos achados IAS-13-REV5-001 a REV5-008: fixação do código canônico `service_authentication_failed` em OPS-05 para credencial de serviço superada; restrição da varredura de `audit_events` em SEG-06 às colunas físicas reais de 07 (`actor_reference`, `target_reference`, `technical_origin`, `request_id`, `correlation_id`, `metadata` e `containment_evidence`); alinhamento estrito da ordem global de locks em CONC-02A e na matriz §8.2 ao invariante físico de 07 §11.1 (`authorization_coordination` id=1 adquirido antes de `accounts` para emissão humana e mutações de autorização); remoção de `ias_purge_runs_total` da associação de DR em §8.3 em favor da validação de prontidão (`/v1/health/ready`), invalidação de sessões e logs de restore; eliminação da coluna inexistente `credentials.last_used_at` na pré-população de MAU (§5.1) em favor de `sessions.last_used_at` e `audit_events.occurred_at`; delimitação canônica da auditoria em §8.2 às operações obrigatórias do catálogo de 12; distinção precisa da semântica de probe de prontidão (`/v1/health/ready` em HTTP 503) vs. recusa de conexões/tráfego funcional em OPS-05; e alinhamento terminológico de migrations reais executadas por mecanismo homologado em §3.3. |
| `0.2.3-proposta` | 2026-10-07 | superada | Saneamento e fechamento normativo final (IAS-13-REV4-001 a REV4-007): incorporação do Plano OPS-05 cobrindo os 9 cenários da matriz de reconciliação pós-restore e estados divergentes (11 §14.9 e §19); incorporação do Plano SEG-06 de verificação de não vazamento de segredos nos 5 sinks de observabilidade e logs (09 §28/§39, 12 §34); reclassificação de métricas de desempenho em Gates Canônicos normativos (metas p95 de 01) vs. Metas Diagnósticas de Engenharia e Telemetria Recomendadas (p99, erro < 0,1%, CPU <= 75%, wait <= 10ms); remoção de teto normativo de RTO de CI < 15 min em favor do RTO <= 2h e RPO <= 15min de produção; incorporação da modelagem de 20.000 MAU na pré-população e testes de carga; ajuste da taxonomia para 8 camadas; e delimitação precisa da declaração de cobertura da matriz de rastreabilidade com adição de OPS-05 e SEG-06 na tabela 8.3. |
| `0.2.2-proposta` | 2026-10-07 | superada | Saneamento normativo final dos catálogos fechados (IAS-13-REV3-001 a REV3-007): restrição da validação de anti-enumeração à superfície pública existente na V1 (`POST /v1/auth/login`); alinhamento estrito de `revocation_reason` para detecção de reúso pós-janela (`refresh_reuse_detected`) em `sessions` e `refresh_token_families`; remoção de bloco SQL inventado e razão não padronizada em OPS-02, focando nas garantias comportamentais e invalidação pré-readiness conforme 11; distinção de `HTTP 503 service_unavailable` e `HTTP 500 internal_error` sob falha em SEG-01; alinhamento dos eventos de auditoria de bootstrap (`bootstrap.execute`) e recovery (`administration.recovery`) ao catálogo fechado de 12; correção da remissão em CONC-04 para 08 §16.3; e uniformização completa de placeholders canônicos de rota (`{account_id}` e `{role_id}`). |
| `0.2.1-proposta` | 2026-10-07 | superada | Correções pontuais e saneamento cirúrgico de resíduos da auditoria independente (IAS-13-REV2-001 a REV2-006): substituição de métodos aproximados pelos endpoints canônicos de 08 (`POST /v1/admin/accounts/{account_id}/disable` e `POST /v1/admin/accounts/{account_id}/roles/assign`); unificação determinística das respostas contratuais em CONC-01B (`HTTP 401 Unauthorized`, `refresh_failed`), SEG-01 (`HTTP 429 Too Many Requests`, `rate_limited`) e CONC-03A (`HTTP 503` para falha de dependência com `service_unavailable` e `HTTP 500` para falha interna com `internal_error`); remoção de menção residual a Unicode na base da pirâmide de testes; e ajuste de remissão editorial em §8.2. |
| `0.2.0-proposta` | 2026-10-07 | superada | Incorporação integral das correções da auditoria técnica independente (IAS-13-REV-001 a IAS-13-REV-007). |
| `0.1.0-proposta` | 2026-10-07 | superada | Primeira consolidação formal e normativa da estratégia de testes, planos de ensaio críticos, validações de carga e concorrência, matrizes de rastreabilidade e critérios de aceitação de evidência para a V1 do IAS. |

---

## 1. Finalidade, autoridade e limites

### 1.1 Finalidade
Este documento especializa a baseline normativa do Identity and Access Server (IAS) para fixar a estratégia formal, completa e reproduzível de verificação e validação da V1. Ele define os planos de ensaio, procedimentos de teste, harnesses executáveis, condições de contorno, matrizes de rastreabilidade e critérios objetivos de evidência necessários para comprovar o atendimento irrestrito aos requisitos funcionais, requisitos não funcionais, garantias de concorrência, restrições criptográficas e invariantes de segurança aprovados em `00` a `12`.

### 1.2 Proibição estrita de declaração de testes executados
O projeto encontra-se formalmente em fase de especificação de baseline arquitetural e documental. O código-fonte do produto **não foi implementado**. Por conseguinte:
- Este documento **não** alega, sugere ou declara que testes foram executados, que métricas de latência ou vazão foram aferidas em tempo de execução, ou que a suíte passou em qualquer ambiente.
- Todo o conteúdo aqui redigido constitui uma **especificação normativa ex-ante** (antes da implementação). Ele prescreve *como* a implementação futura deverá ser testada, *quais* asserções devem ser verificadas, *qual* ferramental deve ser obrigatoriamente empregado e *quais* artefatos de evidência deverão ser produzidos e preservados como gate para liberação de release.

### 1.3 Precedência e autoridade normativa
A hierarquia estrita de governança fixada em `00-decisoes-canônicas.md` e ratificada em `01-requisitos-consolidados.md` é soberana:
1. `00-decisoes-canônicas.md`;
2. `01-requisitos-consolidados.md`;
3. Documentos especializados temáticos (`02` a `12`);
4. Este documento (`13-testes-e-validacao.md`);
5. Backlog por fases (`14-backlog-por-fases.md`);
6. Plano mestre de implementação (`15-plano-mestre-de-implementacao.md`).

Nenhum plano de teste, caso de ensaio ou asserção contido neste documento poderá criar exceções, alterar contratos de API (`08`), introduzir novos estados (`04`), contornar a ordem de locks (`07`), relaxar parâmetros criptográficos (`09`/`11`) ou contornar as garantias transacionais de `00`. Em qualquer hipótese de divergência, prevalecem as decisões superiores.

### 1.4 Princípio de isolamento de domínio e fronteiras de teste
O IAS é expressamente agnóstico ao domínio e projetado como instância isolada por aplicação (*single-tenant* por instância lógica, conforme `IAS-DEC-001` e `IAS-DEC-002`). A suíte de testes normatizada neste documento limita-se estritamente à fronteira do IAS:
- Nenhum conceito, entidade, regra de negócio ou dado contextual da aplicação consumidora (ex.: perfis de negócio, cadastros externos, cobrança, permissões departamentais de negócio) será admitido nos cenários de teste do IAS.
- As aplicações consumidoras e proxies reversos são tratados nos testes exclusivamente por meio de dublês de integração (*test doubles* / mock HTTP / headers injetados) que validam estritamente o cumprimento dos contratos de API (`08`), do JWKS (`08`/`10`) e dos cabeçalhos de segurança (`09`/`11`).

---

## 2. Ambiente e infraestrutura de referência

Para que os ensaios de desempenho, concorrência, carga e recuperação produzam evidências comparáveis e auditáveis, fica estabelecida a especificação da **Infraestrutura de Referência Documentada**, derivada dos parâmetros definidos em `01-requisitos-consolidados.md` (§3.5.2) e `11-provisionamento-e-configuracao.md`.

### 2.1 Hardware e dimensionamento da infraestrutura de referência
Os ensaios de carga (100 RPS sustentados, 300 RPS temporários de pico) e as medições de latência percentilar (p95) devem ser obrigatoriamente conduzidos na topologia mínima homologada:

| Componente | Especificação de Referência Mínima | Justificativa Normativa |
|---|---|---|
| **Processador (CPU)** | 4 vCPUs dedicadas (x86_64, clock base >= 2.4 GHz, arquitetura moderna com suporte AVX2) | Suporte ao custo de hashing Argon2id em concorrência sem estrangulamento prematuro de agendamento do runtime Go. |
| **Memória (RAM)** | 8 GiB de RAM com ECC ou memória estável de servidor | Alocação necessária para suportar conexões PostgreSQL, buffer pool do banco e custo de memória do Argon2id (mínimo 19 MiB por autenticação concorrente). |
| **Armazenamento (I/O)** | Armazenamento de estado sólido (NVMe SSD) com garantia mínima de 3.000 IOPS sustentados e latência de escrita <= 1 ms | Garantia de flush durável do WAL do PostgreSQL e gravação síncrona dos eventos de auditoria e contenção. |
| **Rede Interna** | Interface de rede virtual/física com latência de tráfego interno (RTT) <= 1 ms e largura de banda >= 1 Gbps | Isolamento do ensaio para garantir que a latência medida reflita estritamente o processamento do IAS e do PostgreSQL, excluindo ruído da rede pública. |
| **Sistema Operacional** | Linux x86_64 (Kernel 6.x LTS) com configurações de rede padrão de servidor de produção (`somaxconn`, `file-max` adequados). | Ambiente determinístico para runtime Go e PostgreSQL oficial. |

### 2.2 Topologia de execução dos testes
A infraestrutura de teste é segmentada em três zonas lógicas controladas:
1. **Nó de Execução do IAS:** Uma instância isolada do binário compilado em Go, executando sob a configuração de referência de produção (`11-provisionamento-e-configuracao.md`).
2. **Nó de Persistência Compartilhada (PostgreSQL 16+):** Instância dedicada do PostgreSQL oficial (PostgreSQL 16 ou superior), configurada com pool de conexões dimensionado (`max_connections = 100`), WAL ativado em modo síncrono (`fsync = on`, `synchronous_commit = on`), `shared_buffers = 2GB`, e collation determinística (UTF-8).
3. **Nó Injetor de Carga / Harness:** Máquina dedicada separada executando o harness de testes em Go / k6, conectada ao Nó do IAS pela rede local controlada (RTT <= 1 ms), garantindo que a geração de carga não dispute CPU ou memória com o servidor sob ensaio.

```
+-----------------------------------------------------------------------------------+
|                           ZONA DE REDE CONTROLADA (RTT <= 1 ms)                   |
|                                                                                   |
|  +---------------------+        HTTP/1.1 REST       +--------------------------+  |
|  |  Nó Injetor Carga   | -------------------------> |        Nó IAS (V1)       |  |
|  | (Harness Go / k6)   | <------------------------- | (4 vCPU / 8 GB / Go App) |  |
|  +---------------------+     Latência Medida Total  +--------------------------+  |
|                                                                  |                |
|                                                                  | pgxpool        |
|                                                                  | (TCP local)    |
|                                                                  v                |
|                                                     +--------------------------+  |
|                                                     |     Nó PostgreSQL 16+    |  |
|                                                     | (WAL durável / NVMe SSD) |  |
|                                                     +--------------------------+  |
+-----------------------------------------------------------------------------------+
```

### 2.3 Metodologia de calibração do Argon2id
Conforme estipulado expressamente em `00-decisoes-canônicas.md`, `01-requisitos-consolidados.md` (IAS-REQ-DEC-005 e IAS-REQ-DEC-009) e `09-seguranca-e-ameacas.md` (§15), **a segurança do hash de senha não poderá ser reduzida para atingir a meta de latência de login (p95 <= 600 ms)**.

#### 2.3.1 Pisos mínimos invioláveis
Os parâmetros de custo do algoritmo de derivação de chave de senha humana (`Argon2id`) possuem os seguintes pisos estritos definidos em `11-provisionamento-e-configuracao.md`:
- **Memória (`m`):** Mínimo absoluto de 19 MiB (`password.argon2_memory_kib = 19456`);
- **Iterações / Tempo (`t`):** Mínimo absoluto de 2 iterações (`password.argon2_iterations = 2`);
- **Paralelismo (`p`):** Mínimo absoluto de 1 thread (`password.argon2_parallelism = 1`);
- **Tamanho do Salt:** Mínimo de 16 bytes obtidos via CSPRNG independente;
- **Tamanho da Tag / Hash:** Mínimo de 32 bytes.

#### 2.3.2 Procedimento formal de calibração
Antes da condução de qualquer ensaio de carga ou validação de latência na infraestrutura de referência, o harness de calibração (`cmd/calibrate-argon2`) deverá ser executado seguindo o seguinte roteiro normativo:
1. Isolar 1 vCPU dedicada no nó sob condição térmica normal (sem *throttling*).
2. Executar ensaio amostral de 100 derivações consecutivas partindo dos pisos mínimos (`m=19456 KiB`, `t=2`, `p=1`).
3. Medir a latência estrita de CPU para uma única derivação:
   - Se o tempo médio de derivação individual em 1 vCPU isolada for menor que 150 ms, recomenda-se elevar a memória para 32 MiB ou 64 MiB (conforme recomendações do OWASP Password Storage Cheat Sheet), desde que sob concorrência de 100 RPS o consumo total de memória do nó permaneça dentro dos limites de segurança da infraestrutura de referência.
   - Se o tempo médio em concorrência se aproximar do teto de login de 600 ms, os parâmetros **não** podem ser reduzidos abaixo de `m=19456 KiB` e `t=2`. Em vez disso, a evidência de calibração deverá registrar o dimensionamento de concorrência ou escalar verticalmente os nós de execução.
4. O hash fictício (*dummy Argon2id hash*), empregado para mitigar ataques de temporização e enumeração de contas (`09-seguranca-e-ameacas.md`), deve utilizar obrigatoriamente os mesmos parâmetros exatos `m`, `t` e `p` da calibração vigente, garantindo que autenticações de contas existentes e inexistentes tenham custo de processamento indistinguível.

### 2.4 Fronteira e método de medição de latência
A medição de latência de todas as operações atenderá às seguintes regras fixadas em `01`:
1. **Escopo da Medição:** Compreende o tempo decorrido desde o recebimento do primeiro byte da requisição HTTP no IAS até o envio do último byte da resposta HTTP pelo IAS, incluindo o processamento interno, execução criptográfica, transações com o PostgreSQL e emissão de eventos duráveis de auditoria.
2. **Exclusão de Rede Externa:** Exclui deliberadamente a latência da rede pública da Internet e as filas de conexões do navegador do cliente. O harness injetor deve operar na mesma rede local de baixa latência (RTT <= 1 ms).
3. **Métrica Canônica:** Percentil 95 (`p95`) e Percentil 99 (`p99`) calculados sobre amostras contínuas de duração mínima de 15 minutos em regime estacionário, descartando o período de aquecimento (*warm-up*).

---

## 3. Tipologias de teste e ferramental técnico (Stack Go)

A estratégia de testes do IAS adota integralmente o ecossistema padrão e nativo da linguagem Go, minimizando dependências externas desnecessárias e garantindo portabilidade, reproducibilidade e integração nativa com esteiras de CI/CD.

### 3.1 Taxonomia e pirâmide de testes do IAS
A suíte é estruturada em 8 camadas complementares e mutuamente verificáveis:

```
                                  [ Carga e Desempenho ]
                                (Harness Go / k6 - 300 RPS)
                              -------------------------------
                              [ Concorrência e Transacional ]
                             (Race Detector, Goroutines, pgx)
                            -----------------------------------
                            [ Resiliência e Disaster Recovery ]
                            (Fail-Closed, RTO <= 2h, RPO <= 15m)
                          ---------------------------------------
                          [ Segurança, Abuso e Anti-Enumeração ]
                          (Fuzzing, Timing Attacks, Header Spoof)
                        -------------------------------------------
                     [ End-to-End (E2E) dos Fluxos de Identidade e Acesso ]
                       (Bootstrap, Ciclo de Vida de Sessão e Admin)
                      -----------------------------------------------
                      [ Contrato de API (OpenAPI 3.0 / kin-openapi) ]
                     (Validação estrita de Schemas e ProblemDetails)
                    ---------------------------------------------------
                    [ Integração com Banco Real (testcontainers-go) ]
                    (PostgreSQL 16+, Migrations, UUIDv7, Locks Reais)
                  -------------------------------------------------------
                  [ Unitários, Fuzzing e Propriedade (testing/testify) ]
               (Argon2id, Validação e Normalização de E-mail, CSPRNG, Serialização)
```

### 3.2 Ferramental técnico e bibliotecas aprovadas

| Tipologia / Finalidade | Ferramenta / Biblioteca | Justificativa e Regra de Uso |
|---|---|---|
| **Testes Unitários e Asserções** | Go nativo `testing` + `github.com/stretchr/testify` (`assert`, `require`) | Estruturação de testes em tabela (*table-driven tests*), asserções claras de estado e ausência de dependências proprietárias. |
| **Testes de Propriedade e Fuzzing** | Go Fuzzing nativo (`testing.F`, `go test -fuzz`) e `testing/quick` | Validação de robustez de parsing de tokens, decodificação JSON, normalização de strings e manipulação de bytes. |
| **Integração com PostgreSQL Real** | `github.com/testcontainers/testcontainers-go` com imagem oficial `postgres:16-alpine` | Execução de instâncias limpas do PostgreSQL por suíte de teste. Proibição de bancos em memória (como SQLite ou mocks de SQL) para testes de integração de persistência. |
| **Driver de Banco e Pooling** | `github.com/jackc/pgx/v5` e `pgxpool` | Driver oficial de alta performance com suporte nativo a transações, prepared statements e locks explícitos. |
| **Validação de Contrato OpenAPI** | `github.com/getkin/kin-openapi` (validador de roteamento e schema) | Validação automática e estrita de que todas as requisições e respostas HTTP dos testes E2E e integração cumprem a especificação OpenAPI 3.0 fixada no documento 08. |
| **Harness de Concorrência** | Go nativo (`sync.WaitGroup`, canais de barreira, `golang.org/x/sync/errgroup`) | Orquestração precisa de goroutines para provocar condições de corrida no instante exato da aquisição de locks e transações. |
| **Harness de Carga e Métricas** | Subcomando interno em Go (`cmd/load-test`) ou scripts reproduzíveis em `k6` | Geração de tráfego com controle estrito de RPS, relatórios detalhados de percentis (p50, p90, p95, p99), contagem de códigos de status e exportação JSON. |
| **Análise Estática e Qualidade** | `gofmt`, `go vet`, `honnef.co/go/tools/cmd/staticcheck` | Validação de código limpo, conformidade com convenções do Go e detecção de bugs estáticos. |
| **Detector de Concorrência** | Flag nativa do compilador Go `-race` (`go test -race`) | **Uso obrigatório** em todas as execuções de testes unitários, integração e concorrência na esteira de integração contínua. Zero *data races* toleradas. |

### 3.3 Regras de isolamento de estado nos testes de integração
1. Cada suíte de teste de integração que utiliza o `testcontainers-go` deve iniciar um container PostgreSQL novo e exclusivo, ou aplicar um banco de dados temporário isolado por teste (`CREATE DATABASE test_<uuid>`).
2. A inicialização de cada banco de teste deve executar as **migrations reais do projeto, executadas pelo mecanismo homologado** (conforme `07-esquema-do-banco.md` e `11-provisionamento-e-configuracao.md`), verificando a criação do singleton `authorization_coordination (id=1)` e das constraints físicas.
3. Não é permitida a reutilização de estado residual entre cenários de teste independentes; o isolamento deve ser garantido por transações com rollback ou limpeza determinística de tabelas via truncamento controlado respeitando chaves estrangeiras.

---

## 4. Planos de ensaio críticos de concorrência e transacionalidade

Esta seção normatiza os quatro planos de ensaio mais críticos do IAS, endereçando as garantias fundamentais de concorrência, consistência transacional e integridade de autorização fixadas em `00`, `04`, `05`, `07`, `09` e `10`.

### 4.1 Plano CONC-01: Corrida de rotação de refresh token (tolerância de 5s vs. reutilização)

#### 4.1.1 Base normativa e invariantes testados
Conforme `IAS-DEC-014`, `IAS-DEC-029`, `07-esquema-do-banco.md` (§6.3) e `10-sessoes-tokens-e-reauth.md` (§6.2):
- Todo refresh token é de uso único (*single-use*); sua rotação consome o membro predecessor e cria exatamente um sucessor na mesma família.
- Quando um refresh token já consumido (`consumed_at IS NOT NULL`) for reapresentado:
  - Se decorrido o intervalo `0 <= (agora - consumed_at) <= 5 segundos` (janela técnica de tolerância): o IAS deve responder `HTTP 409 Conflict` com código de erro `refresh_conflict`. O IAS **não** emite novos tokens, **não** estende a sessão, e **não** revoga a sessão ou a família apenas por esta reapresentação.
  - Se decorrido o intervalo `(agora - consumed_at) > 5 segundos`: o IAS deve tratar o evento como reutilização confirmada (*reuse detected*). O IAS deve revogar **imediatamente e na mesma transação** a família de tokens (`refresh_token_families`) e a sessão associada (`sessions`), registrar o evento de auditoria `session.refresh_reuse`, e responder estritamente com erro contratual padronizado sem emitir novos artefatos.

#### 4.1.2 Procedimento executável do ensaio CONC-01A (Dentro da janela de 5s)
1. **Configuração Inicial:** Criar uma conta ativa, emitir uma sessão válida com família de refresh token e obter o token bruto inicial $RT_1$ (com seu digest $D_1$ persistido no banco).
2. **Execução Concorrente:**
   - Instanciar duas goroutines ($G_A$ e $G_B$) sincronizadas por uma barreira (`sync.WaitGroup` ou canal).
   - $G_A$ e $G_B$ disparam simultaneamente a requisição `POST /v1/auth/refresh` apresentando o mesmo token $RT_1$ e o respectivo token CSRF vinculado.
3. **Comportamento Esperado:**
   - O lock transacional no PostgreSQL (`refresh_tokens` e `sessions`, respeitando a ordem global de 07 §11.1) garante a serialização estrita das duas requisições.
   - **Vencedora ($G_A$):** Conclui a renovação com sucesso (`HTTP 200 OK`). O predecessor $D_1$ é marcado com `consumed_at = T_1` e `replaced_by = ID(D_2)`. É gerado o sucessor $D_2$ e emitida a nova prova CSRF.
   - **Concorrente ($G_B$):** É serializada após o commit de $G_A$. Ao ser processada no instante $T_2$ (onde $0 \le T_2 - T_1 \le 5\text{s}$), o IAS detecta que o token já foi consumido dentro da janela de tolerância.
   - **Asserções Obrigatórias para $G_B$:**
     - Resposta HTTP deve ser exatamente `HTTP 409 Conflict` com cabeçalho `Content-Type: application/problem+json`;
     - O campo `code` do payload deve ser estritamente `refresh_conflict`;
     - Nenhum novo cookie `Set-Cookie` de refresh é enviado;
     - Nenhum access token é emitido;
     - A sessão e a família permanecem no estado `active` (não revogadas);
     - O evento de auditoria emitido deve refletir a recusa coordenada sem disparar revogação punitiva.

#### 4.1.3 Procedimento executável do ensaio CONC-01B (Fora da janela de 5s — Reutilização Maliciosa)
1. **Configuração Inicial:** Utilizar a sessão do ensaio anterior onde o token $RT_1$ foi consumido no instante $T_1$.
2. **Espera Temporal Controlada:** Avançar o tempo do sistema ou aguardar o tempo real $T_3$ tal que $(T_3 - T_1) > 5,5\text{ segundos}$ (em testes de integração rápidos, manipular o relógio injetado via interface de provedor temporal `clock.Clock` para avançar 6 segundos).
3. **Disparo da Reapresentação:** Disparar uma nova requisição `POST /v1/auth/refresh` apresentando o token antigo $RT_1$.
4. **Comportamento Esperado e Asserções:**
   - O IAS detecta que $(agora - consumed_at) > 5\text{s}$;
   - A resposta contratual obrigatória (conforme 08 §14.2) deve ser unívoca:
     - **Status HTTP:** `HTTP 401 Unauthorized`;
     - **Cabeçalho:** `Content-Type: application/problem+json`;
     - **Payload ProblemDetails:** `code = "refresh_failed"`.
   - Sob transação atômica única no PostgreSQL:
     - A linha da sessão correspondente em `sessions` é marcada com `revoked_at = NOW()` e `revocation_reason = 'refresh_reuse_detected'`;
     - A linha da família em `refresh_token_families` é marcada com `revoked_at = NOW()` e `revocation_reason = 'refresh_reuse_detected'`;
     - É inserido um registro durável na tabela `audit_events` com `event_type = 'session.refresh_reuse'` e `result = 'denied'`;
     - Caso ocorra falha de escrita na auditoria, a contenção é registrada em `containment_evidence` conforme `07` (§10.2).
   - Nenhuma tentativa subsequente de refresh com qualquer token dessa família (incluindo o token emitido para $G_A$) poderá ter sucesso.

---

### 4.2 Plano CONC-02: Teto de 5 sessões simultâneas e subteto de 2 sessões administrativas (desalocação FIFO)

#### 4.2.1 Base normativa e invariantes testados
Conforme `IAS-DEC-028`, `04-estados-e-transicoes.md` (§6 e §14), `07-esquema-do-banco.md` (§6.1) e `10-sessoes-tokens-e-reauth.md` (§4):
- Teto global absoluto: No máximo **5 sessões simultaneamente ativas** por conta (`category IN ('normal', 'administrative')`).
- Subteto administrativo: No máximo **2 sessões simultaneamente ativas** de categoria `administrative` por conta.
- Política de Admissão e Desalocação FIFO:
  - Se a admissão de uma nova sessão administrativa exceder o subteto de 2: revogar a **sessão administrativa ativa mais antiga** (`created_at ASC, id ASC`). Essa revogação unitária reduz simultaneamente a contagem administrativa e a contagem total.
  - Caso contrário, se a admissão de uma nova sessão exceder o teto total de 5: revogar a **sessão ativa mais antiga** do conjunto total (`created_at ASC, id ASC`).
  - A criação da nova sessão, a revogação da sessão mais antiga excedente, a revogação da família associada e a inserção da auditoria correspondente devem ocorrer em **uma única transação atômica no PostgreSQL**, sob bloqueio ordenado da conta.

#### 4.2.2 Procedimento executável do ensaio CONC-02A (Disputa Concorrente de Login Comum no Teto)
1. **Configuração Inicial:** Criar uma conta com 4 sessões ativas do tipo `normal` ($S_1, S_2, S_3, S_4$, com $created\_at(S_1) < created\_at(S_2) < \dots$).
2. **Execução Concorrente:**
   - Disparar simultaneamente 3 requisições concorrentes de login com senha (`POST /v1/auth/login`) para a mesma conta através de goroutines independentes ($L_1, L_2, L_3$).
3. **Comportamento Esperado e Asserções:**
   - Cada tentativa de login segue estritamente a ordem global física de locks fixada em `07` §11.1 para operações de emissão de tokens humanos que projetam a autoridade atual:
     1. Adquire o bloqueio exclusivo da linha singleton de coordenação em `authorization_coordination` (`id = 1`) via `SELECT id FROM authorization_coordination WHERE id = 1 FOR UPDATE`;
     2. Aplica os controles de concorrência e avaliação de abuso/idempotência aplicáveis;
     3. Adquire o bloqueio exclusivo da linha da conta correspondente na tabela `accounts` via `SELECT ... FOR UPDATE` (ordenada por UUID crescente);
     4. Bloqueia e muta as entidades dependentes aplicáveis respeitando integralmente a ordem global física de `07` §11.1, incluindo `credentials`, `sessions`, `refresh_token_families`, `refresh_tokens`, `session_csrf_states` e auditoria/evidência aplicável.
   - As 3 requisições são processadas serialmente sem ocorrência de *deadlocks* (verificado pelo PostgreSQL).
   - Ao final do processamento das 3 requisições:
     - O número total de sessões ativas (`revoked_at IS NULL AND agora < idle_expires_at AND agora < absolute_expires_at`) na tabela `sessions` para aquela conta deve ser **estritamente igual a 5** (nunca 6 ou 7).
     - As duas sessões mais antigas originais ($S_1$ e $S_2$) devem ter sido revogadas com `revocation_reason = 'session_limit_exceeded'` e `revoked_at` não nulo.
     - As famílias de refresh token associadas a $S_1$ e $S_2$ devem estar igualmente revogadas.
     - Para cada desalocação FIFO, deve existir um evento de auditoria correspondente registrado duravelmente.

#### 4.2.3 Procedimento executável do ensaio CONC-02B (Subteto Administrativo sob Concorrência)
1. **Configuração Inicial:** Criar uma conta com privilégios administrativos possuindo 2 sessões ativas do tipo `administrative` ($A_1, A_2$, onde $created\_at(A_1) < created\_at(A_2)$) e 2 sessões ativas do tipo `normal` ($N_1, N_2$). Total de sessões ativas = 4 (dentro do teto global de 5, mas no limite do subteto de 2 administrativas).
2. **Execução do Ensaio:**
   - Disparar requisição de login solicitando contexto administrativo (`POST /v1/auth/login` com declaração explícita de contexto administrativo).
3. **Comportamento Esperado e Asserções:**
   - A admissão da nova sessão administrativa $A_3$ levaria a 3 sessões administrativas, violando o subteto de 2.
   - A seleção FIFO atua exclusivamente sobre o conjunto administrativo: a sessão $A_1$ (mais antiga administrativa) deve ser revogada.
   - As sessões normais $N_1$ e $N_2$ **não** devem ser revogadas, pois o total resultante é de 4 sessões ativas (2 administrativas: $A_2, A_3$; 2 normais: $N_1, N_2$), satisfazendo simultaneamente o subteto ($\le 2$) e o teto global ($\le 5$).
   - O banco deve confirmar a atomicidade e os invariantes: contagem administrativa ativa = 2, contagem total ativa = 4.

---

### 4.3 Plano CONC-03: Atomicidade transacional local única no PostgreSQL e fail-closed

#### 4.3.1 Base normativa e invariantes testados
Conforme `IAS-DEC-053`, `IAS-DEC-054`, `IAS-DEC-055`, `06-arquitetura-e-integracoes.md` e `07-esquema-do-banco.md`:
- O PostgreSQL é o **único estado compartilhado durável** e a única fronteira de consistência da V1 do IAS.
- Toda mutação de estado (login, refresh, logout, alteração de senha, concessão de papel, desativação de conta) deve confirmar em uma **única transação atômica local**:
  1. A alteração das entidades de domínio (`accounts`, `credentials`, `sessions`, `refresh_tokens`);
  2. A atualização da versão de autorização (`authorization_version`) quando aplicável;
  3. A rotação ou revogação de tokens e provas CSRF;
  4. A inserção do evento durável de auditoria na tabela `audit_events`.
- Princípio do *Fail-Closed*: Se qualquer etapa da transação falhar (incluindo falha de integridade, violação de constraint, falha de serialização, queda de conexão ou impossibilidade de persistir a auditoria obrigatória), a transação inteira deve sofrer **ROLLBACK completo**. O IAS não pode emitir tokens, não pode alterar dados em memória e deve responder com erro de falha fechada ao cliente.

#### 4.3.2 Procedimento executável do ensaio CONC-03A (Injeção de Falha na Persistência de Auditoria e Dependências)
1. **Configuração do Teste:** Utilizar um interceptor ou proxy de banco (ou extensão de injeção de falhas no harness de teste) configurado para simular dois tipos distintos de falha:
   - **Cenário 1 (Falha Interna de Transação/Auditoria):** Injetar erro de integridade ou violação de constraint especificamente no comando `INSERT INTO audit_events`.
   - **Cenário 2 (Queda de Dependência Obrigatória):** Interromper a conectividade TCP com o PostgreSQL ou desativar o backend durante a transação.
2. **Execução:** Submeter requisições de autenticação válida `POST /v1/auth/login`.
3. **Comportamento Esperado e Asserções:**
   - Durante o fluxo de login, o verificador de senha Argon2id é validado com sucesso e os registros de `Session`, `RefreshTokenFamily` e `RefreshToken` são preparados na transação.
   - Ao ocorrer a falha injetada, o runtime do IAS aborta imediatamente a transação emitindo `ROLLBACK` total.
   - **Asserções no Banco de Dados:**
     - Nenhuma linha de `sessions` foi persistida;
     - Nenhuma linha de `refresh_tokens` foi persistida;
     - O contador de falhas ou estado de abuso deve aplicar contenção ou contingência conforme `07` §10.2;
   - **Asserções na Resposta HTTP (Taxonomia Estrita de 08):**
     - No **Cenário 1 (Falha Interna no Processamento):** O IAS responde exatamente `HTTP 500 Internal Server Error` com `code = "internal_error"` em `application/problem+json`.
     - No **Cenário 2 (Falha de Dependência Obrigatória/Queda de Conexão):** O IAS responde exatamente `HTTP 503 Service Unavailable` com `code = "service_unavailable"` em `application/problem+json`.
     - Nenhum token JWT de acesso ou cookie de refresh é retornado ao cliente em nenhum dos cenários;
     - Garantia absoluta de que nenhuma sessão "órfã" sem trilha de auditoria permaneça ativa no sistema.

#### 4.3.3 Procedimento executável do ensaio CONC-03B (Injeção de Queda Abrupta de Conexão sob Carga)
1. **Execução:** Durante a execução de requisições concorrentes de alteração de senha própria (`POST /v1/auth/password/change`), provocar o encerramento forçado de conexões ativas (`pg_terminate_backend`) no PostgreSQL no meio da transação.
2. **Comportamento Esperado e Asserções:**
   - O PostgreSQL descarta automaticamente as transações não finalizadas com rollback.
   - As sessões da conta preservam seu estado anterior, sem que ocorra a situação de "senha alterada com sessões antigas ativas" ou "sessões revogadas com senha antiga ainda válida".

---

### 4.4 Plano CONC-04: Proteção do último administrador completo sob concorrência e contenção

#### 4.4.1 Base normativa e invariantes testados
Conforme `IAS-DEC-046`, `04-estados-e-transicoes.md` (§10), `05-modelo-de-autorizacao.md` (§8), `07-esquema-do-banco.md` (§11.1) e `08-contratos-da-api.md`:
- Regra do Último Administrador Completo: Nenhuma operação administrativa ordinária (revogação de papel, desativação de conta, desassociação de capacidades essenciais) pode confirmar um estado resultante no qual o sistema fique sem pelo menos **uma conta de administrador completo ativa** (conta `active`, credencial `active`, com papel ativo e capacidades de administração plena do sistema).
- Sob concorrência de duas requisições simultâneas tentando desativar ou rebaixar os dois últimos administradores, o sistema deve garantir que no máximo uma tenha sucesso, preservando a existência de ao menos um administrador completo.
- Respostas contratuais estritas conforme os endpoints canônicos e o catálogo de erros de `08`:
  - Tentativa ordinária de desativação de conta do último administrador (`POST /v1/admin/accounts/{account_id}/disable`): **HTTP 409 Conflict** com `code = "account_state_conflict"`.
  - Tentativa de remoção de papel administrativo do último administrador (`POST /v1/admin/accounts/{account_id}/roles/remove`): **HTTP 409 Conflict** com `code = "role_state_conflict"`.
  - Tentativa de desativação de papel administrativo essencial (`POST /v1/admin/roles/{role_id}/deactivate`): **HTTP 409 Conflict** com `code = "role_state_conflict"`.
  - Tentativa de desassociação de capacidade essencial (`POST /v1/admin/roles/{role_id}/capabilities/remove`): **HTTP 409 Conflict** com `code = "role_state_conflict"`.
- Exceção de Segurança: Contenção compulsória decorrente de comprometimento de credencial confirmado prevalece sobre a proteção ordinária, sendo tratada via recuperação emergencial (`IAS-DEC-061`).

#### 4.4.2 Procedimento executável do ensaio CONC-04 (Disputa de Desativação Concorrente)
1. **Configuração Inicial:** O sistema possui exatamente duas contas de administrador completo ativas: $ADM_A$ (UUID $U_A$) e $ADM_B$ (UUID $U_B$), onde lexicograficamente $U_A < U_B$.
2. **Execução Concorrente:**
   - Instanciar duas goroutines de administradores executando as rotas canônicas de desativação de 08:
     - $G_1$ submete requisição para desativar a conta $ADM_B$: `POST /v1/admin/accounts/{account_id_B}/disable`.
     - $G_2$ submete requisição para desativar a conta $ADM_A$: `POST /v1/admin/accounts/{account_id_A}/disable`.
   - Ambas as requisições disparam simultaneamente.
3. **Comportamento Esperado e Asserções:**
   - **Ordem Estrita de Locks (07 §11.1):** Ambas as requisições administrativas devem obrigatoriamente adquirir primeiro a linha singleton de `authorization_coordination` via `SELECT id FROM authorization_coordination WHERE id = 1 FOR UPDATE`.
   - A requisição que obtiver o lock primeiro (ex.: $G_1$) executa os seguintes passos sob bloqueio:
     1. Bloqueia as contas envolvidas em ordem crescente de UUID;
     2. Avalia a contagem de administradores remanescentes caso a alteração seja aplicada;
     3. Como $ADM_A$ permanecerá ativo, a contagem de administradores resultantes é 1 (válido);
     4. Conclui a transação de desativação de $ADM_B$ com sucesso (`HTTP 204 No Content`) e libera os locks.
   - A segunda requisição ($G_2$), ao obter o lock após o commit de $G_1$:
     1. Reavalia o estado composto confirmado no banco de dados;
     2. Identifica que $ADM_B$ agora está `disabled`. A eventual desativação de $ADM_A$ deixaria o sistema com 0 administradores completos ativos;
     3. A operação é **obrigatoriamente rejeitada** com **HTTP 409 Conflict** e código contratual específico `code = "account_state_conflict"` (em conformidade estrita com 08 §16.3), proibindo a remoção do último administrador;
     4. A transação de $G_2$ sofre rollback completo, sem transição parcial;
     5. Emite evento de auditoria com `result = 'denied'` e código específico de violação do invariante.
   - **Asserção Final no Banco:**
     - Uma e apenas uma das contas é desativada. O sistema encerra o teste com exatamente um administrador completo ativo, sem deadlocks entre as transações.

---

## 5. Planos de validação de desempenho, latência e carga

Esta seção estabelece o plano formal de validação dos requisitos não funcionais de desempenho aprovados em `01-requisitos-consolidados.md` (IAS-REQ-DEC-004 e IAS-REQ-DEC-005).

### 5.1 Pré-população volumétrica do banco de dados e modelagem de 20.000 MAU
Para que o teste de carga reflita com fidelidade o comportamento do PostgreSQL em produção (incluindo tamanho de árvores de índices B-Tree, consumo de memória do buffer pool e estatísticas do query planner), o banco de teste deve ser pré-populado com os volumes canônicos dimensionados para atender ao requisito de **20.000 MAU** (Monthly Active Users) aprovado em `01-requisitos-consolidados.md` (IAS-REQ-DEC-004):

| Entidade / Tabela | Quantidade Pré-populada | Metodologia de Carga |
|---|---|---|
| `accounts` | 100.000 contas | Script gerador em Go utilizando UUIDv7 sequencial e e-mails normalizados determinísticos. Das 100.000 contas cadastradas, pelo menos 20.000 contas compõem o universo ativo representativo de 20.000 MAU com histórico de atividade recente distribuída ao longo de uma janela mensal de referência de 30 dias (atividade registrada via `sessions.last_used_at` e histórico temporal de eventos em `audit_events.occurred_at`). |
| `credentials` | 100.000 credenciais | Hashes de senha gerados com os parâmetros de produção do Argon2id calibrados. |
| `sessions` | 20.000 sessões ativas | Sessões válidas distribuídas aleatoriamente entre o universo representativo das 20.000 contas ativas (respeitando os tetos de sessão de no máximo 5 por conta). |
| `refresh_token_families` | 20.000 famílias | Uma família ativa por sessão ativa criada. |
| `refresh_tokens` | 20.000 tokens correntes | Um membro não consumido por família com digest persistido. |
| `roles` / `capabilities` | Catálogo base da V1 | Papéis sintéticos como `admin_role` e `standard_user` devidamente configurados com as respectivas capabilities. |
| `audit_events` | 100.000 registros | Histórico sintético de eventos prévios distribuídos no mês de referência para aferir impacto de consultas, planos de execução e tamanho da tabela. |

> **Nota Normativa de Fixtures de Autorização:** Os identificadores de papéis (`Role.name`) devem obedecer estritamente à gramática aprovada em 07 (`^[a-z][a-z0-9_]{0,63}$`), utilizando apenas caracteres minúsculos, dígitos e sublinhados (ex.: `admin_role`, `standard_user`, `operator_role`). Os nomes utilizados nos ensaios são **fixtures sintéticas de ensaio sem significado canônico de domínio**. Os testes devem demonstrar categoricamente que todas as autorizações e privilégios decorrem exclusivamente das **capacidades explicitamente associadas** ao papel no banco de dados (`role_capabilities`), e jamais de inferência semântica ou regras implícitas baseadas no nome do papel.

As baterias de ensaio CARGA-01 e CARGA-02 devem obrigatoriamente distribuir suas requisições concorrentes sobre o universo representativo das **20.000 contas ativas (20.000 MAU)**, garantindo que o comportamento de índices, acessos ao buffer pool e contenção transacional reproduzam com máxima fidelidade as condições reais de operação.

Após a pré-população, deve ser executado o comando de manutenção `VACUUM ANALYZE` em todas as tabelas para garantir a atualização completa das estatísticas do planejador do PostgreSQL.

### 5.2 Plano CARGA-01: Ensaio de carga sustentada (100 RPS contínuos)

#### 5.2.1 Metodologia do ensaio
- **Perfil de Tráfego:** 100 requisições por segundo (RPS) sustentadas de forma contínua durante o período mínimo de **30 minutos**.
- **Distribuição Operacional das Requisições (Mix de Carga Homologado com Rotas Válidas de 08):**
  - **50% de Renovações de Sessão (`POST /v1/auth/refresh`):** 50 RPS;
  - **20% de Autenticações Humanas com Senha (`POST /v1/auth/login`):** 20 RPS (operação intensiva em CPU devido ao Argon2id);
  - **15% de Consultas Administrativas Autorizadas de Leitura (`GET /v1/admin/accounts/{account_id}`, `GET /v1/admin/accounts/{account_id}/sessions`, `GET /v1/admin/roles`):** 15 RPS;
  - **10% de Encerramentos de Sessão (`POST /v1/auth/logout`):** 10 RPS;
  - **5% de Escritas Administrativas Autorizadas com Idempotência (`POST /v1/admin/accounts` com `Idempotency-Key`):** 5 RPS.
- **Aquecimento (*Warm-up*):** 5 minutos de rampa gradual de 0 a 100 RPS, cujas métricas são descartadas do cálculo final.

#### 5.2.2 Critérios de aceitação: Quality Gates normativos vinculantes vs. Metas diagnósticas recomendadas
Sob o regime sustentado de 100 RPS na infraestrutura de referência, os critérios de avaliação dividem-se estritamente entre os Quality Gates eliminatórios fixados por `01` e as métricas diagnósticas de engenharia:

##### 1. Quality Gates Normativos Vinculantes (Metas Canônicas de Latência p95 de 01 / IAS-REQ-DEC-005)
Estes constituem os **únicos critérios de desempenho contratuais e vinculantes** para a aprovação formal de release do IAS:

| Operação | Meta Normativa Vinculante (p95) (`01-requisitos-consolidados.md`) |
|---|---|
| **Login com senha humana** (`POST /v1/auth/login`) | $\le \mathbf{600\text{ ms}}$ |
| **Renovação de refresh token** (`POST /v1/auth/refresh`) | $\le \mathbf{250\text{ ms}}$ |
| **Logout de sessão** (`POST /v1/auth/logout`) | $\le \mathbf{250\text{ ms}}$ |
| **Consulta administrativa simples de leitura** (`GET /v1/admin/*`) | $\le \mathbf{400\text{ ms}}$ |
| **Escrita administrativa autorizada** (`POST /v1/admin/*`) | $\le \mathbf{600\text{ ms}}$ |

Qualquer violação das metas de latência p95 acima constitui reprovação imediata (*blocking gate*) do ensaio de carga.

##### 2. Metas Diagnósticas de Engenharia e Telemetria Recomendadas
As métricas a seguir são direcionadores de calibração fina, observabilidade e dimensionamento de infraestrutura, **não possuindo caráter de gate contratual eliminatório**, em estrita observância à precedência de `01`:

| Métrica Diagnóstica | Meta Recomendada de Engenharia | Finalidade Diagnóstica |
|---|---|---|
| **Latência p99 — Login humano** | $\le 900\text{ ms}$ | Avaliação de cauda sob contenção de CPU do Argon2id. |
| **Latência p99 — Refresh token** | $\le 400\text{ ms}$ | Monitoramento de latência de escrita no PostgreSQL. |
| **Latência p99 — Logout de sessão** | $\le 400\text{ ms}$ | Monitoramento de tempo de lock na tabela de sessões. |
| **Latência p99 — Consultas admin** | $\le 600\text{ ms}$ | Avaliação de planos de execução sob concorrência. |
| **Latência p99 — Escritas admin** | $\le 800\text{ ms}$ | Monitoramento de concorrência com o lock de autorização. |
| **Taxa geral de erro operacional** | $< 0,1\%$ | Excluindo respostas deliberadas de rate limit (HTTP 429). |
| **Utilização média de CPU no IAS** | $\le 75\%$ | Margem de segurança para absorção de transientes. |
| **Espera no pool de conexões DB** | `ias_db_pool_wait_seconds` p95 $\le 10\text{ ms}$ | Diagnóstico de dimensionamento do pool (`pgxpool`). |

---

### 5.3 Plano CARGA-02: Ensaio de pico temporário (300 RPS)

#### 5.3.1 Metodologia do ensaio
- **Duração do Pico:** 5 minutos a **300 requisições por segundo**, disparados imediatamente após 15 minutos de operação sustentada a 100 RPS.
- **Composição da Carga de Pico (Rotas Canônicas de 08):**
  - **60% de Renovações (`POST /v1/auth/refresh`):** 180 RPS;
  - **15% de Consultas Administrativas Autorizadas de Leitura (`GET /v1/admin/accounts/{account_id}`, `GET /v1/admin/accounts/{account_id}/sessions`):** 45 RPS;
  - **10% de Leitura Pública de JWKS (`GET /v1/jwks`):** 30 RPS;
  - **10% de Login com senha (`POST /v1/auth/login`):** 30 RPS;
  - **5% de Logout (`POST /v1/auth/logout`):** 15 RPS.
- **Objetivo do Ensaio:** Comprovar a resiliência do pool de conexões do PostgreSQL e o enfileiramento controlado do runtime do IAS sem degradação catastrófica ou falhas em cascata.

#### 5.3.2 Critérios de aceitação para pico temporário: Gates normativos vs. Metas diagnósticas

##### 1. Quality Gates Normativos Vinculantes
1. **Ausência de Crashes e Integridade do Processo:** Zero ocorrências de indisponibilidade ou reinicialização dos processos durante o pico de 300 RPS (nenhum *panic* no runtime Go, nenhum encerramento por *OOM killer* no container do IAS ou PostgreSQL).
2. **Preservação de Integridade e Fail-Closed:** Nenhuma transação parcial confirmada e nenhuma corrupção de estado durável no banco de dados.

##### 2. Metas Diagnósticas de Engenharia e Telemetria Recomendadas
1. **Degradação Suave de Tráfego:** Durante os 5 minutos de pico, a taxa de erros inesperados HTTP 5xx deve ser idealmente mantida abaixo de 1%. Sob saturação, respostas de contenção de sobrecarga controladas são preferíveis a falhas silenciosas.
2. **Retorno ao Regime Nominal:** Após a redução do tráfego para 100 RPS, recomenda-se que a latência p95 de todas as operações retorne aos patamares nominais de regime sustentado em menos de 30 segundos.

---

## 6. Planos de teste de segurança, abuso e invariantes

Esta seção especifica a validação das contramedidas de segurança formuladas em `08-contratos-da-api.md`, `09-seguranca-e-ameacas.md` e `10-sessoes-tokens-e-reauth.md`.

### 6.1 Plano SEG-01: Exaustão de força bruta, rate limiting distribuído e fail-closed

#### 6.1.1 Base normativa
Conforme `IAS-THR-001`, `07-esquema-do-banco.md` (§8.1), `09-seguranca-e-ameacas.md` (§3) e `IAS-DEC-055`:
- Controles de abuso e limites de tentativa contra força bruta em autenticação humana devem rastrear falhas tanto em memória quanto no PostgreSQL compartilhado (`rate_limit_subjects`, `rate_limit_attempts`, `login_failure_states`).
- Quando o número de falhas consecutivas para um sujeito atinge o limite configurado (ex.: 5 tentativas consecutivas inválidas), o sujeito deve ser bloqueado por tempo determinado (`blocked_until`).
- Comportamento *Fail-Closed*: Se o mecanismo de avaliação ou persistência do controle de abuso falhar (ex.: PostgreSQL retorna erro ao registrar a tentativa), a operação de autenticação **deve ser recusada**, impedindo que a indisponibilidade do banco permita bypass de força bruta.

#### 6.1.2 Procedimento executável do ensaio
1. **Ensaio de Bloqueio por Limite:**
   - Disparar 5 requisições consecutivas de login para uma conta existente com senha incorreta.
   - As 5 requisições recebem `HTTP 401 Unauthorized`. O contador em `login_failure_states` é incrementado para 5 e `blocked_until` é definido para o futuro.
   - Na 6ª tentativa, enviando a **senha correta**, o IAS deve responder unívoca e estritamente com o contrato de 08:
     - **Status HTTP:** `HTTP 429 Too Many Requests`;
     - **Cabeçalho:** `Content-Type: application/problem+json`;
     - **Payload ProblemDetails:** `code = "rate_limited"`.
   - A requisição é interrompida antes do hash Argon2id e nenhum token é emitido. O evento de auditoria `authentication.blocked` é emitido.
2. **Ensaio de Fail-Closed sob Falha de Persistência e Dependência:**
   - Avaliar dois cenários de falha na avaliação/registro dos controles de abuso:
     - **Cenário A (Falha de Dependência Obrigatória / Queda do PostgreSQL):** A requisição de login é recusada com `HTTP 503 Service Unavailable` (`code = "service_unavailable"`) em `application/problem+json`.
     - **Cenário B (Falha Interna Inesperada / Erro de I/O na Persistência de Abuso):** A requisição de login é recusada com `HTTP 500 Internal Server Error` (`code = "internal_error"`) em `application/problem+json`.
   - Em ambos os cenários, a operação falha categoricamente fechada (*fail-closed*): nenhum token de acesso ou cookie de refresh é emitido, nenhuma sessão é criada e nenhum bypass de força bruta é admitido.

---

### 6.2 Plano SEG-02: Resistência à enumeração de contas e ataques de temporização (timing attacks)

#### 6.2.1 Base normativa
Conforme `08-contratos-da-api.md` (§14), `09-seguranca-e-ameacas.md` (§15) e `IAS-DEC-019`:
- O endpoint público de autenticação da V1 (`POST /v1/auth/login`) não pode vazar a existência ou inexistência de uma conta, nem por diferença no payload da resposta, nem por variação mensurável no tempo de processamento (*timing attack*). (Nota: futuras superfícies públicas de recuperação de credencial, quando formalmente aprovadas em versões posteriores, herdarão a mesma exigência de resistência à enumeração).
- Quando um e-mail não existente é apresentado no login, o IAS deve executar obrigatoriamente um cálculo de hash Argon2id fictício (*dummy verifier*) com custo idêntico ao hash real.
- Mensagens e estruturas de erro retornadas para "conta inexistente" e "senha incorreta para conta existente" devem ser absolutamente idênticas (mesmo status `HTTP 401 Unauthorized`, mesmo ProblemDetails).

#### 6.2.2 Procedimento executável do ensaio de temporização estatística
1. **Amostragem de Ensaios:**
   - Grupo A (Conta Existente): Disparar 1.000 requisições de login para uma conta previamente cadastrada, fornecendo senha incorreta.
   - Grupo B (Conta Inexistente): Disparar 1.000 requisições de login para endereços de e-mail sintéticos que não existem no banco de dados.
   - Ambas as amostras são intercaladas aleatoriamente para neutralizar flutuações de rede ou agendamento de CPU.
2. **Análise Estatística dos Tempos de Resposta:**
   - Coletar as latências individuais de cada requisição no injetor local.
   - Aplicar teste estatístico de hipótese (ex.: Teste $t$ de Student bicaudal para duas amostras independentes ou Teste de Kolmogorov-Smirnov) sobre as distribuições de tempo dos Grupos A e B.
3. **Critério de Aceitação:**
   - A diferença entre as médias de latência de ambos os grupos deve ser menor que 15 ms ($\Delta \mu \le 15\text{ ms}$).
   - O valor $p$ do teste de hipótese não deve demonstrar correlação estatisticamente significante com a existência da conta sob ruído operacional.
   - Todos os corpos de resposta HTTP de ambos os grupos devem ser byte-a-byte idênticos (exceto pelo identificador único de rastreamento `request_id`).

---

### 6.3 Plano SEG-03: Validação estrita da serialização compacta JWS final (teto de 4096 bytes) e claims

#### 6.3.1 Base normativa
Conforme `IAS-DEC-052`, `IAS-REQ-FUN-071` e `08-contratos-da-api.md` (§32.1):
- Todo access token JWT emitido pelo IAS (seja token de usuário ou de serviço) deve ter uma **serialização compacta JWS final inteira de no máximo 4.096 bytes ASCII**:
  $$\text{len}\left(\text{base64url}(header) \,.\, \text{base64url}(payload) \,.\, \text{base64url}(signature)\right) \le 4096$$
  A medição inclui cabeçalho, claims, os dois separadores de ponto (`.`), assinatura digital e codificação final; exclui o prefixo `Bearer `, nome do header HTTP e CRLF.
- Antes do commit de qualquer alteração de autorização administrativa que possa elevar o tamanho resultante do token (ex.: atribuição de papéis ou capacidades), o IAS deve calcular a representação final pertinente de todos os tokens afetados. Se a serialização compacta final exceder 4096 bytes, a operação deve ser **rejeitada integralmente**.
- Resposta Contratual Estrita de Violação (08 §32.1 / §37):
  - **Status HTTP:** `HTTP 409 Conflict`;
  - **ProblemDetails Code:** `authorization_not_representable`;
  - **Invariante de Persistência:** Ausência total de mutação ou transição parcial no banco de dados (nenhuma associação criada em `account_roles` ou `role_capabilities`, nenhum incremento de `authorization_version`). Nunca truncar papéis, capacidades ou claims obrigatórios.

#### 6.3.2 Procedimento executável do ensaio
1. **Teste Unitário e de Fuzzing da Serialização Compacta:**
   - Gerar tokens JWT assinados sintéticos variando o volume de claims e contexto.
   - Medir o comprimento da string compacta final serializada com 4.095 bytes, 4.096 bytes e 4.097 bytes.
   - Confirmar que tokens com comprimento final de 4.096 bytes são aceitos e tokens com 4.097 bytes são estritamente recusados pelo codificador de tokens.
2. **Teste de Integração de Concessão Administrativa:**
   - Criar uma conta e atribuir papéis sucessivos até aproximar-se do orçamento de 4096 bytes.
   - Tentar atribuir um novo papel através da rota canônica (`POST /v1/admin/accounts/{account_id}/roles/assign`) cuja serialização compacta JWS resultante ultrapassaria 4096 bytes.
   - A requisição deve responder exatamente `HTTP 409 Conflict` com `code = "authorization_not_representable"`.
   - **Asserção no Banco de Dados:** Nenhuma linha é inserida em `account_roles`, o valor de `authorization_version` da conta permanece inalterado, e nenhum evento com `result = 'success'` é emitido.

---

### 6.4 Plano SEG-04: Normalização e validação sintática de e-mail

#### 6.4.1 Base normativa
Conforme `IAS-REQ-FUN-003`, `IAS-REQ-DEC-007`, `03-entidades-e-relacionamentos.md` e `09-seguranca-e-ameacas.md`:
- O e-mail é o identificador único de login na V1.
- A política canônica de normalização de e-mail do IAS é estritamente delimitada a:
  1. Remoção de espaços em branco externos (*trim*);
  2. Conversão determinística para minúsculas (*case-folding* padrão ASCII);
  3. Rejeição de formato/tamanho inválidos, caracteres de controle e espaços internos;
  4. Unicidade estrita no banco sobre a coluna `normalized_email` da tabela `accounts`;
  5. Proibição expressa de remoção de pontos, proibição de remoção de sufixos `+suffix` e proibição de qualquer regra particular de provedor específico (ex.: regras de descarte de pontos do Gmail).
- Proibição de Inovações: Não é admitida normalização adicional Unicode NFKC, transformação de punycode ou regras inventadas de detecção de homóglifos. Caracteres fora da gramática sintática aprovada são sumariamente rejeitados pela validação sintática de entrada.

#### 6.4.2 Procedimento executável do ensaio baseado em tabelas (*Table-Driven Test*)
Executar suíte de testes unitários com o conjunto exaustivo de casos limítrofes:

| Caso de Teste | Entrada Fornecida | Comportamento Esperado | Justificativa Normativa |
|---|---|---|---|
| Espaços externos | `"  usuario@exemplo.com  "` | Aceito; `normalized_email = "usuario@exemplo.com"` | Aplicação estrita de trim externo. |
| Maiúsculas mistas | `"Usuario.Teste@ExEmPlo.CoM"` | Aceito; `normalized_email = "usuario.teste@exemplo.com"` | Case-folding para minúsculas. |
| Preservação de pontos | `"usuario.sobrenome@exemplo.com"` | Aceito; `normalized_email = "usuario.sobrenome@exemplo.com"` | Proibição de descarte de pontos. |
| Preservação de sufixo `+` | `"usuario+tag@exemplo.com"` | Aceito; `normalized_email = "usuario+tag@exemplo.com"` | Proibição de descarte de subendereçamento `+`. |
| Espaços internos | `"usu ario@exemplo.com"` | Rejeitado (`HTTP 400 Bad Request`) | Violação de formato sintático. |
| Caracteres de controle | `"usuario\x00@exemplo.com"` | Rejeitado (`HTTP 400 Bad Request`) | Presença de byte ilegal/controle. |
| Sintaxe inválida | `"invalido@@exemplo.com"`, `"sem-dominio"` | Rejeitado (`HTTP 400 Bad Request`) | Erro de validação de formato. |
| Caracteres fora da gramática | Strings com caracteres ilegais | Rejeitado (`HTTP 400 Bad Request`) | Rejeição sintática pura, sem forçar punycode. |
| Unicidade normalizada | Tentar cadastrar `"User@Exemplo.com"` quando `"user@exemplo.com"` já existe | Rejeitado (`HTTP 409 Conflict`, `account_state_conflict`) | Violação da constraint `UQ(normalized_email)`. |

---

### 6.5 Plano SEG-05: Validação de proxy reverso e proteção contra spoofing de IP (`X-Forwarded-For`)

#### 6.5.1 Base normativa
Conforme `IAS-DEC-050`, `06-arquitetura-e-integracoes.md`, `09-seguranca-e-ameacas.md` e `11-provisionamento-e-configuracao.md`:
- O endereço IP do cliente registrado em auditoria e avaliado em rate limiting deve ser extraído de `X-Forwarded-For` **somente quando a requisição direta for originada de um proxy reverso confiável** (`network.trusted_proxies`).
- Se a conexão TCP direta vier de um IP não confiável, os cabeçalhos `X-Forwarded-For`, `X-Real-IP` e derivados devem ser sumariamente ignorados, adotando o IP remoto da conexão TCP como o endereço real do cliente.

#### 6.5.2 Procedimento executável do ensaio
1. **Configuração:** Configurar o IAS com `network.trusted_proxies = ["10.0.0.0/8"]`.
2. **Cenário A (Proxy Confiável):**
   - Conexão TCP originada do IP `10.0.1.5` enviando `X-Forwarded-For: 203.0.113.195`.
   - Asserção: O IP registrado em `audit_events` e avaliado no rate limiting deve ser `203.0.113.195`.
3. **Cenário B (Tentativa de Spoofing por Origem Não Confiável):**
   - Conexão TCP originada do IP `198.51.100.50` (fora da faixa confiável) enviando `X-Forwarded-For: 127.0.0.1, 10.0.0.1`.
   - Asserção: O cabeçalho é ignorado; o IP registrado na auditoria deve ser estritamente `198.51.100.50`.

---

### 6.6 Plano SEG-06: Não vazamento de material sensível em observabilidade, auditoria e erros

#### 6.6.1 Base normativa e invariantes testados
Conforme `09-seguranca-e-ameacas.md` (§28 e §39) e `12-observabilidade-auditoria-e-retencao.md` (§34):
- O IAS manipula credenciais de alta sensibilidade cujo vazamento comprometeria irrevogavelmente a segurança da identidade e a confidencialidade do sistema.
- É **terminantemente proibido** registrar, refletir, persistir ou expor segredos criptográficos ou credenciais em texto claro em qualquer canal de observabilidade, diagnóstico, erro público ou artefato de teste.
- O material sensível protegido abrange, no mínimo:
  1. Senhas humanas em texto claro fornecidas em fluxos de login (`POST /v1/auth/login`) ou alteração de senha (`POST /v1/auth/password/change`);
  2. Tokens brutos de renovação de sessão (*refresh tokens* decodificados em formato texto ou bytes brutos);
  3. Segredos de clientes de credencial de serviço (`client_secret` em texto claro);
  4. Tokens e provas de proteção CSRF (`session_csrf_states` em texto claro);
  5. Chaves secretas ou privadas do sistema (chaves de assinatura ativas/retiradas e segredos de HMAC);
  6. Conteúdo integral de cookies HTTP sensíveis de sessão.

#### 6.6.2 Metodologia de ensaio com injeção de valores sentinela
Para que a verificação de não vazamento seja determinística e passível de asserção automatizada na suíte de testes, o harness deve injetar padrões literais exclusivos e rastreáveis (*canary values* / valores sentinela) durante as baterias de ensaio funcional, autenticação, erro e contenção:
- **Senha Sentinela:** `IAS_SENTINEL_PASSWORD_9a8b7c6d5e4f3a2b`;
- **Refresh Token Sentinela:** `IAS_SENTINEL_REFRESH_1e2f3a4b5c6d7e8f`;
- **Client Secret Sentinela:** `IAS_SENTINEL_CLIENT_SECRET_f0e1d2c3b4a59687`;
- **CSRF Token Sentinela:** `IAS_SENTINEL_CSRF_TOKEN_a1b2c3d4e5f60718`;
- **Assinatura / HMAC Sentinela:** `IAS_SENTINEL_HMAC_KEY_89abcdef01234567`.

Esses literais são submetidos como entradas válidas e inválidas em todas as rotas relevantes (`/v1/auth/login`, `/v1/auth/refresh`, `/v1/auth/password/change`, `/v1/admin/*`), provocando cenários de sucesso, erro de validação (400), credenciais inválidas (401), conflito de concorrência (409), rate limiting (429) e injeção de falhas simuladas de infraestrutura (500/503).

#### 6.6.3 Varredura automatizada nos cinco sinks obrigatórios
Após a execução dos cenários de ensaio, o harness de validação executa uma varredura exaustiva automatizada pesquisando por correspondências exatas (*pattern matching* e regex) dos literais sentinela nos **5 sinks de observabilidade e saída**:

1. **Sink 1 — Logs Estruturados JSON:** Varredura completa sobre todos os logs gerados em `stdout`, `stderr` e eventuais arquivos de log emitidos pelo IAS. Validação de que os campos de log contêm apenas dados estruturados sanitizados, IDs de correlação (`request_id`), mascaramento estrito e ausência absoluta do corpo bruto sensível das requisições.
2. **Sink 2 — Traces Distribuídos (OpenTelemetry):** Inspeção de todos os spans, eventos de span, atributos e tags exportados pelo runtime para o coletor de tracing. Verificação de que atributos HTTP (`http.request.body`, `http.request.headers`) não capturam dados sensíveis e que queries SQL rastreadas utilizam parâmetros parametrizados sem intercalação de segredos em texto claro.
3. **Sink 3 — Tabela de Auditoria (`audit_events`) e Contenção:** Varredura direta em todas as colunas textuais físicas reais de `audit_events` definidas em `07` (`actor_reference`, `target_reference`, `technical_origin`, `request_id`, `correlation_id`), na coluna JSONB `metadata` e, quando aplicável, na tabela contingencial `containment_evidence`. Confirmação de que eventos como `authentication.password`, `authentication.blocked`, `session.refresh` e `administration.*` gravam apenas metadados seguros (como prefixos ou identificadores opacos de chave `key_id`, status de sucesso/falha, contadores e IDs de entidade), com ausência absoluta dos literais sentinela ou segredos em texto claro.
4. **Sink 4 — Respostas HTTP Públicas e Payloads de Erro (ProblemDetails):** Análise de todos os corpos de resposta HTTP recebidos pelo cliente nos testes (status 2xx, 4xx e 5xx). Validação estrita de que nenhuma resposta de erro pública (especialmente `HTTP 400 Bad Request`, `HTTP 401 Unauthorized`, `HTTP 422 Unprocessable Entity` ou `HTTP 500 Internal Server Error`) exponha valores sensíveis submetidos, dumps de variáveis de memória, fragmentos de consultas de banco ou stack traces de exceções.
5. **Sink 5 — Artefatos e Relatórios de CI/CD:** Varredura em todos os arquivos de saída gerados pela esteira de testes automatizada, incluindo `test-results.json`, `coverage.html`, `openapi-validation.log` e logs da suíte de execução.

#### 6.6.4 Critérios de aceitação e evidência
- **Critério Eliminatório:** Exatamente **ZERO ocorrências** dos literais sentinela ou de qualquer segredo/credencial em texto claro em todos os 5 sinks auditados.
- Qualquer detecção de segredo em texto claro em logs, traces, auditoria, erros públicos ou relatórios constitui falha de segurança gravíssima e veto absoluto de liberação de release.

---

## 7. Planos de ensaio operacional, migrations e recuperação (RTO / RPO)

Esta seção especifica a validação dos requisitos de continuidade e recuperação operacional definidos em `01-requisitos-consolidados.md` (IAS-REQ-DEC-006) e detalhados em `11-provisionamento-e-configuracao.md`.

### 7.1 Plano OPS-01: Procedimento de disaster recovery medindo RTO <= 2h e RPO <= 15min

#### 7.1.1 Metas e definições normativas
- **RTO (Recovery Time Objective):** Tempo total transcorrido desde a declaração formal do desastre até o restabelecimento completo do serviço IAS respondendo `HTTP 200` no endpoint `/v1/health/ready`. Meta: $\le \mathbf{2\text{ horas}}$.
- **RPO (Recovery Point Objective):** Quantidade máxima de dados perdidos decorrente da falha, medido pela diferença de timestamp entre a última transação confirmada antes do desastre e o ponto de restauração. Meta: $\le \mathbf{15\text{ minutos}}$.

#### 7.1.2 Procedimento executável do ensaio de recuperação
1. **Geração Contínua de Carga e Timestamp de Corte:**
   - Manter fluxo de operações sendo processado e auditado no nó do IAS.
   - Registrar o timestamp exato $T_0$ de uma transação crítica específica confirmada (ex.: alteração de status de conta).
   - Simular o arquivamento periódico de WALs do PostgreSQL a cada 5 minutos e snapshot base diário.
2. **Simulação de Desastre Catastrófico ($T_D$):**
   - No instante $T_D = T_0 + 10\text{ minutos}$, provocar a destruição forçada do container/instância do PostgreSQL (exclusão abrupta do volume de dados).
3. **Cronômetro de Recuperação (Medição de RTO):**
   - Iniciar cronômetro oficial de RTO.
   - Executar os procedimentos de automação documentados em `11`: provisionar nova instância PostgreSQL, restaurar último backup base físico, e aplicar os arquivos de WAL arquivados até o ponto de corte mais recente disponível ($T_{restore}$).
   - Iniciar o processo do IAS e aguardar o readiness check `/v1/health/ready`.
   - Parar o cronômetro de RTO e registrar o tempo total decorrido.
4. **Verificação de Perda de Dados (Medição de RPO):**
   - Calcular a diferença $\Delta T = T_D - T_{restore}$.
   - Verificar a presença da transação confirmada em $T_0$.
5. **Critérios de Aceitação:**
   - O tempo total medido de RTO deve satisfazer normativamente o teto de produção: $\mathbf{\text{RTO} \le 2\text{ horas}}$, conforme IAS-REQ-DEC-006.
   - O $\Delta T$ de perda de dados deve ser comprovadamente $\le \mathbf{15\text{ minutos}}$ ($\mathbf{\text{RPO} \le 15\text{ min}}$).
   - Execuções do procedimento em pipelines automatizadas de CI/CD utilizam volumes de teste sintéticos e reduzidos estritamente para validação funcional dos scripts de automação e orquestração, não constituindo aferição formal do RTO de produção nem impondo metas de tempo subordinadas à esteira de integração.

---

### 7.2 Plano OPS-02: Restore conservador com invalidação de sessões

#### 7.2.1 Base normativa
Conforme `01-requisitos-consolidados.md` (IAS-REQ-DEC-006) e `11-provisionamento-e-configuracao.md`:
- Uma restauração de backup **não pode reativar silenciosamente sessões ou credenciais que haviam sido revogadas** entre o momento do backup e o momento da restauração.
- Caso a preservação segura e durável do estado de revogação não possa ser provada matematicamente no processo de restauração (ex.: ausência de WALs integrais que cubram todo o intervalo), o procedimento conservador obrigatório deve **invalidar em massa todas as sessões ativas pré-existentes**.

#### 7.2.2 Procedimento executável do ensaio
1. **Configuração e Ponto de Restauração:**
   - Criar uma sessão de usuário ativa e, em seguida, revogá-la formalmente no instante $T_{rev}$.
   - Simular cenário de desastre e restauração a partir de um snapshot gerado antes de $T_{rev}$, sob a condição de contorno em que a integridade e continuidade temporal das revogações pós-snapshot não possam ser comprovadas matematicamente via WALs integrais.
2. **Execução do Procedimento Conservador Pós-Restauração:**
   - Executar o procedimento operacional conservador documentado em `11`, assegurando que:
     - Nenhuma sessão ou família de refresh token restaurada do snapshot permaneça ativa ou utilizável no sistema;
     - Antes da transição positiva de prontidão operacional no endpoint `/v1/health/ready`, todas as sessões anteriores sejam invalidadas ou descartadas através dos estados e mecanismos operacionais previstos em `07`, `08`, `10` e `11`.
3. **Asserções de Comportamento e Segurança:**
   - Qualquer tentativa subsequente de requisição `POST /v1/auth/refresh` apresentando tokens restaurados desse estado deve ser categoricamente recusada (`HTTP 401 Unauthorized` com `code = "refresh_failed"`), compelindo todos os usuários a uma nova autenticação primária com credencial humana;
   - Nenhuma sessão prévia é ressuscitada e o estado de prontidão operacional só é atingido após a conclusão integral da invalidação conservadora.

---

### 7.3 Plano OPS-03: Idempotência de migrations e segurança de evolução

#### 7.3.1 Procedimento executável do ensaio
1. **Execução Sequencial Limpa:** Aplicar todas as migrations DDL a partir do zero em um banco vazio via ferramenta de migration homologada. Verificar criação estrita de tabelas, índices e constraints de `07`.
2. **Ensaio de Idempotência (Reexecução):**
   - Executar novamente a rotina completa de migration sobre o banco já atualizado.
   - O comando deve retornar sucesso imediato sem erros de compilação SQL, sem duplicação de constraints ou índices, e sem alterar o conteúdo de dados existentes.
3. **Verificação do Singleton de Coordenação:**
   - A linha `authorization_coordination (id = 1)` deve continuar existindo como linha única. Nenhuma migration pode recriar ou deletar essa linha durante atualizações normais.

---

### 7.4 Plano OPS-04: Repetição segura de bootstrap e recuperação administrativa emergencial

#### 7.4.1 Procedimento executável do ensaio
1. **Bootstrap Inicial:** Executar o procedimento de bootstrap em banco limpo conforme `11-provisionamento-e-configuracao.md`. O primeiro administrador é criado com status `active` e credencial válida.
2. **Repetição Proibida de Bootstrap:**
   - Tentar executar o comando de bootstrap novamente na presença de administradores já cadastrados.
   - O comando deve abortar com erro explícito de recusa, sem alterar a senha do administrador existente e sem criar administradores adicionais em duplicidade.
3. **Recuperação Administrativa Emergencial (`IAS-DEC-061`):**
   - Simular cenário onde o único administrador teve sua senha perdida ou comprometida.
   - Executar o procedimento de emergência homologado de `11` (via comando dedicado com credenciais locais do PostgreSQL).
   - O procedimento gera nova credencial para a conta administrativa, revoga compulsoriamente todas as suas sessões ativas pré-existentes, incrementa `authorization_version`, registra o evento durável de auditoria (`administration.recovery`) e preserva a proibição de reativação de contas em status `disabled`.

---

### 7.5 Plano OPS-05: Matriz de reconciliação pós-restore e estados divergentes

#### 7.5.1 Base normativa e cenários de divergência
Conforme `11-provisionamento-e-configuracao.md` (§14.9 e §19) e `IAS-REQ-DEC-006`:
- Em procedimentos de recuperação de desastres (DR) ou restauração de contingência, a reinicialização do sistema a partir de um snapshot do PostgreSQL pode introduzir divergências temporais e de estado entre os dados persistidos no banco e as entidades externas (chaves em cofres de segredos KMS/Vault, credenciais distribuídas, sessões de usuários ativas em clientes e alterações de esquema DDL).
- O IAS deve garantir comportamento estritamente previsível, determinístico e **fail-closed** para cada um dos cenários de estados divergentes possíveis, proibindo a reativação de privilégios revogados, o uso de chaves comprometidas ou a inicialização com esquemas corrompidos.

#### 7.5.2 Os nove cenários mandatórios da matriz de reconciliação

A suíte de ensaios de recuperação deve validar exaustivamente os seguintes 9 cenários prescritos em `11`:

| # | Cenário de Divergência | Condição Injetada no Ensaio | Comportamento Esperado e Invariantes | Asserção de Verificação e Resposta HTTP |
|---|---|---|---|---|
| **1** | **Restore dentro do RPO** | Snapshot restaurado com replay completo e sequencial de WALs até o timestamp de corte $T_{restore}$. | Procedimento de replay atinge o ponto nominal sem quebras; integridade transacional preservada. | IAS inicializa normalmente; o probe de prontidão `/v1/health/ready` transita para `HTTP 200 OK`. Fluxos de autenticação operam normalmente. |
| **2** | **Backup parcialmente indisponível / corrompido** | Arquivo de snapshot ou segmentos de WAL corrompidos, truncados ou com checksums inválidos. | Comportamento *fail-closed*. O procedimento de restauração aborta imediatamente; recusa categórica de inicialização parcial. | O probe de prontidão `/v1/health/ready` permanece em `HTTP 503 Service Unavailable` com log fatal de integridade; operações funcionais permanecem indisponíveis e falham fechadas conforme o contrato aplicável. |
| **3** | **PostgreSQL restaurado mais antigo que segredo externo vigente** | Banco restaurado em $T_{antigo}$, enquanto o cofre de segredos externo (Vault/KMS) rotacionou credenciais de infraestrutura/chaves para versão $V_{nova}$. | Incompatibilidade de versão de segredo ou falha de descriptografia. O IAS não pode operar com credenciais inconsistentes. | O probe `/v1/health/ready` permanece em `HTTP 503 Service Unavailable` até alinhamento manual/procedimental homologado; o IAS recusa tráfego para os fluxos dependentes do segredo divergente com resposta de erro conforme contrato ou aborto fail-closed. |
| **4** | **Segredo externo mais antigo que PostgreSQL restaurado** | Banco restaurado contém registros e referências a chaves de assinatura ativas (`SigningKey`) mais recentes que as chaves disponíveis no cofre externo. | Ausência do material de chave privada correspondente no cofre de segredos. O IAS não pode assinar novos artefatos. | Bloqueio compulsório de emissão de novos tokens; o probe `/v1/health/ready` permanece em `HTTP 503 Service Unavailable` para operações de assinatura. Chamadas funcionais dependentes de emissão (`POST /v1/auth/login`, `POST /v1/auth/refresh`) são recusadas por indisponibilidade de chave criptográfica. Emite log de auditoria operacional de segredo ausente. |
| **5** | **SigningKey comprometida/retirada pós-snapshot** | Chave criptográfica marcada como `retired` ou comprometida após o snapshot, mas constando como `active` no banco restaurado. | Proibição absoluta de revivescência de chave comprometida. O procedimento de reconciliação pré-readiness deve compulsoriamente atualizar o status da chave no banco. | Se a reconciliação não for concluída, o IAS falha fechado mantendo o probe `/v1/health/ready` em `HTTP 503 Service Unavailable` e recusa tráfego funcional. Após reconciliação concluída, a chave permanece inativa e tokens assinados por ela são rejeitados na validação. |
| **6** | **ServiceCredential rotacionada pós-snapshot** | Credencial de serviço cuja chave secreta foi rotacionada após o snapshot; o banco antigo conteria a credencial anterior como válida. | Prevalência estrita do estado de corte (*cutover*). Credenciais superadas não podem voltar a autenticar chamadas de serviço. | Procedimento operacional de cutover invalida segredos superados; requisições de serviço com a credencial antiga recebem estritamente `HTTP 401 Unauthorized` com `code = "service_authentication_failed"`. |
| **7** | **Sessão revogada pós-snapshot** | Usuário realizou logout ou revogação formal de sessão após o snapshot e os WALs contínuos não cobrem o intervalo de revogação. | Aplicação compulsória do procedimento conservador (Plano OPS-02): impossibilidade de garantir que sessões não revogadas permaneçam válidas. | Invalidação conservadora em massa de todas as sessões anteriores; tentativas de refresh com tokens antigos recebem `HTTP 401 Unauthorized` (`refresh_failed`). |
| **8** | **Migration DDL executada entre backup e restore** | O snapshot restaurado reflete a versão de esquema $N-1$, mas o binário do IAS em execução requer o esquema na versão $N$ (ou estado de migração *dirty*). | Incompatibilidade estrutural de tabelas, índices ou constraints. O IAS recusa operar sobre esquema desatualizado. | O runtime do IAS detecta inconsistência de esquema na inicialização, mantendo o probe `/v1/health/ready` em `HTTP 503 Service Unavailable`; operações funcionais permanecem indisponíveis e falham fechadas até a regularização do esquema. |
| **9** | **Falha / Crash durante procedimento de reconciliação** | Interrupção forçada (SIGKILL, falha de rede ou crash de processo) injetada durante a execução do comando/script de reconciliação pós-restore. | Estado de reconciliação incompleto. O IAS deve permanecer em quarentena operacional até o sucesso integral da reconciliação. | O probe `/v1/health/ready` permanece ininterruptamente em `HTTP 503 Service Unavailable`; operações funcionais permanecem indisponíveis e falham fechadas até que a reconciliação seja reiniciada e finalizada com sucesso. |

---

## 8. Matriz de rastreabilidade e cobertura cruzada

Esta matriz estabelece o mapeamento bidirecional e a rastreabilidade dos requisitos, casos de uso, tabelas, endpoints, ameaças, procedimentos e eventos explicitamente verificados e cobertos pelos planos de teste deste documento.

### 8.1 Mapeamento com Requisitos Consolidados (`01`) e Casos de Uso (`02`)

| Requisito / Caso de Uso | Título / Descrição | Planos de Teste Associados (13) | Tipo de Verificação |
|---|---|---|---|
| **IAS-REQ-DEC-004** / `01` | Metas de volume e rendimento (100 RPS / 300 RPS e 20.000 MAU) | Plano CARGA-01, Plano CARGA-02, §5.1 | Carga / Estresse |
| **IAS-REQ-DEC-005** / `01` | Metas de latência (Login $\le$ 600ms, Refresh $\le$ 250ms) | Plano CARGA-01, §2.3 (Argon2id) | Latência p95 / Profiling |
| **IAS-REQ-DEC-006** / `01` | Disponibilidade, RTO $\le$ 2h, RPO $\le$ 15m, Restore | Plano OPS-01, Plano OPS-02, Plano OPS-05 | Disaster Recovery |
| **IAS-REQ-DEC-007** / `01` | E-mail como identificador e normalização | Plano SEG-04 | Unitário / Propriedade |
| **IAS-REQ-DEC-014** / `01` | Rotação e uso único de refresh tokens | Plano CONC-01A, Plano CONC-01B | Concorrência / Race Detector |
| **IAS-REQ-DEC-016** / `01` | Teto de 5 sessões (subteto 2 admin) e FIFO | Plano CONC-02A, Plano CONC-02B | Concorrência / Transacional |
| **IAS-REQ-FUN-001** a **005** | Autenticação humana e emissão de tokens | Plano CONC-01, Plano SEG-02 | E2E / Integração |
| **IAS-REQ-FUN-046** / `01` | Proteção do último administrador completo | Plano CONC-04 | Concorrência / Locks |
| **IAS-REQ-FUN-071** / `01` | Teto de 4096 bytes da serialização JWS compacta | Plano SEG-03 | Unitário / Integração |
| **IAS-UC-AUTH-001** / `02` | Login com senha humana | Plano CARGA-01, Plano SEG-02 | E2E / Carga |
| **IAS-UC-AUTH-002** / `02` | Renovação via refresh token | Plano CONC-01A, Plano CONC-01B | Concorrência / E2E |
| **IAS-UC-AUTH-003** / `02` | Logout explícito | Plano CARGA-01, Plano CONC-03 | E2E / Transacional |
| **IAS-UC-SEC-001** / `02` | Contenção de reapresentação de refresh token | Plano CONC-01B | Concorrência / Segurança |
| **IAS-UC-SEC-002** / `02` | Mitigação de força bruta e credential stuffing | Plano SEG-01 | Segurança / Fail-Closed |
| **IAS-UC-OPS-001** / `02` | Bootstrap do sistema | Plano OPS-03, Plano OPS-04 | Operacional / Idempotência |
| **IAS-UC-OPS-002** / `02` | Recuperação administrativa emergencial | Plano OPS-04 | Operacional / Segurança |
| **IAS-UC-OPS-003** / `02` | Backup e restauração conservadora | Plano OPS-01, Plano OPS-02, Plano OPS-05 | Resiliência / Banco |

---

### 8.2 Mapeamento com Esquema do Banco (`07`) e Contratos de API (`08`)

| Tabela / Constraint (`07`) | Rota de Contrato (`08`) | Planos de Teste Associados (13) | Asserção Crítica Verificada |
|---|---|---|---|
| `accounts.UQ(normalized_email)` | `POST /v1/admin/accounts` | Plano SEG-04 | Rejeição estrita de e-mails duplicados após normalização. |
| `credentials.CHECK(type='password')` | `POST /v1/auth/login` | Plano CONC-03, Plano SEG-02 | Integridade de credenciais e fail-closed no login. |
| `authorization_coordination (id=1)` | Mutações do grafo de autorização (`POST /v1/admin/roles`, `POST /v1/admin/roles/{role_id}/deactivate`, `POST /v1/admin/accounts/{account_id}/roles/assign`, `POST /v1/admin/accounts/{account_id}/roles/remove`) e emissão de tokens humanos (`POST /v1/auth/login`, `POST /v1/auth/refresh`) | Plano CONC-02A, Plano CONC-04 | Serialização estrita de mutações no grafo de autorização e de emissão que projeta autoridade atual no token humano, seguindo a ordem global física de locks de `07` §11.1 (`id=1` adquirido antes de `accounts`). |
| `sessions.CHECK(category IN (...))` | `POST /v1/auth/login` | Plano CONC-02A, Plano CONC-02B | Invariante de tetos (5 total, 2 admin) e integridade temporal. |
| `refresh_tokens.UQ(digest)` | `POST /v1/auth/refresh` | Plano CONC-01A, Plano CONC-01B | Unicidade de digest e atomicidade de `consumed_at`. |
| `session_csrf_states` | `POST /v1/auth/refresh` | Plano CONC-01A | Rotação atômica da prova CSRF junto com a sessão. |
| `rate_limit_attempts` | `POST /v1/auth/login` | Plano SEG-01 | Registro de tentativas e bloqueio por força bruta. |
| `audit_events` (Append-Only) | Operações cuja auditoria é obrigatória conforme catálogo fechado de `12` (excluindo leituras públicas e endpoints de probe como health ordinário e JWKS) | Plano CONC-03A, Plano SEG-06 | Rollback atômico da operação caso a gravação do evento durável de auditoria obrigatório falhe no mesmo efeito transacional; garantia de não vazamento de segredos em metadados. |
| Schema OpenAPI 3.0 integral | Todas as rotas `/v1/*` | §3.2 (kin-openapi) | Validação automática de contratos, headers e ProblemDetails. |

---

### 8.3 Mapeamento com Ameaças (`09`), Operação (`11`) e Observabilidade (`12`)

| Ameaça (`09`) / Operação (`11`) | Evento de Auditoria / Métrica (`12`) | Planos de Teste Associados (13) |
|---|---|---|
| **IAS-THR-001** (Força Bruta / Stuffing) | `authentication.blocked`, `ias_rate_limit_decisions_total` | Plano SEG-01 |
| **IAS-THR-002** (Roubo de Refresh Token) | `session.refresh_reuse`, `ias_refresh_attempts_total` | Plano CONC-01B |
| **IAS-THR-005** (Enumeração de Contas) | `authentication.password` (denied indistinguível) | Plano SEG-02 |
| **IAS-THR-008** (Spoofing de Proxy / IP) | `technical_origin` em `audit_events` | Plano SEG-05 |
| **IAS-THR-012** (Payload Bombing em Tokens) | `authorization_not_representable` (HTTP 409) | Plano SEG-03 |
| **Não vazamento de segredos** (`09` §28/§39, `12` §34) | Ausência de valores sentinela em logs, traces, auditoria e erros | Plano SEG-06 |
| **Bootstrap e Recovery** (`11`) | `bootstrap.execute`, `administration.recovery` | Plano OPS-04 |
| **Migrations e DDL** (`11`) | Log estruturado de migration e readiness | Plano OPS-03 |
| **Backup e Restore Conservador** (`11`) | Verificação de prontidão em `/v1/health/ready`, invalidação compulsória de sessões e logs de restore | Plano OPS-01, Plano OPS-02 |
| **Reconciliação e Estados Divergentes** (`11` §14.9, §19) | Readiness negativa (`HTTP 503`), fail-closed e consistência de chaves | Plano OPS-05 |

---

## 9. Critérios de aceite para liberação de release e evidência preservada

Nenhum artefato compilado ou imagem de contêiner do IAS será promovido para homologação de release ou produção sem o cumprimento integral e documentado dos seguintes **Quality Gates**:

### 9.1 Quality Gates obrigatórios para liberação
1. **Gate QG-01: Análise Estática e Compilação Limpa**
   - Execução de `gofmt -s -l .` sem nenhuma divergência de formatação;
   - Execução de `go vet ./...` com zero avisos ou erros;
   - Execução de `staticcheck ./...` com zero achados.
2. **Gate QG-02: Execução com Detector de Concorrência (Race Detector)**
   - Execução completa da suíte de testes unitários, integração e concorrência com a flag `-race`:
     ```bash
     go test -race -v -timeout 30m ./...
     ```
   - **Critério:** Exatamente **ZERO data races reportadas** pelo compilador Go. Qualquer ocorrência de data race constitui falha impeditiva (*blocker*).
3. **Gate QG-03: Cobertura de Código Mínima Homologada**
   - **Média Global do Projeto:** Cobertura de linhas $\ge \mathbf{85\%}$;
   - **Caminhos Funcionais Críticos da Baseline:** Cobertura de linhas de $\mathbf{100\%}$ nos seguintes caminhos de responsabilidade:
     - 100% de cobertura nos caminhos críticos de emissão, rotação e revogação de sessões e refresh tokens;
     - 100% de cobertura no hashing e verificação criptográfica com pisos do Argon2id;
     - 100% de cobertura na atomicidade transacional e rollback no driver PostgreSQL;
     - 100% de cobertura nas invariantes de coordenação e preservação do último administrador;
     - 100% de cobertura na avaliação determinística e falha fechada (*fail-closed*) de rate limiting e proteção contra abuso.
4. **Gate QG-04: Conformidade Estrita com OpenAPI 3.0**
   - 100% das requisições e respostas emitidas durante a execução dos testes E2E devem ser interceptadas e validadas contra o schema OpenAPI por meio do validador `kin-openapi`. Nenhuma divergência de campo, tipo ou formato é tolerada.
5. **Gate QG-05: Relatório de Desempenho e Carga Homologado**
   - Apresentação do relatório formal dos ensaios CARGA-01 (100 RPS por 30 minutos sobre o universo representativo de 20.000 MAU) e CARGA-02 (300 RPS) executados na infraestrutura de referência, comprovando o cumprimento integral das metas normativas vinculantes de latência percentilar ($p95$) aprovadas em `01-requisitos-consolidados.md` (Login $\le 600$ms, Refresh $\le 250$ms, Logout $\le 250$ms, Leitura admin $\le 400$ms, Escrita admin $\le 600$ms).

### 9.2 Formato e retenção dos artefatos de evidência
Para fins de conformidade e auditoria independente, a execução dos testes em esteira de CI/CD deve gerar e arquivar os seguintes artefatos padronizados:
- `test-results.json`: Relatório de execução de todos os testes em formato JSON padronizado do Go (`go test -json`);
- `coverage.html` e `coverage.out`: Relatório detalhado de cobertura por linha e pacote;
- `race-report.txt`: Log completo da execução com `-race` comprovando ausência de violações de memória concorrente;
- `openapi-validation.log`: Registro de asserção estrita dos contratos HTTP;
- `load-test-summary.json`: Sumário executivo da execução de carga gerado pelo harness (k6 / subcomando Go), contendo:
  - Percentis de latência ($p50, p90, p95, p99$);
  - Taxa efetiva de requisições por segundo (RPS) durante o período sustentado;
  - Contagem agregada de códigos de resposta HTTP (2xx, 4xx, 5xx);
  - Estatísticas de utilização de CPU e memória do nó do IAS e do PostgreSQL.

---

## 10. Dependências posteriores e Gate de aprovação

### 10.1 Posicionamento no ciclo documental
Com a elaboração deste documento, a baseline técnica do IAS atinge a cobertura normativa de testes exigida antes do detalhamento das fases executivas:
- O documento `14-backlog-por-fases.md` utilizará este plano para decompor as entregas de implementação em fases atômicas acompanhadas de seus respectivos critérios de teste.
- O documento `15-plano-mestre-de-implementacao.md` ordenará as dependências de engenharia, marcos de validação e portões de liberação final.

### 10.2 Gate formal de aprovação documental

```text
00-12 baseline aprovada
→ elaboração documental de 13-testes-e-validacao.md (v0.1.0 a v0.2.4-proposta)
→ revisão técnica independente e fechamento de REV1 a REV6 concluídos
→ aprovação humana definitiva concedida — v1.0.0
→ gate documental de 13: CONCLUÍDO E APROVADO
→ liberação documental para elaboração de 14-backlog-por-fases.md: AUTORIZADA
→ implementação do produto: NÃO AUTORIZADA
```
