# Identity and Access Server — IAS

## 09 — Segurança e ameaças

**Status do documento:** Aprovado  
**Versão:** `1.2.0-proposta`  
**Data:** 2026-09-25  
**Data de aprovação histórica anterior:** 2026-09-24  
**Documento anterior:** 08 v0.2.1 é a baseline aprovada histórica; 08 v0.4.1-proposta integra o pacote final sujeito ao mesmo gate  
**Base parcial preservada:** `09-seguranca-e-ameacas.md`, v0.1.1-parcial; parcela antecipada de rate limiting aprovada expressamente  
**Base preparatória imediata:** `rodada-de-decisoes-09.md`, v0.1.3, aprovada em 2026-09-24  
**Documento seguinte liberado para elaboração documental:** `10-sessoes-tokens-e-reauth.md`  
**Escopo:** modelo de ameaças e controles técnicos de segurança da V1, incluindo fronteiras de confiança, proteção contra abuso, segurança web, proteção de segredos e chaves, validação criptográfica, resistência a enumeração, hardening de entrada, idempotência segura, autenticação de serviço, falhas seguras e riscos residuais

**Registro da aprovação coordenada — 2026-09-25:** aprovado o conteúdo integral desta versão na baseline 01–10, sem alteração técnica. O identificador de versão revisado, inclusive o sufixo `-proposta`, é preservado para rastreabilidade e não indica o estado atual. Menções à proposta, à revisão ou à aprovação pendente nos registros anteriores documentam o ciclo encerrado; o estado vigente é **Aprovado**, conforme `10` §14.4. A aprovação abrange as especializações técnicas revisadas, sem reclassificá-las retroativamente como decisões humanas da rodada preparatória.

**Pacote final de sincronização — 2026-09-25:** Q01 foi incorporada em 01–09; Q07 em 08; CSRF e digest de refresh em 07/09. TTL de serviço e `expires_in` preservados. Esta versão está **Aprovada** por autorização expressa do responsável pelo projeto em 2026-09-25, após conclusão da revisão técnica independente com aprovação recomendada, conforme informado pelo responsável. A aprovação humana coordenada de 01–10 estabelece sua vigência documental conjunta; implementação não autorizada. Versões e evidências em `10` §§14.4–14.7.

**Registro histórico de REV-10-009/010 (2026-09-24; não descreve o pacote atual):** `1.1.0-proposta` é proposta, não aprovada. A versão anterior `1.0.0` e seus registros de aprovação permanecem históricos; não aprovam esta revisão. A sincronização de TTL de serviço está escrita no pacote 01 v2.4.0-proposta, 02 v2.2.0-proposta, 04 v2.2.0-proposta, 06 v1.2.0-proposta, 08 v0.3.0-proposta, 09 v1.1.0-proposta e 10 v0.3.0-proposta, subordinada a `00` v4.3.0, à consolidação proposta em `01` e a 10-Q02 humana. O fluxo obrigatório é: correção documental do pacote → revisão técnica do pacote completo → aprovação humana coordenada das versões alteradas → vigência conjunta. Até esse gate, as alterações não são baseline aprovada. Ver `10` §§14.4–14.6. As demais integrações de Q01, Q07, refresh e CSRF não são executadas nesta revisão; não há autorização de implementação.

### Histórico de versões

| Versão | Data | Registro |
|---|---|---|
| `1.2.0-proposta` | 2026-09-25 | IAS-REV-GLOBAL-001–005: CSRF com dois digests, Q01 e construção especializada proposta de digest de refresh. Proposta sujeita a nova revisão global e aprovação humana coordenada; sem autorização de implementação. |
| `1.1.0-proposta` | 2026-09-24 | REV-10-009: sincronização de §20.3 e do risco residual com TTL de serviço configurável de 1 a 10 min, padrão 5; efeitos de 09-QH-001 preservados. Proposta sujeita a revisão e aprovação humana coordenada; aprovação anterior não transferida. |
| `1.0.0` | 2026-09-24 | Correção editorial de REV-09-004 no gate e aprovação humana expressa do documento integral após conferência final. Revisão técnica independente de 0.2.1-proposta concluída: REV-09-001 a REV-09-003 resolvidos, sem regressões materiais. REV-09-004 encerrado; sem nova decisão, sincronização de 00/01/07/08 ou reabertura da rodada v0.1.3. Aprovação exclusivamente documental; gate liberado para elaboração de 10, sem autorizar implementação, testes, migrations, deploy ou prontidão produtiva. |
| `0.2.1-proposta` | 2026-09-24 | Correções de REV-09-001, REV-09-002 e REV-09-003: explicitação da baseline aprovada de senha, rastreabilidade da enumeração de ServiceClient e definição da representação persistida da prova CSRF. Preservados os demais conteúdos e o estado de proposta, sujeito a nova revisão técnica independente e aprovação humana específica. |
| `0.2.0-proposta` | 2026-09-24 | Primeira versão integral do documento 09. Incorpora sem reabrir a parcela de rate limiting aprovada em `0.1.1-parcial`, integra a rodada preparatória v0.1.3 aprovada e formaliza o modelo de ameaças e os controles especializados da V1. Documento ainda sujeito a revisão técnica independente e aprovação humana específica. |
| `0.1.1-parcial` | 2026-09-22 | Registro da aprovação humana expressa da escolha especializada de janela móvel exata, das semânticas da parcela antecipada e da exceção limitada de sequência; restante de 09 ainda não elaborado. |
| `0.1.0-parcial` | 2026-09-22 | Exceção limitada à sequência 07 → 08 → 09: proposta inicial da escolha de algoritmo de rate limiting. |

---

## 1. Finalidade

Este documento define o modelo de ameaças e os controles técnicos de segurança da V1 do Identity and Access Server — IAS.

Seu objetivo é transformar as decisões canônicas, requisitos aprovados, casos de uso, entidades, estados, modelo de autorização, arquitetura, esquema físico, contrato HTTP e rodada especializada de segurança em uma especificação de segurança verificável, sem alterar silenciosamente comportamento, contrato, arquitetura ou responsabilidades já aprovados.

Este documento estabelece:

- ativos de segurança e propriedades a preservar;
- fronteiras de confiança;
- agentes e capacidades adversariais relevantes;
- ameaças da V1 e suas precondições;
- controles preventivos e detectivos;
- comportamento de falha;
- regras de proteção criptográfica para valores especializados do 09;
- semântica especializada de rate limiting já aprovada;
- tratamento de origem técnica e proxies confiáveis;
- controles de CSRF, CORS e `Origin` dentro do contrato já aprovado;
- resistência a enumeração;
- hardening de JWT, JWKS, requests, headers e parsing;
- proteção de `ServiceCredential`, fingerprints de idempotência e chaves de assinatura;
- limites de responsabilidade deste documento;
- riscos residuais e dependências dos documentos 10–13;
- critérios documentais de aceite e gate de continuidade.

Este documento **não** declara implementação, validação criptográfica executada, teste de segurança, benchmark, migration executada, deploy ou prontidão produtiva.

---

## 2. Autoridade, hierarquia e fontes

A interpretação segue a precedência vigente:

```text
00-decisoes-canônicas.md
→ 01-requisitos-consolidados.md
→ documento especializado pertinente
→ backlog
→ plano mestre
→ README
→ documento-base histórico
```

Foram consideradas as seguintes fontes na elaboração histórica de v1.0.0 (as versões atuais do pacote final estão inventariadas em 10 §14.5):

- documento-base histórico `IAS-arquitetura-proposta.md`;
- `00-decisoes-canônicas.md`, v4.3.0;
- `01-requisitos-consolidados.md`, v2.3.0;
- `02-casos-de-uso-e-atores.md`, v2.1.1;
- `03-entidades-e-relacionamentos.md`, v2.1.1;
- `04-estados-e-transicoes.md`, v2.1.1;
- `05-modelo-de-autorizacao.md`, v1.2.0;
- `06-arquitetura-e-integracoes.md`, v1.1.1;
- `07-esquema-do-banco.md`, v0.2.5, aprovado definitivamente;
- `08-contratos-da-api.md`, v0.2.1, aprovado documentalmente;
- `09-seguranca-e-ameacas.md`, v0.1.1-parcial, exclusivamente para a parcela antecipada já aprovada;
- `rodada-de-decisoes-09.md`, v0.1.3, aprovada em 2026-09-24.

A rodada v0.1.3 é a fonte especializada imediata desta elaboração. Suas recomendações técnicas aprovadas como base do 09 são incorporadas aqui como especificação especializada, sem promoção automática para `00` ou `01`.

Se uma revisão demonstrar que qualquer regra deste documento altera decisão canônica, requisito aprovado, contrato público, arquitetura ou comportamento transversal, a sincronização normativa correspondente deverá ocorrer antes de tratar a alteração como vigente.

---

## 3. Estado atual e aprovação histórica

**Estado atual:** **Aprovado** em 2026-09-25 na baseline documental coordenada 01–10; vigência conjunta conforme `10` §14.4. Os registros de aprovações anteriores permanecem históricos; implementação não autorizada.

### Registro histórico de v1.0.0

Esta é a **primeira versão integral aprovada documentalmente** de `09-seguranca-e-ameacas.md`.

A aprovação anterior de `0.1.1-parcial` permanece preservada para a parcela de rate limiting nela registrada. A aprovação desta versão abrange o documento 09 integral. Esta versão:

- preserva aquela decisão especializada;
- incorpora seus invariantes sem reabrir a escolha do algoritmo;
- adiciona o restante do modelo de ameaças e dos controles especializados;
- registra a revisão técnica independente de `0.2.1-proposta` concluída, com `REV-09-001` a `REV-09-003` resolvidos e sem regressões materiais;
- encerra `REV-09-004` mediante correção exclusivamente editorial do gate e conferência final;
- registra a aprovação humana expressa do documento 09 integral em 2026-09-24.

A existência de uma regra neste documento não significa que ela já foi implementada ou testada.

---

## 4. Fronteira de responsabilidade preservada

O modelo de segurança não altera a fronteira funcional do produto.

### 4.1 Responsabilidade do IAS

O IAS protege e controla:

```text
identidade mínima
credenciais
autenticação
sessões
renovação
papéis
capacidades
autorização estrutural
segurança genérica
auditoria genérica
autenticação de serviço
material público de validação
```

### 4.2 Responsabilidade da aplicação consumidora

A aplicação consumidora continua responsável por:

```text
perfil de domínio
propriedade de recursos
matrículas
pagamentos
assinaturas
reservas
pedidos
disponibilidade
direitos adquiridos
estados de negócio
autorização contextual
```

### 4.3 Composição da autorização

A decisão final continua sendo:

```text
sessão válida
AND conta habilitada
AND capacidade presente
AND política genérica satisfeita
AND regra de domínio satisfeita
```

Este documento não autoriza o IAS a armazenar ou decidir regras contextuais do domínio.

---

## 5. Escopo de segurança da V1

### 5.1 Controles estabelecidos aqui

Este documento detalha:

- resistência a força bruta, credential stuffing e abuso distribuído;
- semântica e segurança do rate limiting;
- origem técnica, IP efetivo e trusted proxies;
- resistência a spoofing de headers encaminhados;
- propriedades criptográficas de chaves protegidas de abuso;
- propriedades criptográficas de fingerprint de idempotência;
- propriedades criptográficas de `ServiceCredential`;
- propriedades criptográficas da prova CSRF;
- CORS, `Origin` e CSRF como controles cumulativos;
- enumeração e diferenças observáveis evitáveis;
- hardening de requests, JSON, headers, JWT e JWKS;
- validação de tokens e `alg`/`kid`;
- ameaças do ciclo de `SigningKey` já aprovado;
- segurança de tokens de serviço e efeito especializado da inativação do cliente;
- proteção contra vazamento em logs, auditoria, traces, erros e idempotência;
- SQL injection e limites de construção dinâmica;
- comportamento seguro sob falhas de PostgreSQL, segredos e assinatura;
- configuração insegura que tente reduzir baselines obrigatórias;
- riscos residuais e evidências futuras.

### 5.2 Conteúdo reservado

Permanecem reservados:

| Documento | Detalhamento reservado |
|---|---|
| `10-sessoes-tokens-e-reauth.md` | ciclo de vida detalhado de sessão, refresh, concorrência, reuse técnico e entrega/recuperação de artefatos; Q01 incorporada em §18 e lifecycle CSRF sincronizado em §§16.4–16.5; revisão/aprovação coordenada pendentes |
| `11-provisionamento-e-configuracao.md` | formato final de configuração, trusted proxies, segredos, cofre, permissões, comandos de rotação, ativação, rollback, backup/restore operacional e recuperação do último administrador |
| `12-observabilidade-auditoria-e-retencao.md` | catálogo/schema de auditoria, retenção, reconciliação, métricas, traces, alertas e acesso operacional |
| `13-testes-e-validacao.md` | fuzzing, carga, concorrência, testes de spoofing, enumeração, cripto, falhas, restore e evidência executável |
| `14`/`15` | backlog, critérios de release e plano de implementação |

### 5.3 Proibições de antecipação

Este documento não deverá:

- criar endpoint não aprovado em 08;
- criar scope concreto sem caso de uso e integração aprovados;
- criar estado novo de conta, sessão, serviço ou chave;
- alterar o ciclo de `SigningKey` já aprovado;
- mudar o schema físico de 07 por conveniência;
- alterar contratos HTTP de 08;
- criar política de lifecycle CSRF diferente das decisões 10-Q14/Q15/Q16, sincronizadas em §§16.4–16.5;
- definir produto/cofre concreto de segredos;
- declarar controles testados sem evidência de 13;
- introduzir MFA, SSO, introspecção pública ou reautenticação na V1.

---

## 6. Objetivos e propriedades de segurança

Para a V1, os controles deverão preservar, conforme aplicável:

### 6.1 Confidencialidade

- senha em claro não é persistida;
- refresh token em claro não é persistido;
- `client_secret` em claro não é persistido;
- chave privada de assinatura não reside no PostgreSQL nem no repositório;
- cookies, tokens completos, segredos e verificadores não aparecem em logs ou auditoria;
- e-mail normalizado e IP não aparecem em claro nas tabelas de rate limiting;
- dados de domínio não são incorporados por conveniência ao IAS.

### 6.2 Integridade

- alterações administrativas respeitam autoridade corrente;
- tokens aceitos respeitam assinatura, algoritmo, `kid`, emissor, audiência, tempo e claims obrigatórios;
- rate limiting não pode ser contornado por estado local divergente entre réplicas;
- idempotência não pode equivaler requests semanticamente diferentes;
- estado revogado não pode ser ressuscitado por fallback local;
- restore não deve reativar silenciosamente sessões ou credenciais revogadas quando a preservação não puder ser demonstrada.

### 6.3 Disponibilidade segura

- indisponibilidade não autoriza relaxar controles obrigatórios;
- quando um controle obrigatório não puder ser avaliado ou persistido com segurança, a operação dependente falha fechada;
- incapacidade persistente de cumprir dependências obrigatórias torna readiness negativa;
- liveness não deve depender de todas as dependências externas;
- mecanismos de proteção não assumem que volume hostil arbitrário é seguro apenas por possuir índices ou HMAC.

### 6.4 Não ampliação de privilégio

- claims não substituem o estado atual nos endpoints administrativos do IAS;
- sessão normal não executa administração;
- token de serviço não concede administração humana;
- scope de serviço não implica capacidade humana `ias.*`;
- nomes de papel não criam bypass;
- chaves de capacidade da aplicação são tratadas como identificadores estruturais, não regras de domínio.

### 6.5 Auditabilidade

Eventos obrigatórios devem permanecer duráveis conforme as decisões aprovadas, sem inserir material secreto. A especificação completa de eventos e retenção pertence a 12.

---

## 7. Ativos protegidos

| Ativo | Propriedade principal | Fonte de verdade / materialização |
|---|---|---|
| Conta e estados | integridade, disponibilidade | PostgreSQL |
| Verificador de senha | confidencialidade, integridade | PostgreSQL, com pepper externo se configurado |
| Sessão e família de refresh | integridade, revogabilidade | PostgreSQL |
| Refresh token em claro | confidencialidade, uso único | somente trânsito/cliente; digest no PostgreSQL |
| Papéis/capacidades/vínculos | integridade, não ampliação | PostgreSQL |
| `authorization_version` | integridade | PostgreSQL |
| `ServiceClient` | integridade, aptidão corrente | PostgreSQL |
| `ServiceCredential` | confidencialidade, substituição | digest no PostgreSQL; segredo somente na entrega/uso necessário |
| Signing key privada | confidencialidade, autenticidade | mecanismo externo de segredos |
| Signing key pública/JWKS | integridade, autenticidade | projeção autorizada dos metadados/material público |
| Rate limiting e bloqueios | integridade, disponibilidade | PostgreSQL |
| Prova CSRF | confidencialidade, vínculo com sessão | valor no cliente; digest SHA-256 no PostgreSQL conforme §16.4 |
| Registro idempotente | integridade, confidencialidade do request | PostgreSQL |
| Auditoria obrigatória | integridade, disponibilidade | PostgreSQL |
| Configuração não secreta | integridade, previsibilidade | mecanismo de configuração da instância |
| Segredos operacionais/HMAC | confidencialidade, separação de finalidade | mecanismo externo de segredos |

---

## 8. Fronteiras de confiança

### 8.1 Navegador e frontend

O navegador é ambiente não confiável. O frontend pode manter access token humano somente em memória conforme a baseline aprovada. Nenhum valor fornecido pelo cliente é autoridade por si só.

Riscos principais:

- XSS com acesso ao token em memória;
- CSRF contra operações autenticadas por cookie;
- adulteração de headers e payloads;
- replay de requests;
- exposição de credenciais por extensão, malware ou ambiente comprometido.

### 8.2 Rede externa

Dados de rede recebidos de origem externa são não confiáveis, incluindo `Forwarded`, `X-Forwarded-For` e equivalentes.

### 8.3 Proxy ou balanceador

O proxy somente integra a fronteira confiável quando a instância o configura explicitamente. A confiança não deriva da presença de um header.

### 8.4 IAS

Réplicas do IAS pertencem à fronteira operacional da instância, mas não podem usar estado autoritativo local para sessão, autorização, rate limiting, idempotência ou auditoria obrigatória.

### 8.5 PostgreSQL

É o único mecanismo obrigatório de estado compartilhado da V1. Sua indisponibilidade ou incapacidade de preservar os invariantes pode tornar operações indisponíveis, mas não autoriza fallback inseguro.

### 8.6 Mecanismo de segredos

Armazena material secreto externo ao banco. Falha, inconsistência ou indisponibilidade deve ser tratada de acordo com a necessidade do fluxo e com readiness.

### 8.7 Aplicação consumidora

É uma integração separada. Valida tokens localmente nas operações comuns e permanece autoridade exclusiva sobre regras contextuais de domínio.

### 8.8 Operador

O operador possui responsabilidades operacionais, mas isso não cria bypass implícito nas APIs humanas administrativas.

---

## 9. Modelo adversarial

Este documento considera adversários que podem:

- controlar clientes HTTP externos;
- enviar payloads arbitrários dentro ou fora do contrato;
- repetir requests e tokens obtidos;
- distribuir tentativas entre IPs e contas;
- forjar headers não autenticados;
- explorar diferenças de status, body, tempo e volume;
- provocar concorrência e condições de corrida;
- explorar configuração incorreta exposta ao tráfego externo;
- tentar exaurir CPU, memória, pool de conexões ou armazenamento;
- obter um refresh token, access token ou segredo de serviço válido por vazamento externo;
- tentar induzir uso de algoritmo, `kid` ou chave inesperados;
- tentar injetar SQL por dados de entrada;
- explorar registros, logs, traces ou erros para extrair material sensível.

Este documento **não** presume capacidade do adversário de quebrar primitivas criptográficas modernas corretamente implementadas nem substitui o modelo operacional de comprometimento de host, banco ou cofre, que requer procedimentos de 11–13.

---

## 10. Matriz executiva de ameaças

| ID | Ameaça | Ativo / fronteira | Controle principal | Falha segura / risco residual | Evidência futura |
|---|---|---|---|---|---|
| `IAS-THR-001` | brute force / credential stuffing | autenticação humana | rate limiting + bloqueio por falhas + Argon2id + enumeração resistente | falha fechada se controle obrigatório não puder ser avaliado; ataques distribuídos continuam risco residual | 13 |
| `IAS-THR-002` | enumeração de conta e de `ServiceClient` | login/admin e autenticação de serviço; cliente HTTP externo observa respostas a identificadores candidatos | controles de §14: resposta uniforme, trabalho compatível, minimização de metadados; serviço inexistente e segredo inválido usam `service_authentication_failed` (§14.3; contrato de 08 preservado) | diferenças inevitáveis devem ser medidas, inclusive na autenticação de serviço | 13 (§39) |
| `IAS-THR-003` | bypass de quota entre réplicas | rate limiting | PostgreSQL compartilhado, locks e janela móvel exata | sem fallback local | 13 |
| `IAS-THR-004` | spoofing de IP | proxy/rede | trusted proxies explícitos + parsing da cadeia + canonicalização | origem não avaliável falha fechada quando necessária | 13 |
| `IAS-THR-005` | abuso de cardinalidade de sujeitos | rate limiting | digests protegidos, limpeza e limites operacionais | volume global hostil continua risco de capacidade | 11–13 |
| `IAS-THR-006` | CSRF | navegador/IAs | `Origin` permitido + prova CSRF vinculada à sessão | não substitui autenticação nem corrige XSS | 10/13 |
| `IAS-THR-007` | CORS/origem incorreta | navegador/HTTP | allowlist exata, same-site, `Origin` obrigatório | configuração incorreta deve falhar segura | 11/13 |
| `IAS-THR-008` | XSS roubar access token em memória | frontend | token não persistido; minimização de exposição | XSS permanece risco da aplicação/frontend; CSRF não o resolve | aplicação consumidora / 13 quando aplicável |
| `IAS-THR-009` | replay/roubo de refresh token | sessão | digest, uso único, família, detecção de reutilização | semântica detalhada de concorrência em 10 | 10/13 |
| `IAS-THR-010` | replay/roubo de service token | serviço | JWT curto, assinatura/claims, scopes exatos | validador local pode aceitar até `exp`; política QH-001 para futuro endpoint IAS | 13 |
| `IAS-THR-011` | exposição de `client_secret` | integração | CSPRNG 256 bits, HMAC dedicado, não logar | contenção exige substituir/inativar | 11/13 |
| `IAS-THR-012` | exposição de signing key | mecanismo de segredos | chave privada externa, ciclo aprovado, retirada emergencial | impacto até retirada e expiração conforme política | 11/13 |
| `IAS-THR-013` | `alg` confusion | JWT | allowlist positiva `ES256` e validação estrita | rejeitar algoritmo inesperado | 13 |
| `IAS-THR-014` | abuso de `kid` / JWKS | JWT/JWKS | `kid` tratado como identificador, JWKS autorizado, refresh controlado | `kid` desconhecido não escolhe arquivo/URL arbitrário | 13 |
| `IAS-THR-015` | JWKS adulterado/desatualizado | consumidor | HTTPS, cache controlado, atualização por `kid`, material aprovado | tokens podem falhar durante rotação se consumidor violar contrato | integração/13 |
| `IAS-THR-016` | conflito de idempotência | escrita admin | chave + fingerprint HMAC canônico + estado durável | mesma chave/request diferente é conflito | 13 |
| `IAS-THR-017` | fingerprint revelar segredo | idempotência | HMAC keyed, representação canônica sem body bruto persistido | chave comprometida amplia exposição | 11/13 |
| `IAS-THR-018` | vazamento por logs/auditoria/traces | observabilidade | minimização e proibição de segredos/tokens/digests | catálogo completo em 12 | 12/13 |
| `IAS-THR-019` | SQL injection | persistência | SQL parametrizado `pgx`, identificadores não derivados de entrada | queries dinâmicas futuras exigem revisão | 13 |
| `IAS-THR-020` | mass assignment | API | schemas estritos e campos desconhecidos rejeitados | evolução aditiva só em response | 13 |
| `IAS-THR-021` | payload/header/JWT oversized | HTTP | limites de 08 + leitura/parsing limitados | saturação pode tornar readiness negativa se persistente | 13 |
| `IAS-THR-022` | race entre revogação e emissão | estado | transação/locks e estado corrente conforme 05–07 | token já emitido pode sobreviver até exp quando previsto | 10/13 |
| `IAS-THR-023` | falha antes/depois de commit | efeitos compostos | commit autoritativo + idempotência/semântica aprovada | perda de resposta não desfaz commit | 08/10/13 |
| `IAS-THR-024` | PostgreSQL indisponível | estado compartilhado | falha fechada + readiness | indisponibilidade do IAS | 11–13 |
| `IAS-THR-025` | segredo/chave indisponível | emissão/autenticação | readiness e falha do fluxo dependente | operações não dependentes podem ter comportamento distinto conforme arquitetura | 11–13 |
| `IAS-THR-026` | restore ressuscitar revogação | persistência | restore conservador e invalidação quando preservação não demonstrável | procedimento detalhado posterior | 11/13 |
| `IAS-THR-027` | abuso de JWKS/health públicos | superfícies públicas | resposta minimizada, limites HTTP e ausência de segredo | DoS volumétrico externo exige infraestrutura adicional | 11–13 |
| `IAS-THR-028` | configuração reduzir baseline | configuração | validação de configuração e pisos/tetos aprovados | configuração inválida impede prontidão/ativação aplicável | 11/13 |
| `IAS-THR-029` | divergência Go/PostgreSQL na normalização | identidade | função autoritativa única + unicidade sobre valor normalizado | deve ser demonstrada antes de validar migration inicial | 13 |

A matriz é índice de ameaça. As seções seguintes definem os controles especializados com maior precisão.

---

## 11. Rate limiting e proteção distribuída

Esta seção incorpora a parcela já aprovada em `09` v0.1.1-parcial. A escolha do algoritmo não é reaberta nesta versão.

### 11.1 Algoritmo aprovado

A V1 usa **registro de ocorrências em janela móvel exata**.

Para largura `W` e instante autoritativo `T`, a janela é:

```text
(T - W, T]
```

A ocorrência exatamente em `T - W` já saiu da janela; uma ocorrência em `T` pertence à janela.

Os limites mínimos vigentes permanecem:

```text
Login por conta normalizada: 5 tentativas em 15 minutos
Login por IP: 100 tentativas em 15 minutos
Renovação por sessão: 30 tentativas por minuto
Operações administrativas por conta: 60 por minuto
```

O controle de dez falhas consecutivas de login e bloqueio temporário permanece separado da quota por intervalo.

### 11.2 Unidade contada

- login que alcança o controle produz tentativa pela conta normalizada e pelo IP quando admitido em ambas as dimensões;
- conta inexistente utiliza a mesma normalização e uma chave protegida, sem revelar existência;
- renovação identificável produz tentativa pela sessão correspondente;
- operação administrativa autenticada produz tentativa pela conta administrativa solicitante, mesmo que uma guarda posterior recuse a operação;
- requisição sem identificador seguro para a dimensão não fabrica chave para expor existência.

### 11.3 Admissão multidimensional

Quando múltiplas dimensões se aplicarem à mesma requisição:

1. calcular os pares de dimensão/sujeito;
2. ordenar os pares pela ordem binária estável aprovada no protocolo físico;
3. bloquear os sujeitos correspondentes;
4. obter `T` do PostgreSQL após os locks;
5. avaliar todos os tetos;
6. inserir ocorrências somente se **todas** as dimensões admitirem.

Se qualquer dimensão já estiver saturada, a requisição é recusada e **nenhuma** das outras dimensões consome quota nessa decisão.

Uma recusa posterior por credencial, bloqueio, capacidade, autoridade ou outra guarda não desfaz as ocorrências já admitidas.

### 11.4 Instante autoritativo

O instante da decisão é obtido por `clock_timestamp()` no PostgreSQL depois dos locks relevantes.

Não usar:

- relógio local de réplica como autoridade;
- instante de abertura da transação após espera por lock;
- fallback de tempo local quando o tempo autoritativo não puder ser avaliado.

Se a transação se alongar, tempo e guardas temporais relevantes devem ser reavaliados conforme a baseline física de 07.

### 11.5 Recusas e persistência

- excesso de limite é recusado sem inserir ocorrência em outras dimensões da mesma decisão conjunta;
- tentativa admitida consome quota mesmo quando falha depois;
- falha de autenticação pode confirmar contagem, falhas/bloqueio e auditoria sem criar sessão;
- rollback geral não pode apagar efeitos obrigatórios de uma tentativa recusada;
- falha para avaliar ou persistir controle obrigatório produz falha fechada.

### 11.6 Estado compartilhado

O estado autoritativo reside no PostgreSQL. Réplicas não mantêm contadores autoritativos locais.

A cardinalidade por sujeito dentro da janela é limitada pelos tetos quando a admissão é serializada, mas a cardinalidade global de sujeitos hostis não é limitada por essa propriedade.

Portanto:

- não existe garantia de segurança para volume arbitrário de sujeitos;
- índices e HMAC não substituem planejamento de capacidade;
- limpeza não pode remover estado ainda necessário;
- saturação que impeça avaliação segura resulta em recusa e, enquanto persistente, readiness negativa.

### 11.7 Coordenação concorrente

O protocolo preserva o modelo de `READ COMMITTED` com locks explícitos definido em 07:

- pares `(dimension, subject_digest)` seguem ordem estável;
- sujeito ausente é criado sem abortar a transação por conflito e então bloqueado;
- não criar todos os pares antes de bloqueá-los;
- `LoginFailureState`, quando aplicável, é coordenado na ordem aprovada;
- limpeza usa o mesmo lock do sujeito;
- deadlock/erro transitório pode reiniciar a transação inteira com nova avaliação;
- não repetir automaticamente depois de commit ambíguo por inferência.

### 11.8 Chave protegida do sujeito

`subject_digest` deverá ser derivado com **HMAC-SHA-256** usando material secreto exclusivo desta finalidade.

Regras:

- não reutilizar signing key;
- não reutilizar pepper de senha;
- não reutilizar chave de `ServiceCredential`;
- não reutilizar chave de fingerprint de idempotência;
- incluir domínio/finalidade e dimensão na entrada autenticada;
- normalizar o sujeito antes da derivação;
- registrar versão lógica quando a coexistência de chaves for necessária;
- rotação não pode zerar quotas ou bloqueios ativos;
- durante coexistência, sujeitos ainda relevantes sob chave anterior continuam avaliáveis;
- se essa continuidade não puder ser preservada, o controle falha fechado;
- e-mail normalizado e IP em claro não são armazenados nas tabelas de limite.

Custódia e rotação operacional da chave pertencem a 11.

---

## 12. IP efetivo, trusted proxies e spoofing

### 12.1 Regra basal

Sem política explícita de proxy confiável:

```text
ignorar Forwarded / X-Forwarded-For / equivalente
usar o endereço observado na conexão
```

Headers encaminhados recebidos diretamente de origem externa não possuem autoridade.

### 12.2 Decisão especializada `09-QH-002`

Foi aprovada a **lista explícita de proxies confiáveis**.

Quando:

- o peer imediato pertence à lista confiável; e
- o formato de header aceito está configurado;

então a cadeia será interpretada a partir do peer conhecido em direção à origem, avançando pelos elementos confiáveis e tomando o **primeiro elemento não confiável** como origem efetiva.

### 12.3 Regras de parsing

- o formato de header aceito é configuração explícita;
- não combinar automaticamente `Forwarded` e `X-Forwarded-For` conflitantes;
- cadeia necessária ausente, malformada ou ambígua torna a origem não avaliável;
- quando o controle depende da origem, origem não avaliável implica falha fechada;
- a lista de proxies confiáveis não é derivada de input do request;
- topologia concreta e mecanismo de recarga pertencem a 11.

### 12.4 Canonicalização

Antes da derivação da chave de IP:

- remover porta da identidade do endereço;
- canonicalizar IPv4;
- canonicalizar IPv6 de forma determinística;
- tratar IPv4 representado em IPv6 de modo determinístico para não criar quotas paralelas;
- rejeitar representação inválida ou ambígua quando o IP for necessário ao controle.

Testes com múltiplos proxies, spoofing e equivalência IPv4/IPv6 pertencem a 13.

---

## 13. Bloqueio por falhas consecutivas

O controle de falhas consecutivas é separado do rate limiting por janela.

Baseline aprovada:

- após 10 falhas consecutivas por conta, novas tentativas válidas são bloqueadas por 15 minutos;
- autenticação válida pode zerar o contador segundo a semântica aprovada;
- término seguro da janela aplica o reset previsto pelas fontes;
- bloqueio não se torna novo valor de `account_status`;
- conta inexistente não cria estado que revele sua inexistência/existência por comparação externa;
- bloqueio, excesso e recuperação são auditáveis sem expor o identificador em claro nos registros de limite.

A coordenação física permanece conforme 07 e a semântica de sessão/token relacionada permanece em 10 quando aplicável.

---

## 14. Resistência a enumeração

### 14.1 Autenticação humana

Respostas públicas não devem distinguir, além do contrato aprovado:

```text
conta inexistente
credencial incorreta
estado interno não revelável
```

O caminho de conta inexistente deverá executar trabalho de verificação compatível com a política de resistência a enumeração, sem criar uma conta ou estado persistente fictício.

Diferenças evitáveis de:

- status;
- body;
- headers;
- tamanho;
- timing;
- efeitos laterais observáveis

devem ser reduzidas.

Não se declara igualdade temporal perfeita; testes estatísticos/observacionais pertencem a 13.

### 14.2 Administração

Operações administrativas verificam a capacidade da operação antes de procurar ou revelar o alvo, conforme o modelo de autorização aprovado. Usuário não autorizado não recebe confirmação da existência do alvo.

### 14.3 Serviço

Este controle cobre a enumeração de `ServiceClient` em `IAS-THR-002`.

- `ServiceClient` inexistente e segredo inválido usam o mesmo `service_authentication_failed` aprovado em 08;
- audiência ou scope inválido/não autorizado permanece consolidado em `service_authorization_denied`;
- logs, rate limiting e auditoria não revelam `client_secret` nem digest.

---

## 15. Senhas humanas

Este documento preserva a política aprovada:

- Argon2id;
- parâmetros iniciais mínimos de `19 MiB` de memória, `2` iterações e paralelismo `1`;
- salt aleatório exclusivo;
- pepper opcional somente fora do banco;
- mínimo de 15 caracteres;
- máximo aceito de pelo menos 64 caracteres;
- suporte a espaços e Unicode;
- ausência de composição obrigatória;
- bloqueio de senhas comuns/comprometidas por lista local versionada;
- ausência de expiração periódica sem evidência de comprometimento;
- rehash oportunista quando parâmetros estiverem defasados;
- hashes/verificadores anteriores não são preservados.

Regras de segurança:

- senha em claro existe somente pelo tempo estritamente necessário ao request;
- senha nunca entra em log, auditoria, trace, idempotência ou mensagem de erro;
- rejeitar payload inválido antes de trabalho criptográfico caro quando possível sem criar oracle de enumeração;
- não reduzir custo Argon2id para atingir meta de latência;
- pepper, se habilitado, é material separado de todas as demais finalidades.

Calibração e evidência pertencem a 13; custódia do pepper pertence a 11.

---

## 16. Segurança web: CORS, Origin e CSRF

### 16.1 Baseline de topologia

A V1 opera em contexto web same-site conforme o contrato aprovado. Não há baseline `SameSite=None` para implantação cross-site.

Cookies de renovação permanecem:

- `HttpOnly`;
- `Secure`;
- host-only;
- `SameSite=Lax`;
- com `Path` restrito ao contrato de 08.

### 16.2 CORS

CORS usa allowlist exata de origens permitidas.

É proibido:

- origem curinga com credenciais;
- ecoar origem arbitrária sem validação;
- tratar CORS como mecanismo de autenticação;
- usar ausência de erro CORS como prova de origem legítima no servidor.

### 16.3 Origin

Nos fluxos definidos em 08:

- `Origin` deve estar presente;
- deve corresponder exatamente à allowlist da instância;
- ausência ou divergência é rejeitada;
- `Referer` é sinal complementar, não substituto.

### 16.4 Prova CSRF

A prova CSRF deverá:

- ser opaca;
- ser gerada por CSPRNG;
- possuir no mínimo 256 bits de entropia;
- ser entregue fora do cookie;
- ser vinculada à `Session`;
- não ser aceita entre sessões distintas;
- ter somente os digests SHA-256 da corrente e, quando presente, da antecessora imediata persistidos no estado compartilhado, conforme a construção abaixo; valores em claro não são persistidos;
- ter seus digests comparados em tempo constante apropriada;
- tornar-se inutilizável quando a sessão expira ou é revogada.

A representação protegida será `SHA-256(prova)`, sem truncamento, calculada sobre os bytes da prova opaca gerada por CSPRNG com pelo menos 256 bits de entropia. Os 32 bytes do resultado são representados em `session_csrf_states.proof_digest` (`bytea NOT NULL`) para a corrente e, quando houver antecessora imediata, em `previous_proof_digest` (`bytea NULL`), com `previous_valid_until` (`timestamptz NULL`), conforme a revisão física proposta de 07 §§3.1/8.3. Uma linha por sessão é preservada; a inclusão do par anterior é alteração documental expressa do schema, sujeita ao gate coordenado. A representação de transporte deverá ser decodificada de modo determinístico para os mesmos bytes antes do cálculo; esta construção não altera o contrato de entrega de 08.

O vínculo é assegurado pela linha identificada por `session_id`: a validação calcula o digest da prova recebida e realiza comparação em tempo constante apropriada exclusivamente com os digests da corrente e da antecessora ainda no prazo da sessão correspondente ao fluxo, cuja validade continua obrigatória. A antecessora só é aceita com `agora < previous_valid_until`; expiração, logout ou revogação da sessão inutilizam ambas imediatamente. Não se busca uma sessão pelo digest nem se aceita o digest persistido como prova. A alta entropia aleatória permite usar SHA-256 sem chave para esta finalidade; não se aplica esta construção a senhas humanas. Não há escolha aberta entre digest e HMAC nesta versão.

A prova CSRF:

- não é autenticação;
- não é autorização;
- não substitui `Origin`;
- não protege contra XSS que execute no contexto legítimo da aplicação.

### 16.5 Lifecycle sincronizado com 10 e limite de responsabilidade

As decisões humanas 10-Q14/Q15/Q16 e `10` §10 estabelecem: login emite a prova inicial; refresh, alteração própria de senha e bootstrap CSRF emitem nova corrente, com sobreposição de somente a antecessora imediata por no máximo 30 segundos. A terceira emissão descarta a antecessora mais antiga, move corrente para anterior e grava a nova corrente; nunca mantém três provas aceitas.

Na mesma linha do layout proposto em 07 §8.3, `previous_proof_digest` e `previous_valid_until` têm nulabilidade conjunta. Com antecessora, `rotated_at` é obrigatório e `rotated_at < previous_valid_until <= rotated_at + 30 segundos`; ambos os digests têm exatamente 32 bytes. `created_at` conserva a primeira emissão; `rotated_at` identifica a última substituição. Em igualdade ao prazo a antecessora vence, sem clock skew extra. Logout, revogação ou expiração invalidam todas as provas, mesmo antes de eventual limpeza física.

PostgreSQL compartilhado serializa pelo lock da sessão, preservando a ordem global de 07 §11.1 e adquirindo família/membro necessários antes do estado CSRF. Revalidar sessão, prova e tempo sob essa coordenação antes da efetivação; limpeza usa a mesma ordem, sem restaurar prova descartada. `10` §10 detalha o protocolo e a coordenação cliente entre abas. Bootstrap não renova sessão/refresh nem entrega access token; não dispensa cookie apto ou `Origin` obrigatório. A prova não autentica, não substitui Origin e não mitiga XSS.

A incompatibilidade documental com a representação singular foi corrigida nas propostas de 07/09/10. Nova revisão global e aprovação humana coordenada continuam pendentes; não se declara migration, implementação ou segurança em runtime validada.

---

## 17. XSS e armazenamento de access token

A baseline aprovada mantém access token humano em memória no frontend e proíbe persistência padrão em `localStorage` ou `sessionStorage`.

Isso reduz exposição persistente, mas não elimina o risco de XSS.

Regras deste documento:

- não alegar que CSRF protege access token contra XSS;
- não mover access token para cookie por conveniência sem revisão contratual e de ameaça;
- minimizar claims e dados pessoais no token;
- não registrar token completo;
- tratar comprometimento do frontend como risco externo relevante à integração.

Controles de CSP, escaping, framework e segurança específica do frontend pertencem à aplicação consumidora e ao seu processo de segurança, não são definidos pelo IAS neste documento.

---

## 18. Refresh tokens e sessão

O 09 preserva os invariantes já aprovados:

- refresh token opaco com pelo menos 256 bits aleatórios;
- somente digest persistido;
- vínculo com sessão e família;
- rotação atômica;
- uso único;
- detecção de reutilização;
- cookie protegido;
- API consumidora não recebe o refresh token;
- estado compartilhado no PostgreSQL;
- falha de entrega após commit não restaura membro consumido.

Ameaças relevantes:

- roubo do cookie;
- replay do membro consumido;
- concorrência entre requests legítimos;
- resposta perdida depois do commit;
- tentativa de restaurar membro consumido;
- corrida com logout/revogação/alteração de senha.

**Construção técnica especializada proposta (10 §5/Q13):** decodificar deterministicamente o transporte até os bytes exatos do token opaco e calcular `SHA-256(bytes_do_refresh_token)`, integral, sem truncamento: 32 bytes. Persistir somente esse digest em `refresh_tokens.digest` (`bytea NOT NULL`), preservando `UNIQUE(digest)` e lookup de 07 §6.3. Não persistir token bruto nem aceitar digest como cookie. Quando houver comparação de material secreto, usar mecanismo de tempo constante apropriado.

O segredo de refresh tem pelo menos 256 bits independentes de CSPRNG; sua alta entropia permite SHA-256 sem chave e lookup por digest, sem introduzir custódia/rotação de chave HMAC para esta finalidade. Isso não se aplica à senha humana, de baixa entropia, cujo verificador continua Argon2id conforme §15. HMAC de serviço, abuso e idempotência permanece separado e inalterado (§35). Esta construção é proposta técnica especializada autorizada para elaboração, sincronizada com 07/10 e sujeita à aprovação integral coordenada; não é decisão humana independente nem herda aprovação do 09 v1.0.0.

A decisão humana 10-Q01 encerrou Q46: a transição administrativa `active → disabled` da credencial de senha revoga todas as sessões ativas da conta, normais e administrativas, e suas `RefreshTokenFamily`, impede novos logins e refreshes e confirma credencial, revogações e auditoria obrigatória na mesma transação PostgreSQL. Não altera `account_status`; access tokens já emitidos podem continuar aceitos pela validação local da aplicação consumidora até `exp`. O estado e o motivo `credential_disabled` permanecem distintos de `compromised`/`credential_compromised`. Ver `10` §8.1; integração proposta sob o gate coordenado.

A semântica completa de concorrência, janela técnica e recuperação está proposta em 10 §6. A janela de até cinco segundos não distingue atacante de concorrência legítima: quem reapresenta rapidamente os artefatos e supera as guardas pode receber conflito sem revogação somente por esse evento. Esse risco residual e a especialização Q09 exigem revisão/aprovação do 10 e ensaios futuros em 13, sem alterar uso único, sucessor único ou a proibição de reemissão de segredo.

---

## 19. `ServiceCredential`

### 19.1 Geração

`client_secret` deverá ser gerado por CSPRNG com pelo menos 256 bits de entropia e representado externamente como valor opaco adequado a transporte textual.

### 19.2 Persistência

Persistir somente **HMAC-SHA-256** do segredo usando chave exclusiva da finalidade de credencial de serviço.

É proibido reutilizar:

- Argon2id por analogia automática com senha humana;
- chave de rate limiting;
- chave de idempotência;
- signing key;
- pepper de senha.

A justificativa para não usar Argon2id é que o segredo de serviço é gerado aleatoriamente com alta entropia e não é uma senha memorizável de baixa entropia.

### 19.3 Comparação

A comparação do digest deverá usar mecanismo de tempo constante apropriado.

### 19.4 Substituição

A V1 preserva substituição sem sobreposição:

- credencial anterior deixa de ser utilizável;
- digest substituído não é reativado;
- entrega única, ativação, rollback e custódia operacional pertencem a 11.

---

## 20. Tokens de serviço

### 20.1 Validação

Token de serviço continua sujeito a:

- JWS `ES256`;
- `typ` aprovado;
- `kid` válido;
- emissor esperado;
- audiência exata;
- tempo válido;
- `token_use` esperado;
- scopes exatos e case-sensitive;
- ausência de wildcard, prefix matching, hierarquia ou implicação.

Capacidades humanas `ias.*` não são scopes de serviço.

### 20.2 Catálogo de scopes

Este documento **não cria** nomes de scopes.

Uma operação interna protegida concreta exige:

```text
caso de uso aprovado
AND endpoint aprovado
AND scope explicitamente aprovado
```

### 20.3 Decisão especializada `09-QH-001`

Foi aprovada a política:

```text
ServiceClient -> inactive
    => bloqueia novas emissões
    => eventual operação futura do IAS autenticada por token de serviço
       deverá consultar o estado corrente do ServiceClient e rejeitar inactive

ServiceCredential -> inactive ou substituída
    => bloqueia o segredo para novas emissões
    => não invalida por si só tokens já emitidos
```

Alcance atual:

- a V1 contratada não possui hoje endpoint do IAS autenticado por service token ao qual a verificação adicional de `ServiceClient` se aplique;
- `POST /v1/service/token` autentica pela credencial e a inativação já bloqueia novas emissões;
- uma API consumidora que valide localmente um token já emitido pode aceitá-lo até `exp`;
- inativar `ServiceClient` não cria revogação instantânea global do JWT;
- token de serviço tem TTL configurável por instância, com padrão de cinco minutos, mínimo de um minuto e máximo de dez minutos, conforme 01 IAS-REQ-DEC-015/022 e 10-Q02; esta sincronização depende do gate coordenado de 10 §14.4.

A janela residual de um token já emitido acompanha sua validade configurada: pode chegar a dez minutos de TTL até `exp`, em vez do antigo teto descrito de cinco. Isso não altera os três efeitos de `09-QH-001`: bloqueio de novas emissões, consulta ao estado corrente em eventual endpoint IAS autenticado por serviço e ausência de revogação instantânea global. O clock skew aprovado de até 60 segundos permanece tolerância de validação separada; não é somado ao TTL emitido nem a `expires_in`. A aceitação temporal pelo validador continua sujeita a essa tolerância, sem alegar corte global absoluto aos dez minutos.

Se uma operação IAS autenticada por service token for criada futuramente, esta regra deve ser reavaliada também como candidata a promoção normativa em `00`/`01`.

---

## 21. Access tokens humanos

Validação local pela aplicação consumidora preserva os controles aprovados:

- `alg = ES256` em allowlist positiva;
- `typ = at+jwt`;
- `kid` obrigatório;
- `iss` exato;
- `aud` exata;
- `sub`, `sid`, `jti` e claims obrigatórios presentes;
- `exp`, `iat`, `nbf` validados conforme política temporal;
- `token_use = human`;
- projeção de papéis/capacidades conforme contexto;
- tamanho máximo do JWS conforme 00/01/05/08;
- token não usado como perfil completo.

A aplicação consumidora não consulta o IAS a cada request na V1. Assim, alterações de autorização ou revogação podem não invalidar instantaneamente um JWT já emitido; o risco é limitado pela curta duração aprovada e pelos mecanismos de renovação/revogação correspondentes.

---

## 22. `SigningKey`, ES256 e JWKS

### 22.1 Ciclo preservado

O ciclo aprovado permanece:

```text
prepared
→ active
→ verification_only
→ retired
```

Regras preservadas:

- uma chave ativa para emissão normal;
- chave privada fora do PostgreSQL e do repositório;
- rotação ordinária sem lacuna;
- chave anterior publicada por tempo superior ao token máximo + clock skew;
- rotação ordinária no máximo a cada 90 dias;
- retirada emergencial em comprometimento;
- ausência de chave ativa segura torna emissão indisponível e readiness negativa.

### 22.2 Ameaças e controles

#### Exposição da chave privada

Controle:

- material privado externo ao PostgreSQL;
- privilégio mínimo no mecanismo de segredos;
- rotação/retirada conforme 11;
- auditoria de eventos de ciclo.

#### `alg` confusion

Controle:

- allowlist positiva fixa para `ES256` na V1;
- não escolher algoritmo a partir da entrada;
- rejeitar `none`, algoritmo inesperado ou mudança não aprovada.

#### Abuso de `kid`

Controle:

- `kid` é identificador, não path, URL, comando ou consulta arbitrária;
- lookup somente no conjunto autorizado de chaves da instância;
- `kid` desconhecido não autoriza carregar material externo arbitrário.

#### JWKS adulterado

Controle:

- publicação deriva somente de material público autorizado da instância;
- chave privada nunca aparece em JWKS;
- endpoint não transforma input em seleção livre de material;
- consumidores devem respeitar HTTPS, cache e atualização aprovados.

#### Rollback para chave retirada

Controle:

- `retired` não volta a emitir;
- recuperação operacional não pode reativar silenciosamente chave retirada sem procedimento formal;
- restore deve respeitar estado de segurança corrente.

### 22.3 Operação concreta

Geração, custódia, ativação, rotação, recuperação e produto/cofre concreto pertencem a 11.

---

## 23. Fingerprint de idempotência

### 23.1 Objetivo

O fingerprint diferencia semanticamente o request associado à mesma `Idempotency-Key` sem persistir o corpo bruto nem transformar segredo do request em verificador offline simples.

### 23.2 Construção

Usar **HMAC-SHA-256** com chave exclusiva de finalidade `idempotency-fingerprint`.

A entrada autenticada deverá conter:

```text
identificador lógico da operação
versão da representação canônica
campos semanticamente relevantes do request já validado
```

Regras:

- não usar body HTTP bruto como contrato criptográfico;
- canonicalizar depois da validação contratual;
- não persistir senha, token, cookie, segredo ou body completo;
- campos não semanticamente relevantes não devem alterar o fingerprint;
- representações semanticamente diferentes devem produzir fingerprints diferentes;
- a versão da representação impede equivalência acidental após evolução.

### 23.3 Requests com segredo

Para requests que contenham senha ou segredo, o HMAC keyed impede que o fingerprint persistido seja, por si só, um hash simples disponível para ataque offline sem a chave da finalidade.

Isso não autoriza guardar o segredo original na entrada persistida.

### 23.4 Rotação

A rotação da chave não pode impedir comparação de registros ainda válidos durante o TTL aprovado.

Pode ser usada:

- coexistência de versões de chave;
- versão registrada;
- mecanismo equivalente que preserve o invariante.

Se a comparação segura de registro ainda válido não puder ser preservada, a operação não pode assumir equivalência por fallback inseguro.

### 23.5 Conflito

Mesma `Idempotency-Key` com fingerprint diferente continua produzindo o conflito já definido em 08.

Custódia/rotação operacional pertence a 11; concorrência e semântica pública permanecem 07/08; validação executável pertence a 13.

---

## 24. Parsing estrito e abuso de recursos

### 24.1 Princípio

Os limites contratuais de 08 são controles de segurança e não apenas ergonomia de API.

### 24.2 Requests e JSON

- limitar leitura do body antes de parsing;
- rejeitar body acima do limite contratual;
- rejeitar JSON inválido;
- rejeitar campos desconhecidos conforme 08;
- não aceitar estrutura arbitrariamente profunda ou custosa além do contrato;
- não alocar memória proporcional a valor declarado sem limite;
- rejeitar input inválido antes de Argon2id ou assinatura quando tecnicamente possível e sem violar resistência a enumeração.

### 24.3 Headers

- aplicar limites aprovados;
- validar `X-Request-ID` conforme contrato;
- não interpretar header não reconhecido como autoridade;
- headers de proxy somente sob política explícita;
- não concatenar indefinidamente valores encaminhados.

### 24.4 JWT/JWS

- impor limite de tamanho aprovado antes de parsing completo quando possível;
- limitar número/tamanho de segmentos;
- rejeitar algoritmo fora da allowlist;
- não buscar `kid` em fonte arbitrária;
- rejeitar claims com tipos inesperados;
- validar listas de papéis/capacidades/scopes conforme limites contratuais.

### 24.5 JWKS

- material publicado deve possuir forma esperada;
- não publicar chave privada;
- não aceitar configuração com algoritmo divergente da V1;
- evitar serialização ilimitada por estado corrompido.

### 24.6 Saturação

Quando saturação ou indisponibilidade impedir avaliar/persistir um controle obrigatório com segurança:

- a operação afetada falha fechada;
- não usar fallback autoritativo local;
- enquanto a incapacidade persistir, readiness será negativa.

Uma saturação transitória isolada não determina automaticamente readiness negativa sem o critério operacional correspondente, que pertence a 11/12.

---

## 25. SQL injection e segurança de persistência

A baseline física aprovada exige SQL explícito e parametrizado com `pgx`.

Regras:

- valores de usuário entram como parâmetros;
- identificadores SQL não são montados a partir de input de usuário;
- ordenação/filtros dinâmicos, quando permitidos pelo contrato, usam allowlists internas;
- nenhum `Role.name`, `Capability.key`, `client_id`, `kid`, scope ou campo externo vira nome de tabela/coluna;
- SQLSTATE e mensagens internas não são expostos diretamente ao cliente;
- privilégios de banco devem ser mínimos para o processo correspondente, detalhados operacionalmente em 11;
- migrations são processo separado conforme decisão canônica.

Testes de injeção e comportamento adversarial pertencem a 13.

---

## 26. Mass assignment e alteração indevida de estado

O contrato 08 rejeita campos desconhecidos e limita os campos editáveis.

Controles:

- binding de request não deve mapear arbitrariamente toda a entidade persistente;
- campos como `account_status`, `authorization_version`, status de chave, digests, `created_at`, `updated_at`, `revoked_at` e equivalentes só mudam pelos comandos/transições aprovados;
- `PATCH` da V1 continua restrito às descrições explicitamente aprovadas;
- identificador principal no path não é silenciosamente substituído por valor de body;
- operações compostas continuam sujeitas às guardas do modelo de autorização.

---

## 27. Normalização de e-mail e equivalência Go/PostgreSQL

### 27.1 Regra normativa preservada

A normalização continua sendo:

```text
remover espaços externos
converter para minúsculas
não remover pontos
não remover sufixo +
não aplicar regra específica de provedor
```

### 27.2 Regra de implementação especializada

- a aplicação Go produz `normalized_email` antes da persistência;
- criação, login e chave protegida de abuso partem da mesma função de normalização;
- PostgreSQL aplica unicidade sobre o valor já normalizado;
- PostgreSQL não deve introduzir case-folding/collation diferente que altere a equivalência aprovada;
- casos Unicode devem ser cobertos por teste cruzado Go/PostgreSQL.

### 27.3 Gate físico

A aprovação documental de 07 não prova a configuração real de collation ou equivalência em runtime.

Antes da migration inicial ser considerada validada, 13 deverá demonstrar a equivalência. Somente se essa demonstração exigir mudança física deverá haver sincronização formal de 07.

---

## 28. Proteção de logs, auditoria, traces e erros

### 28.1 Dados proibidos

Não registrar:

- senha;
- verificador Argon2id;
- pepper;
- refresh token completo;
- digest de refresh como dado de observabilidade;
- `client_secret`;
- digest de `ServiceCredential`;
- chave HMAC;
- signing key privada;
- access token completo;
- service token completo;
- cookie completo;
- prova CSRF em claro;
- body completo quando contiver material sensível.

### 28.2 Identificadores técnicos

`request_id` pode ser usado para correlação, mas não é credencial e deve obedecer ao limite/charset do contrato.

### 28.3 Auditoria

Auditoria obrigatória preserva ator, alvo, resultado e origem técnica minimizada conforme as fontes, mas catálogo, metadados permitidos, pseudonimização, retenção e acesso pertencem a 12.

### 28.4 Erros

Erros externos não devem expor:

- SQL;
- stack trace;
- path interno;
- referência de segredo;
- conteúdo criptográfico;
- distinção de conta/cliente quando o contrato exige resistência a enumeração.

---

## 29. Concorrência, TOCTOU e efetivação

A segurança administrativa e de sessão depende do estado no momento da efetivação, não apenas de uma leitura preliminar.

Regras preservadas:

- autoridade do solicitante deve permanecer válida na efetivação;
- alterações de autorização são coordenadas conforme 05–07;
- uma segunda leitura isolada sem coordenação não é suficiente quando o invariante exige lock/transação;
- effects obrigatórios internos usam a transação PostgreSQL definida pelas decisões canônicas;
- efeitos externos não criam transação distribuída;
- falha parcial não pode expor estado que pareça apto quando os efeitos obrigatórios falharam;
- token preparado antes do commit só pode ser entregue se refletir o estado final efetivado.

Testes de corrida pertencem a 13.

---

## 30. Falhas antes e depois do commit

### 30.1 Antes do commit

Falha antes do commit impede sucesso observável quando o efeito obrigatório não foi confirmado.

Material transitório preparado e não confirmado não deve ser tratado como estado autoritativo.

### 30.2 Depois do commit

Perda da resposta depois do commit:

- não desfaz sessão criada;
- não desfaz revogação;
- não restaura refresh token consumido;
- não desfaz rate limiting;
- não apaga auditoria confirmada;
- não autoriza repetir automaticamente efeito não idempotente.

A recuperação usa o contrato de idempotência quando aplicável e as semânticas de 08/10.

### 30.3 Commit ambíguo

Se o cliente/servidor não souber se o commit ocorreu, não inferir rollback e repetir cegamente. O mecanismo idempotente aprovado deve ser usado onde previsto.

---

## 31. Falha de dependências e fail-closed

### 31.1 PostgreSQL

Se o PostgreSQL não puder avaliar ou persistir estado obrigatório:

- login/refresh/admin/controle dependente não pode assumir sucesso;
- rate limiting não usa contador local alternativo;
- revogação/autoridade não usa snapshot inseguro como fonte final;
- readiness torna-se negativa enquanto a dependência obrigatória não puder ser satisfeita.

### 31.2 Mecanismo de segredos

Falha ao obter material necessário para o fluxo impede esse fluxo.

Exemplo:

- sem signing key ativa segura, não emitir novo token;
- sem chave HMAC necessária para validar credencial de serviço ou fingerprint, não usar comparação alternativa insegura.

O comportamento de superfícies não dependentes deve seguir a arquitetura e a política operacional detalhada em 11.

### 31.3 Observabilidade externa

Falha de collector externo não transforma telemetria em fonte de verdade nem autoriza perder auditoria interna obrigatória.

---

## 32. Restore, rollback e ressuscitação de estado

Riscos:

- sessão revogada reaparecer como ativa;
- refresh token consumido reaparecer utilizável;
- credencial substituída voltar a autenticar;
- `SigningKey` retirada voltar a emitir;
- rate limiting/bloqueio desaparecer;
- autorização antiga voltar a vigorar.

Baseline:

- backup/restore deve respeitar RPO/RTO aprovados;
- quando não for possível demonstrar preservação segura do estado de revogação, aplicar procedimento conservador de invalidação de sessões;
- restore não deve ser usado como mecanismo de reativação de entidade não reativável;
- procedimento executável e evidência pertencem a 11/13.

---

## 33. Endpoints públicos: JWKS, liveness e readiness

### 33.1 JWKS

JWKS é público e contém somente material público necessário à validação.

Não deve revelar:

- chave privada;
- referência operacional sensível;
- configuração interna desnecessária;
- inventário de segredos.

### 33.2 Liveness

Liveness público e minimizado deve indicar apenas se o processo está vivo conforme contrato, sem revelar estado sensível de dependências.

### 33.3 Readiness

Readiness pública permanece minimizada. Readiness detalhada é superfície operacional protegida a definir em 11.

### 33.4 Abuso

Essas superfícies continuam sujeitas a:

- limites gerais de HTTP;
- proteção de infraestrutura;
- ausência de payload arbitrariamente custoso;
- não emissão de dados sensíveis.

Proteção volumétrica de borda, CDN/WAF ou mecanismo equivalente não é tornada obrigatória por este documento sem decisão operacional própria.

---

## 34. Configuração segura

A configuração da instância não pode reduzir silenciosamente baselines aprovadas.

Exemplos de configuração inválida ou não aceitável:

- permitir origem curinga com credenciais;
- confiar em qualquer proxy por padrão;
- aceitar algoritmo JWT fora da allowlist;
- desabilitar controles obrigatórios de abuso;
- persistir segredo em arquivo versionado sem política aprovada;
- reduzir entropia mínima de segredo/CSRF;
- reduzir parâmetros Argon2id abaixo do piso;
- ampliar duração além dos limites aprovados sem revisão;
- introduzir scope wildcard;
- transformar capacidade `ias.*` em scope por conveniência.

O formato, precedência, recarga e validação operacional concreta pertencem a 11.

---

## 35. Separação de material criptográfico por finalidade

A V1 exige separação lógica e operacional entre finalidades.

| Finalidade | Construção / material | Pode reutilizar outro material? |
|---|---|---|
| senha humana | Argon2id + salt; pepper opcional externo | não reutilizar HMAC/signing key |
| rate limiting `subject_digest` | HMAC-SHA-256 | não |
| fingerprint de idempotência | HMAC-SHA-256 dedicado | não |
| `ServiceCredential` | HMAC-SHA-256 dedicado | não |
| signing de JWT | chave assimétrica ES256 | não |
| refresh token | SHA-256 integral, 32 bytes, sobre segredo CSPRNG >= 256 bits; proposta especializada em §18/10 §5 | segredo exclusivo de refresh; sem chave; não aplicar a senhas humanas |
| prova CSRF | valor CSPRNG; SHA-256 sem truncamento persistido conforme §16.4 | prova exclusiva desta finalidade; construção sem chave |

A separação evita que comprometimento ou rotação de uma finalidade tenha efeito implícito em outra.

Custódia, versionamento e rotação operacional pertencem a 11, respeitando os invariantes definidos aqui.

---

## 36. Clock e segurança temporal

Regras temporais relevantes:

- instantes autoritativos de persistência seguem 07;
- rate limiting obtém `T` do PostgreSQL após locks;
- expiração ocorre em `agora >= expires_at`;
- clock skew aprovado se aplica à validação temporal dos tokens, não prolonga sessão;
- relógio local de réplica não substitui decisão autoritativa quando a operação depende de estado compartilhado;
- regressão ou desvio anômalo do relógio do banco que torne o controle inseguro deve resultar em falha fechada para a operação dependente.

Monitoramento e ensaios pertencem a 11–13.

---

## 37. Riscos residuais explicitamente aceitos ou transferidos

### 37.1 JWT humano após alteração de estado

Token humano já emitido pode continuar tecnicamente válido na aplicação consumidora até sua expiração curta. Revogação não é global e instantânea na validação local da V1.

### 37.2 Token de serviço após inativação

Token de serviço já emitido pode continuar aceito por consumidor local até `exp`, com TTL configurado de um a dez minutos e padrão de cinco, sujeito ao gate coordenado. A tolerância temporal de validação permanece separada conforme §20.3. A inativação bloqueia novas emissões; eventual endpoint IAS futuro deverá verificar `ServiceClient` corrente conforme `09-QH-001`.

### 37.3 XSS

Access token em memória continua exposto a JavaScript malicioso executado no contexto legítimo. Este documento não promete proteção contra XSS por CSRF.

### 37.4 Cardinalidade hostil

Rate limiting limita ocorrências por sujeito, mas não torna ilimitado o número global de sujeitos hostis. Planejamento de capacidade e proteção de borda continuam necessários.

### 37.5 Lifecycle CSRF

Propriedade criptográfica e lifecycle corrente/antecessora estão sincronizados documentalmente com 07/10 em §§16.4–16.5. Concorrência, resposta fora de ordem e perda de resposta continuam riscos a ensaiar em 13; incorporação documental não equivale a aprovação coordenada nem validação executável do fluxo.

### 37.6 Dependência do PostgreSQL

A escolha de estado compartilhado único torna PostgreSQL dependência crítica. Segurança prevalece sobre disponibilidade quando o estado obrigatório não pode ser avaliado.

### 37.7 Dependência operacional de segredos

A indisponibilidade do material criptográfico necessário pode impedir emissão/autenticação correspondente.

---

## 38. Matérias adiadas e dependências formais

| Matéria | Documento | Restrição para o 09 |
|---|---|---|
| efeito de `Credential.disabled` sobre sessões existentes | 10-Q01; 10 §8.1 | reserva encerrada; efeito incorporado em §18, sujeito à aprovação coordenada |
| concorrência de refresh e reuse técnico | 10 | não encerrar a ameaça aqui |
| perda/entrega de artefatos de refresh | 10 | preservar uso único e commit |
| lifecycle da prova CSRF | 10-Q14/Q15/Q16; 07 §8.3; 10 §10 | sincronizado em §§16.4–16.5; revisão/aprovação e evidência executável ainda necessárias |
| durações configuráveis detalhadas | 10/11 | faixa de serviço sincronizada em §20.3 a partir de 10-Q02, pendente do gate; demais detalhamentos e operação permanecem reservados |
| formato de trusted proxies/configuração | 11 | sem formato físico aqui |
| cofre/produto de segredos | 11 | não selecionar fornecedor |
| rotação operacional de HMAC/SigningKey/ServiceCredential | 11 | preservar invariantes aqui |
| recuperação do último administrador | 11 | não inventar reativação/bootstrap repetível |
| backup/restore executável | 11/13 | somente requisitos de segurança aqui |
| catálogo/schema de auditoria | 12 | não criar nomes físicos de eventos |
| retenção/alertas/métricas/traces | 12 | apenas necessidades de segurança aqui |
| fuzzing/carga/enumeração/spoofing/cripto | 13 | não declarar validado |

---

## 39. Evidências exigidas posteriormente em 13

Sem definir o plano completo de testes, este documento exige que 13 cubra ao menos:

- brute force e credential stuffing;
- janela móvel exata nos limites de fronteira;
- concorrência de múltiplas dimensões;
- deadlocks/retries do rate limiting;
- cardinalidade de sujeitos hostis;
- bloqueio por falhas consecutivas;
- spoofing de `Forwarded`/`X-Forwarded-For`;
- cadeias com múltiplos proxies confiáveis;
- IPv4, IPv6 e IPv4-mapped IPv6;
- enumeração de conta e de `ServiceClient` por status/body/header/timing (`IAS-THR-002`, §14), incluindo resposta uniforme por `service_authentication_failed` para cliente inexistente e segredo inválido;
- CSRF e `Origin` permitido/ausente/divergente;
- CORS;
- replay de refresh token;
- replay de service token;
- algoritmo JWT inesperado;
- `kid` desconhecido/malicioso;
- JWKS durante rotação;
- idempotência com fingerprint igual/diferente;
- rotação de chave de fingerprint durante TTL;
- vazamento acidental em logs/traces/auditoria;
- SQL injection;
- campos desconhecidos/mass assignment;
- oversized body/header/JWT;
- saturação do pool/DB;
- falhas do mecanismo de segredos;
- falha antes/depois de commit;
- restore conservador;
- equivalência de normalização Go/PostgreSQL;
- rotação/retirada de `SigningKey`;
- limites de 4096 bytes do JWS conforme método aprovado.

A lista acima é requisito de cobertura derivado deste modelo, não resultado de teste.

---

## 40. Rastreabilidade principal

### 40.1 Decisões canônicas

Este documento detalha principalmente:

- `IAS-DEC-001` a `IAS-DEC-004` — isolamento, independência, dados mínimos e autorização em duas camadas;
- `IAS-DEC-005` a `IAS-DEC-008` — sessão, token curto, validação local e renovação;
- `IAS-DEC-013` — escopo mínimo técnico;
- `IAS-DEC-016` a `IAS-DEC-018` — capacidade, latência e disponibilidade;
- `IAS-DEC-019` a `IAS-DEC-022` — identidade e credenciais;
- `IAS-DEC-024` a `IAS-DEC-031` — autorização, sessões, tokens, chaves e JWKS;
- `IAS-DEC-032` — topologia web;
- `IAS-DEC-033` — rate limiting e força bruta;
- `IAS-DEC-034` — autenticação de serviço;
- `IAS-DEC-036` a `IAS-DEC-041` — stack, contratos, configuração, auditoria, observabilidade e testes;
- `IAS-DEC-043` a `IAS-DEC-052` — catálogo e autoridade administrativa, efetivação, auditoria e representabilidade;
- `IAS-DEC-053` a `IAS-DEC-055` — estado compartilhado, consistência e falha fechada;
- `IAS-DEC-056` a `IAS-DEC-060` — acesso ao PostgreSQL, representação física, rotação na alteração de senha, idempotência e contingência de auditoria.

### 40.2 Decisões especializadas do 09

- parcela de rate limiting aprovada em `0.1.1-parcial`;
- `09-QH-001` — contenção na emissão e política para eventual endpoint IAS autenticado por service token;
- `09-QH-002` — interpretação por lista explícita de proxies confiáveis;
- HMAC-SHA-256 separado por finalidade para rate limiting, fingerprint de idempotência e `ServiceCredential`;
- prova CSRF CSPRNG >= 256 bits e vinculada à sessão;
- canonicalização determinística de IP;
- equivalência determinística de normalização de e-mail entre Go/PostgreSQL, sujeita a teste em 13.

### 40.3 Documentos físicos e contratuais preservados

- 07 continua autoridade especializada para schema, constraints, locks e SQL;
- 08 continua autoridade especializada para rotas, payloads, headers, cookies, códigos e limites HTTP;
- o pacote sincroniza expressamente o layout CSRF e a remissão de digest em 07, Q01/Q07 em 08 e os controles correspondentes aqui; as propostas mantêm suas autoridades especializadas e dependem do mesmo gate.
- 10-Q01 → §18; 10-Q14/Q15/Q16 → §§16.4–16.5; proposta técnica Q13 → §§18/35; 10-Q02 → §§20.3/37.2, preservados.

---

## 41. Candidatos a promoção normativa

`09-QH-001` permanece decisão especializada deste documento nesta etapa. Reavaliar promoção para `00`/`01` quando:

- um endpoint IAS autenticado por service token for aprovado;
- a regra passar a governar múltiplos documentos;
- a semântica se tornar garantia transversal da V1.

`09-QH-002` permanece especialização de `IAS-DEC-055` em 09/11 e não exige promoção automática.

As demais construções criptográficas especializadas devem permanecer no 09 salvo se revisão demonstrar que:

- alteram contrato público;
- mudam arquitetura;
- criam obrigação transversal que precisa preceder outros documentos;
- contradizem decisão/requisito vigente.

Nenhuma promoção é executada automaticamente por esta versão.

---

## 42. Dependências não bloqueantes para aprovação documental do 09 — registro histórico de v1.0.0

**Escopo do registro abaixo:** aprovação de v1.0.0. A proposta atual depende da revisão técnica e aprovação humana coordenada do pacote final 01–10 conforme `10` §14.4; não há conclusão de revisão independente desta nova versão.

A revisão técnica independente não identificou nova decisão humana pendente nem necessidade de reabrir a rodada v0.1.3 ou sincronizar 00, 01, 07 ou 08.

Continuam abertas por desenho e destino explícito:

1. efeito de `Credential.disabled` sobre sessões existentes — 10;
2. lifecycle e concorrência da prova CSRF — 10;
3. semântica detalhada de refresh/reuse e entrega — 10;
4. formato físico de configuração e trusted proxies — 11;
5. mecanismo concreto de cofre/segredos e rotação operacional — 11;
6. catálogo/schema/retention de auditoria — 12;
7. evidência executável de todos os controles — 13.

Esses itens não impedem a aprovação documental do 09 porque suas fronteiras estão explicitamente preservadas.

---

## 43. Riscos documentais desta versão — registro histórico de v1.0.0

**Escopo do registro abaixo:** aprovação de v1.0.0. A proposta atual depende da revisão técnica e aprovação humana coordenada do pacote final 01–10 conforme `10` §14.4; não há conclusão de revisão independente desta nova versão.

A revisão técnica independente foi concluída sem regressões materiais. Os pontos de verificação documental preservados para revisões futuras são:

- se algum controle especializado altera silenciosamente 00/01;
- se o texto de `09-QH-001` preserva exatamente o alcance corrigido aprovado;
- se o parsing da cadeia de proxies não contradiz a configuração futura de 11;
- se o lifecycle CSRF não foi antecipado;
- se as regras de HMAC são compatíveis com 07 sem exigir alteração física não registrada;
- se a matriz de ameaças cobre todos os vetores mínimos da rodada v0.1.3;
- se o risco residual de validação local de JWT está descrito sem prometer revogação instantânea;
- se o documento não inventa scopes, endpoints ou capacidades;
- se nenhuma validação executável é declarada por engano.

---

## 44. Critérios documentais de aceite — registro histórico de v1.0.0

**Escopo do registro abaixo:** aprovação de v1.0.0. A proposta atual depende da revisão técnica e aprovação humana coordenada do pacote final 01–10 conforme `10` §14.4; não há conclusão de revisão independente desta nova versão.

A revisão técnica independente e a conferência final sustentam a aprovação documental integral, preservando os seguintes critérios:

1. respeita a hierarquia 00 → 01 → documentos especializados;
2. preserva integralmente a fronteira IAS × domínio;
3. preserva a parcela de rate limiting já aprovada sem reabrir o algoritmo;
4. cobre as ameaças mínimas registradas na rodada v0.1.3;
5. mantém PostgreSQL como estado compartilhado obrigatório;
6. mantém falha fechada dos controles obrigatórios;
7. define trusted proxies conforme `09-QH-002` Opção A;
8. define `09-QH-001` com o alcance corrigido aprovado;
9. separa HMACs por finalidade;
10. não reutiliza Argon2id para segredo de serviço por analogia;
11. mantém `ES256` e o ciclo de `SigningKey` aprovados;
12. trata `Origin` e CSRF como cumulativos;
13. não decide o lifecycle CSRF reservado a 10;
14. não cria catálogo concreto de scopes;
15. preserva 07 como autoridade física;
16. preserva 08 como autoridade contratual;
17. explicita enumeração, parsing, SQL injection, mass assignment e abuso de recursos;
18. registra riscos residuais de JWT localmente validado;
19. mantém restore conservador e não reativa estado revogado por inferência;
20. não declara implementação nem testes executados;
21. mantém rastreabilidade suficiente para 13 construir evidências;
22. não contém decisão material nova não deliberada.

---

## 45. Gate de continuidade — registro histórico de v1.0.0

**Escopo do registro abaixo:** aprovação de v1.0.0. A proposta atual depende da revisão técnica e aprovação humana coordenada do pacote final 01–10 conforme `10` §14.4; não há conclusão de revisão independente desta nova versão.

A aprovação humana expressa, registrada após a correção editorial de `REV-09-004` e a conferência final, **libera documentalmente a elaboração de 10-sessoes-tokens-e-reauth.md**.

Fluxo atualizado, com as etapas concluídas identificadas:

```text
09 v0.2.1-proposta
→ nova revisão técnica independente concluída (REV-09-001 a REV-09-003 resolvidos)
→ REV-09-004 corrigido editorialmente e conferência final concluída
→ aprovação humana expressa do 09 integral registrada em 2026-09-24 — v1.0.0
→ elaboração de 10-sessoes-tokens-e-reauth.md liberada documentalmente
```

Esta aprovação é exclusivamente documental: não autoriza implementação, execução de testes, migrations ou deploy, nem atesta prontidão produtiva.

Se uma revisão futura identificar:

- contradição com decisão canônica;
- necessidade de alterar contrato de 08;
- necessidade de alterar schema aprovado de 07;
- decisão de segurança material não contemplada pela rodada v0.1.3;
- expansão de escopo;

então o módulo afetado deve ser interrompido até a deliberação/sincronização correspondente.

---

## 46. Declaração desta versão — registro histórico de v1.0.0

**Escopo do registro abaixo:** aprovação de v1.0.0. A proposta atual depende da revisão técnica e aprovação humana coordenada do pacote final 01–10 conforme `10` §14.4; não há conclusão de revisão independente desta nova versão.

Esta é a **primeira versão integral aprovada documentalmente**, `1.0.0`, de `09-seguranca-e-ameacas.md`, com `REV-09-001` a `REV-09-004` encerrados.

Ela:

- preserva a parcela de rate limiting aprovada em `0.1.1-parcial`;
- incorpora a rodada preparatória v0.1.3 aprovada em 2026-09-24;
- registra `09-QH-001` e `09-QH-002` com o alcance aprovado;
- completa o modelo documental de ameaças e controles especializados da V1;
- mantém os limites de 07, 08 e as reservas de 10–13;
- não promove automaticamente decisões para 00/01;
- não autoriza implementação;
- não declara testes, benchmarks ou validação de segurança executados;
- registra a revisão técnica independente concluída e a aprovação humana expressa em 2026-09-24;
- libera somente a elaboração documental de `10-sessoes-tokens-e-reauth.md`;
- não autoriza execução de testes, migrations ou deploy, nem atesta prontidão produtiva.

**Estado histórico de v1.0.0:** `Aprovado documentalmente — ciclo documental do 09 concluído; gate liberado para elaboração do documento 10.`

**Estado atual:** **Aprovado** em 2026-09-25 na baseline documental coordenada 01–10; vigência conjunta conforme `10` §14.4. Os registros de aprovações anteriores permanecem históricos; implementação não autorizada.

---

# Anexo A — Registro histórico integral da parcela `0.1.1-parcial`

> **Natureza deste anexo:** preservação documental. O conteúdo abaixo é reproduzido integralmente da versão `09-seguranca-e-ameacas.md` `0.1.1-parcial`, cuja parcela de rate limiting foi aprovada expressamente em 2026-09-22. As referências históricas de gate e estado permanecem como eram naquele arquivo e não substituem o estado atual de `1.2.0-proposta`. Em caso de duplicidade de organização, a especificação integral está no corpo principal deste documento; este anexo existe para garantir ausência de perda do conteúdo parcial previamente aprovado.

# Identity and Access Server — IAS

## 09 — Segurança e ameaças: seção antecipada de rate limiting

**Status:** parcela antecipada de rate limiting aprovada expressamente; documento 09 parcial e não aprovado integralmente  
**Versão:** 0.1.1-parcial  
**Data:** 2026-09-22  
**Escopo desta entrega:** escolha do algoritmo de rate limiting necessária para completar a parcela física de 07. O restante do documento 09 não foi elaborado.

### Histórico

| Versão | Data | Registro |
|---|---|---|
| 0.1.1-parcial | 2026-09-22 | Registro da aprovação humana expressa da escolha especializada de janela móvel exata, das semânticas de §§3–5 e da exceção limitada de sequência; restante de 09 permanece não elaborado. |
| 0.1.0-parcial | 2026-09-22 | Exceção limitada à sequência 07 → 08 → 09: análise e recomendação de algoritmo de rate limiting, ainda sujeita à deliberação humana. |

## 1. Autoridade, exceção e evidências

Precedência: 00-decisoes-canônicas.md → 01-requisitos-consolidados.md → documento especializado pertinente → documento-base histórico. IAS-DEC-033 fixa quatro limites e bloqueio por falhas; IAS-DEC-053/055 fixam PostgreSQL compartilhado, réplicas substituíveis e falha fechada; IAS-DEC-054 fixa a transação local dos efeitos internos obrigatórios. 03 §14 modela RateLimitState e LoginFailureState; 04 §12 separa os controles e remete algoritmo a 09; 06 §22 remete algoritmo, cardinalidade e limpeza a 09/11. Nenhuma dessas fontes aprovou janela móvel exata.

A alternativa de janela móvel exata registrada em 07 v0.2.2 §8.1 era **condicional** e não constituiu premissa da análise. Nesta conversa, em 2026-09-22, o responsável aprovou expressamente a escolha especializada de registro de ocorrências em janela móvel exata, as semânticas de §§3–5 e a exceção limitada de sequência. Essa manifestação autoriza sincronizar a parcela afetada de 07. Não inicia nem aprova o restante de 09, não aprova 07, não libera 08, código, SQL ou migrations e não cria IAS-DEC.

Quanto ao histórico do gate: 06 v1.0.0 e o commit 6bb0675 registram a liberação histórica de elaboração de 07; o commit 7434fa0 registra a sincronização pré-07. A manifestação humana “REVISÃO HUMANA PRÉ-07 APROVADA” consta da conversa disponível. O commit, isoladamente, prova alteração no repositório, não o conteúdo de uma autorização humana. Não foi verificada autorização separada anterior à primeira elaboração de 07 após IAS-DEC-056–060. Nada aqui presume autorização retroativa.

## 2. Alternativas examinadas

| Algoritmo | Fronteira e contagem | Estado e concorrência | Avaliação para a V1 |
|---|---|---|---|
| Janela fixa | Contador por intervalo alinhado; pode admitir até dois lotes próximos à troca de intervalo | Poucas linhas e escrita barata | Simples, mas a rajada de fronteira enfraquece a leitura literal dos tetos de 15/1 minuto. Não recomendada sem deliberação que aceite essa semântica. |
| Janela deslizante ponderada | Combina contadores de intervalos adjacentes; aproxima a contagem contínua | Estado compacto; concorrência coordenável | Erro de aproximação pode admitir ou negar tentativas divergentes do teto literal. Não recomendada para a baseline sem tolerância aprovada. |
| Token bucket | Tokens repostos continuamente, com capacidade e taxa | Estado compacto; locks por sujeito | Permite rajada configurada e expressa taxa, não exatamente “N tentativas em W”. Exigiria semântica de rajada própria. |
| Registro de ocorrências em janela móvel exata | Conta ocorrências em (T − W, T]; remove a ambiguidade de troca de intervalo | Uma ocorrência por dimensão admitida, sujeita a limite, limpeza e contenção de escrita | **Escolha especializada aprovada para esta parcela**; preserva os quatro tetos sem tolerância aproximada. Custo e crescimento ainda exigem controles e teste antes da implementação. |

A aprovação da escolha autoriza sincronizar e revisar sua representação física em 07; não aprova automaticamente tabelas, índices ou o documento 07 completo. Outra abordagem exigirá nova deliberação especializada e nova revisão física.

## 3. Semântica aprovada para a parcela antecipada

**Unidade contada.** Uma requisição de login que chega ao controle produz uma tentativa por conta normalizada e uma por IP **se for admitida em ambas as dimensões**. Contas inexistentes usam a mesma normalização e uma chave protegida, sem revelar existência. Uma renovação identificável produz uma tentativa pela sessão a que o membro apresentado corresponde. Uma operação administrativa autenticada produz uma tentativa pela conta administrativa solicitante, independentemente de êxito posterior de capacidade ou autoridade sobre o alvo. Uma requisição sem identificador seguro de sessão/conta para sua dimensão não fabrica chave nem expõe existência; sua rejeição e proteções anteriores permanecem sujeitas à política dos fluxos e auditoria aplicável.

**Admissão multidimensional aprovada.** Quando mais de uma dimensão se aplica à mesma requisição, a admissão é conjunta: sob os locks correspondentes, avaliar todos os tetos antes de inserir qualquer ocorrência. Se uma dimensão já estiver saturada, recusar a requisição e não consumir quota em nenhuma das outras dimensões. Essa escolha é intencional para impedir que uma origem já limitada esgote artificialmente quotas independentes de outros sujeitos. Persistir as ocorrências correspondentes somente quando todas as dimensões aplicáveis admitirem a requisição; uma recusa posterior por outra guarda não desfaz esse consumo.

**Instante e fronteira.** Após adquirir os locks necessários, obter T do relógio do PostgreSQL, por clock_timestamp(), uma vez para a decisão. Para largura W de 15 minutos ou um minuto, contar ocorrências com T − W < occurred_at ≤ T. A ocorrência exatamente em T − W já saiu; a ocorrência em T pertence à janela. Admitir somente quando o número de ocorrências anteriores em cada dimensão aplicável for menor que seu teto. Inserir a ocorrência admitida com o mesmo T. Reavaliar tempo e guardas próximos da confirmação se a transação se alongar; não usar o instante de abertura da transação para decidir após espera. Desvio ou regressão anômala do relógio do banco precisa de detecção operacional e falha fechada quando não houver avaliação confiável; 11/13 detalham monitoramento e ensaios.

**Recusas.** Se qualquer dimensão aplicável já atingiu o teto, recusar a requisição, sem inserir ocorrência em nenhuma das dimensões neste algoritmo; auditar o excesso sem revelar conta. A tentativa que passou por todos os tetos consome as ocorrências mesmo quando credencial, bloqueio, capacidade, autoridade sobre alvo ou outra guarda posterior recusa o efeito de negócio. Essa recusa confirma apenas contagem, atualização pertinente de falhas/bloqueio e auditoria; não confirma sessão ou mutação administrativa. Requisições rejeitadas antes de alcançar o controle por envelope/origem ou impossibilidade de identificar a dimensão não consomem essa quota, mas preservam a auditoria aplicável. Nenhum rollback geral pode apagar contagem obrigatória após uma recusa de negócio. Quando a escrita de controle ou auditoria obrigatória falhar, o efeito dependente falha fechado.

Essas regras definem a semântica de segurança aprovada para esta parcela, não formato ou código HTTP. Perda da resposta após commit não desfaz ocorrência, bloqueio ou auditoria confirmados e não autoriza repetir automaticamente um efeito não idempotente. A política de reenvio/replay público pertence a 08/10; retenção de auditoria pertence a 12.

## 4. Estado, chaves e resistência a abuso

O estado autoritativo da proposta reside no PostgreSQL da instância: uma linha de coordenação por par dimensão/chave protegida e ocorrências associadas à dimensão admitida. Réplicas não mantêm contadores autoritativos locais. A cardinalidade de ocorrências vivas por sujeito e janela fica limitada pelo teto correspondente quando a admissão é serializada; a cardinalidade global de sujeitos distintos **não** fica assim limitada. Por isso, 11/13 devem dimensionar armazenamento, pool, contenção e limites operacionais, sem expulsar estado ainda necessário à segurança. Falha de capacidade/limpeza que impeça avaliar ou persistir o controle produz recusa e prontidão negativa, não fallback local.

Recomenda-se chave de sujeito derivada por HMAC com segredo exclusivo da instância, finalidade/dimensão separada e versão de chave, armazenando apenas digest e metadados mínimos. E-mail normalizado e IP em claro não entram nas tabelas de limite nem em auditoria. Troca da chave de HMAC não pode zerar quotas ou bloqueios: migração/consulta durante a janela de coexistência deve preservar todos os sujeitos ativos, ou o controle falha fechado. Custódia, formato exato, rotação e limites de informação ficam para o restante de 09 e para 11. Uma chave de IP usa endereço canônico observado na conexão, salvo quando o peer pertence a uma fronteira de proxy confiável configurada e a cadeia encaminhada puder ser validada sem ambiguidade; não confiar em header fornecido por cliente externo. Tratamento de IPv4/IPv6, proxies múltiplos e spoofing requer especificação e ensaio antes de implementação.

Inserções e índices devem evitar varredura global para cada decisão. Sob o lock do sujeito, remover ocorrências vencidas em lotes e consultar apenas as da dimensão/chave em sua janela. Limpeza de fundo também usa a ordem de locks do protocolo e revalida expiração antes de apagar; não remove linha de sujeito que uma transação ainda utiliza. Não há garantia de que índice, HMAC ou limpeza tornem seguro um volume arbitrário de sujeitos hostis. Medir cardinalidade, escrita, retenção e recuperação com carga e abuso em 13; definir limites de operação e alarmes em 11/12. Auditoria de excesso deve ser durável e minimizada sem transformar segredo ou digest em evento.

## 5. Coordenação concorrente proposta

Sob READ COMMITTED com locks explícitos — isolamento proposto em 07, ainda sem validação executável — calcular as dimensões aplicáveis, ordenar pares (dimension, digest) por regra binária estável e processar um par por vez. Para cada sujeito ausente, tentar criação que não aborte a transação por conflito, aguardar a concorrente se necessário e bloquear a linha confirmada; se a limpeza a removeu, repetir criação e lock do **mesmo** par antes de avançar. Duas requisições com conta/IP recebidos em ordem inversa seguem a mesma ordem normalizada. Não criar todos os pares antes de bloqueá-los. Só após todos os sujeitos, criar/bloquear LoginFailureState quando aplicável. Uma limpeza que toca ambos não inverte essa ordem nem retém lock posterior enquanto espera anterior.

Com os locks mantidos, capturar T, limpar ocorrências vencidas dos pares bloqueados, contar, decidir conjuntamente todos os tetos e inserir ocorrências apenas se todos admitirem. Persistir no mesmo commit os controles e auditoria obrigatórios e, em sucesso, o efeito de negócio. Se uma guarda posterior recusar, confirmar contagem e auditoria sem efeito de negócio. Reavaliação temporal não libera locks para reler estado sem proteção. Erro transitório de deadlock/serialização pode reiniciar **toda** a transação com limite e nova avaliação; não repetir após commit ambíguo por inferência. Falha de persistência ou de avaliação impede sucesso e resulta em falha fechada. Esse protocolo especializado e a ordem global com conta, sessão e autorização devem ser sincronizados e revisados fisicamente em 07; não são declarados testados aqui.

A limpeza concorre somente sob o mesmo lock do sujeito: revalida T, remove ocorrências fora da retenção aprovada e só considera remover o sujeito depois de confirmar que não há ocorrência necessária nem operação que dependa da linha. Uma inserção que aguardou limpeza deve bloquear ou recriar a linha antes de decidir. Retenção mínima das ocorrências de limite: até que não participem mais de nenhuma janela; margem operacional, purga e auditoria são de 11/12. O controle de dez falhas consecutivas permanece distinto da quota por intervalo; seu reset e bloqueio seguem 04/10 e não são apagados pela limpeza do rate limiting.

## 6. Impacto da escolha aprovada em 07 e demais módulos

| Parcela de 07 a sincronizar após a deliberação | Efeito da escolha recomendada |
|---|---|
| §§1, 3/3.1 | Inventário completo, nomes, nulabilidade, PK/FK/UQ/CHECK dos sujeitos e ocorrências; distinguir constraints de guardas transacionais. |
| §§8.1–8.2 | Predicado (T − W, T], unidade por dimensão, criação/lock de sujeito, relação com LoginFailureState, contagem de recusas e limpeza. |
| §§11.1–11.3 | Ordem global, transações de sucesso/recusa, chaves ausentes, concorrência conta/IP, expiração durante espera, deadlock, falha antes/depois de commit e limpeza concorrente. |
| §12 | Índices da consulta e da purga, cardinalidade, custo de escrita e retenção. |
| §§14–15 | Rastreabilidade, pendências e gate físico após nova revisão; aprovação de algoritmo não equivale à aprovação do 07. |

O restante de 09 ainda precisa tratar segurança e ameaças fora desta parcela, inclusive detalhes criptográficos de chave protegida, IP/proxy, enumeração e abuso de recursos. 11 define operação e capacidade; 12 define catálogo e retenção de auditoria; 13 mede concorrência, carga, segurança e falhas com PostgreSQL real. Nenhum SQL, migration, benchmark ou teste foi executado nesta entrega.

## 7. Deliberação registrada e gate

**Deliberação expressa recebida:** o responsável aprovou nesta conversa, em 2026-09-22, a escolha especializada de registro de ocorrências em janela móvel exata, as semânticas de §§3–5 e a exceção limitada de sequência. A aprovação é restrita a essa parcela de 09; não conclui nem aprova o documento 09 integral.

**Gate seguinte:** a parcela afetada foi sincronizada em 07 v0.2.3 como proposta física, sujeita a revisão e aprovação documental humana específica da versão completa. A sincronização não aprova 07, não conclui 09, não libera 08 nem autoriza código, SQL ou migrations. A autorização de implementação é ato posterior e distinto.

