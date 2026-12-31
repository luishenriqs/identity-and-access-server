# Identity and Access Server — IAS

## Arquitetura e integrações

**Status do documento:** Aprovado  
**Versão:** `1.3.1-proposta`  
**Data:** 2026-09-25  
**Data de aprovação histórica anterior:** 2026-09-22  
**Autoridade superior:** `00-decisoes-canônicas.md` e `01-requisitos-consolidados.md`  
**Escopo:** arquitetura lógica e de implantação da V1, integrações, fontes de verdade, consistência, distribuição de estado e modos arquiteturais de falha

**Registro da aprovação coordenada — 2026-09-25:** aprovado o conteúdo integral desta versão na baseline 01–10, sem alteração técnica. O identificador de versão revisado, inclusive o sufixo `-proposta`, é preservado para rastreabilidade e não indica o estado atual. Menções à proposta, à revisão ou à aprovação pendente nos registros anteriores documentam o ciclo encerrado; o estado vigente é **Aprovado**, conforme `10` §14.4. A aprovação abrange as especializações técnicas revisadas, sem reclassificá-las retroativamente como decisões humanas da rodada preparatória.

**Pacote final de sincronização — 2026-09-25:** Q01 foi incorporada em 01–09; Q07 em 08; CSRF e digest de refresh em 07/09. TTL de serviço e `expires_in` preservados. Esta versão está **Aprovada** por autorização expressa do responsável pelo projeto em 2026-09-25, após conclusão da revisão técnica independente com aprovação recomendada, conforme informado pelo responsável. A aprovação humana coordenada de 01–10 estabelece sua vigência documental conjunta; implementação não autorizada. Versões e evidências em `10` §§14.4–14.7.

**Registro histórico de REV-10-009/010 (2026-09-24; não descreve o pacote atual):** `1.2.0-proposta` é proposta, não aprovada. A versão anterior `1.1.1` e seus registros de aprovação permanecem históricos; não aprovam esta revisão. A sincronização de TTL de serviço está escrita no pacote 01 v2.4.0-proposta, 02 v2.2.0-proposta, 04 v2.2.0-proposta, 06 v1.2.0-proposta, 08 v0.3.0-proposta, 09 v1.1.0-proposta e 10 v0.3.0-proposta, subordinada a `00` v4.3.0, à consolidação proposta em `01` e a 10-Q02 humana. O fluxo obrigatório é: correção documental do pacote → revisão técnica do pacote completo → aprovação humana coordenada das versões alteradas → vigência conjunta. Até esse gate, as alterações não são baseline aprovada. Ver `10` §§14.4–14.6. As demais integrações de Q01, Q07, refresh e CSRF não são executadas nesta revisão; não há autorização de implementação.

### Histórico de versões

| Versão | Data | Síntese |
|---|---|---|
| `1.3.1-proposta` | 2026-09-25 | Parecer complementar de refresh: classificação técnica por reapresentação/janela não comprova legitimidade; alinhamento com 00 IAS-DEC-029 e 10 §6.2, preservando políticas. Proposta sob o mesmo gate coordenado. |
| `1.3.0-proposta` | 2026-09-25 | IAS-REV-GLOBAL-001–005: Q01 no efeito transacional e encaminhamentos; arquitetura preservada. Proposta sujeita a nova revisão global e aprovação humana coordenada; sem autorização de implementação. |
| `1.2.0-proposta` | 2026-09-24 | Sincronização especializada do TTL na emissão de serviço em §15 com 10-Q02; REV-10-009. Arquitetura e guardas preservadas. Proposta sujeita a revisão e aprovação humana coordenada; aprovação anterior não transferida. |
| `1.1.1` | 2026-09-22 | Correção editorial de fontes e rastreabilidade de `IAS-DEC-056` a `IAS-DEC-060`; arquitetura e aprovação original preservadas. |
| `1.1.0` | 2026-09-22 | Sincronização arquitetural com `IAS-DEC-056`–`IAS-DEC-060`: stack PostgreSQL, baseline física, rotação própria, idempotência e contingência; aprovação de 1.0.0 preservada, gate pré-07 sujeito a revisão humana. |
| `1.0.0` | 2026-09-22 | Aprovação expressa do responsável após revisão documental completa; `REV-06-001` a `REV-06-011` corrigidos, sem achado arquitetural bloqueante. Aprovação exclusivamente documental, sem validação executável; gate liberado somente para elaboração documental de 07. |
| `0.1.0` | 2026-09-22 | Primeira versão completa após aprovação de Q59, Q62 e Q67 e promoção em `IAS-DEC-053` a `IAS-DEC-055`. |
| `0.2.0` | 2026-09-22 | Revisão técnica de fluxos, fontes de verdade, falhas após commit e rastreabilidade; estado candidato preservado. |
| `0.2.1` | 2026-09-22 | Explicitação da durabilidade dos controles de abuso e auditoria nas tentativas recusadas; parecer e rastreabilidade sincronizados. |
| `0.2.2` | 2026-09-22 | Fluxo arquitetural de autenticação de serviço e sua rastreabilidade completados; metadados sincronizados, sem nova decisão ou mudança do estado candidato à revisão. |

---

## 1. Finalidade

Este documento define onde as responsabilidades da V1 do IAS executam, como seus componentes se relacionam, quais estados são compartilhados, quais dependências são obrigatórias e como navegador, frontend, aplicação consumidora, PostgreSQL e mecanismos operacionais se integram.

Este documento não define schema físico, SQL, rotas, payloads, política completa de ameaças, formato físico de configuração ou procedimentos executáveis de operação. Esses assuntos permanecem nos documentos `07` a `13`.

A validação realizada nesta versão é documental. Não existe evidência executada de desempenho, disponibilidade, segurança ou prontidão produtiva.

---

## 2. Autoridade e hierarquia

A precedência aplicável é:

1. `00-decisoes-canônicas.md`;
2. `01-requisitos-consolidados.md`;
3. este documento para arquitetura e integrações;
4. backlog, plano mestre e `README.md`;
5. documento-base histórico.

Foram consultados integralmente:

- documento-base de arquitetura e proposta;
- `00-decisoes-canônicas.md`, incluindo `IAS-DEC-053` a `IAS-DEC-060` na versão vigente;
- `01-requisitos-consolidados.md`;
- `02-casos-de-uso-e-atores.md`;
- `03-entidades-e-relacionamentos.md`;
- `04-estados-e-transicoes.md`;
- `05-modelo-de-autorizacao.md`.

Este documento detalha decisões superiores sem criar nova decisão de produto, segurança ou comportamento.

---

## 3. Escopo

### 3.1 Conteúdo estabelecido

Este documento estabelece:

- arquitetura lógica do executável IAS;
- fronteiras entre componentes internos;
- topologia com uma ou múltiplas réplicas;
- dependências obrigatórias e fontes de verdade;
- distribuição de estado e comportamento após reinício;
- fluxos arquiteturais de autenticação, renovação, logout, administração, serviço e JWKS;
- fronteiras de confiança;
- coordenação interna, consistência e falha parcial;
- integração arquitetural com segredos, auditoria, observabilidade, backup e restore;
- disponibilidade, readiness, escalabilidade e isolamento por instância.

### 3.2 Conteúdo reservado

| Documento | Detalhamento reservado |
|---|---|
| `07-esquema-do-banco.md` | tabelas, colunas, tipos, constraints, índices, isolamento, bloqueios, SQL e migrations |
| `08-contratos-da-api.md` | rotas, métodos, schemas, respostas, erros, paginação e contrato de idempotência |
| `09-seguranca-e-ameacas.md` | ameaças, headers confiáveis, spoofing, algoritmos de rate limiting, CORS/CSRF detalhados e hardening |
| `10-sessoes-tokens-e-reauth.md` | concorrência e semântica detalhada de sessão, cookie, token e renovação |
| `11-provisionamento-e-configuracao.md` | formato de configuração, segredos, proxies, comandos, deploy, bootstrap e recuperação operacional |
| `12-observabilidade-auditoria-e-retencao.md` | catálogo e schema de eventos, retenção, exportação, métricas, traces e alertas |
| `13-testes-e-validacao.md` | evidências executáveis, carga, concorrência, falhas, segurança, backup e restore |

### 3.3 Proibições de antecipação

Este documento não introduz multi-tenancy, microservices internos, Redis obrigatório, fila, event bus, Kafka, CQRS, event sourcing, outbox externo, transação distribuída, Kubernetes obrigatório, service mesh, multi-região, introspecção, reautenticação, MFA, SSO, OAuth social, painel, SDK ou CLI dedicada.

---

## 4. Premissas arquiteturais

1. Cada aplicação consumidora possui uma instância exclusiva do IAS.
2. Cada instância possui deploy, banco, contas, sessões, autorização, segredos, chaves, configuração e ciclo de atualização próprios.
3. A V1 não possui `tenant`, `tenant_id` nem estado compartilhado entre instâncias.
4. O IAS é serviço independente e não incorpora estado ou regra contextual de domínio.
5. Sessões são persistentes e stateful; access tokens são assinados e curtos.
6. A API consumidora valida tokens localmente nas operações comuns.
7. Renovação é controlada pelo IAS e não é entregue à API consumidora.
8. Introspecção e reautenticação estão fora da V1.
9. A implementação inicial usa Go, `net/http`, PostgreSQL, REST/HTTPS/JSON, ES256, OpenAPI e Problem Details.
10. O PostgreSQL é o único mecanismo obrigatório de estado compartilhado da V1.

---

## 5. Visão geral da arquitetura

O IAS será implementado como um único artefato modular. Os componentes descritos são fronteiras lógicas dentro do executável, não microservices autônomos.

```mermaid
flowchart TB
    B["Navegador e frontend"]
    A["API consumidora"]
    E["Proxy ou balanceador"]
    I["Réplicas do IAS"]
    P[("PostgreSQL da instância")]
    S["Mecanismo de segredos"]
    O["Infraestrutura de observabilidade"]

    B -->|"login, renovação e logout"| E
    B -->|"access token"| A
    A -->|"integração autenticada"| E
    E --> I
    I --> P
    I --> S
    I -.->|"telemetria sem autoridade"| O
```

O PostgreSQL contém o estado autoritativo ou durável pertencente ao IAS. O mecanismo de segredos contém material que não deve residir no banco. A observabilidade externa recebe sinais, mas não é fonte de verdade para efetivação.

---

## 6. Contexto e fronteiras de confiança

### 6.1 Navegador e frontend

O navegador é ambiente não confiável. O frontend poderá manter access token apenas em memória e enviará credenciais e cookie de renovação diretamente ao IAS. Nenhuma entrada do cliente é tratada como autoridade sem validação.

### 6.2 Proxy ou balanceador

O proxy termina ou encaminha HTTPS conforme o ambiente. Informações de IP encaminhadas somente são confiáveis quando a origem imediata pertence à fronteira configurada de infraestrutura confiável. A política concreta será definida em 09 e 11.

### 6.3 API consumidora

A API consumidora confia em access tokens apenas após validação local completa com configuração confiável e JWKS. Ela é autoridade exclusiva sobre estado e regra contextual de domínio.

### 6.4 Operador e mecanismos operacionais

O operador controla provisionamento, migrations, bootstrap, configuração, segredos, chaves, backup e restore. Acesso operacional não cria bypass implícito nas APIs administrativas humanas.

### 6.5 Dependências externas

PostgreSQL e mecanismo de segredos pertencem à fronteira operacional da instância. Coletores de observabilidade são consumidores externos de telemetria e não participam da autorização nem da transação de negócio do IAS.

---

## 7. Componentes internos do IAS

| Componente lógico | Responsabilidade | Estado autoritativo |
|---|---|---|
| Entrada HTTP | TLS encaminhado, limites gerais, correlação, roteamento `net/http`, CORS e origem no nível aprovado | nenhum |
| API humana pública | login, renovação, logout e alteração autenticada de senha | PostgreSQL por serviços internos |
| API administrativa | contas, credenciais, sessões, papéis e capacidades sob autorização atual | PostgreSQL |
| API de integração | autenticação de serviço e integrações permitidas | PostgreSQL |
| API operacional | liveness, readiness e superfícies operacionais protegidas | estado derivado das dependências |
| Serviço de identidade e credenciais | contas, normalização, aptidão e credenciais | PostgreSQL; pepper externo quando configurado |
| Serviço de sessão e renovação | sessão, família, membro, rotação, revogação e limites | PostgreSQL |
| Serviço de autorização | catálogos, vínculos, cálculo, versão, autoridade e último administrador | PostgreSQL |
| Serviço de tokens | projeção e assinatura de tokens humanos e de serviço | PostgreSQL para metadados; chave privada externa |
| Publicador JWKS | projeção exclusiva do material público vigente | derivado de material autorizado da instância |
| Proteção contra abuso | rate limiting, falhas consecutivas e bloqueios | PostgreSQL |
| Coordenador transacional | fronteira única de efetivação dos efeitos internos | PostgreSQL |
| Auditoria interna | preservação durável do evento obrigatório | PostgreSQL |
| Observabilidade | logs, métricas e traces minimizados | não autoritativo externamente |
| Adaptador de persistência | acesso explícito e transacional ao PostgreSQL | não cria fonte paralela |
| Adaptador de segredos | obtenção controlada de material secreto | mecanismo externo por instância |

Dependências entre componentes deverão ser explícitas. Camadas HTTP não acessarão tabelas diretamente, e adaptadores não decidirão políticas de produto.

---

## 8. Topologia de implantação

Uma instância admite:

- uma ou múltiplas réplicas do mesmo artefato IAS;
- proxy ou balanceador externo;
- um PostgreSQL lógico exclusivo da instância;
- um mecanismo externo de segredos exclusivo ou devidamente isolado;
- coletores externos opcionais de telemetria;
- processo separado e controlado para migrations e comandos operacionais do mesmo artefato.

Não há requisito de sticky session. Qualquer réplica apta deve processar requisições porque o estado crítico é compartilhado.

Escala horizontal adiciona réplicas HTTP, mas não replica estado autoritativo em memória. A arquitetura física de alta disponibilidade do PostgreSQL pertence à infraestrutura e deverá respeitar RPO, RTO e consistência aprovados.

---

## 9. Persistência e fontes de verdade

| Categoria | Fonte de verdade da V1 |
|---|---|
| Conta, credencial e estados | PostgreSQL |
| Papéis, capacidades, vínculos e `authorization_version` | PostgreSQL |
| Sessão, família e membros de renovação | PostgreSQL |
| Cliente e digest de credencial de serviço | PostgreSQL |
| Idempotência com efeito observável | PostgreSQL |
| Auditoria obrigatória | PostgreSQL |
| Rate limiting, falhas e bloqueios | PostgreSQL |
| Estado CSRF que exija compartilhamento | PostgreSQL |
| Metadados de chaves e configuração, quando persistidos pelo IAS | PostgreSQL; a materialização física não é imposta aqui |
| Chave privada, pepper e segredos operacionais | mecanismo externo de segredos |
| Perfil, propriedade e direitos de domínio | banco da aplicação consumidora |
| Access token, token de serviço, CSRF e JWKS | artefatos derivados ou transitórios, não bancos paralelos |
| Logs, métricas e traces exportados | sinais operacionais, não fonte de efetivação |

Não existe foreign key entre os bancos do IAS e da aplicação. `sub` é a correlação lógica.

---

## 10. Estado compartilhado e execução distribuída

São proibidos como estado exclusivamente local:

- sessão válida ou revogada;
- token de renovação usado, sucessor ou detecção de reutilização;
- autorização atual e sua versão;
- limites simultâneos;
- resultado idempotente recuperável;
- auditoria obrigatória;
- contador, janela ou bloqueio de abuso;
- estado CSRF cuja correção dependa de compartilhamento.

Memória local poderá conter apenas:

- configuração não secreta já validada, quando sua reconstrução for segura;
- material público derivado para resposta JWKS;
- chave privada carregada por integração segura, sem torná-la recuperável por outra réplica;
- caches que possam ser descartados sem mudar autorização, segurança ou resultado observável;
- buffers de telemetria que não substituam auditoria durável.

Após reinício, a réplica reconstrói seu estado não autoritativo e volta a ficar pronta somente após validar suas dependências. Reinício não zera bloqueios, sessões, rotações ou idempotência.

---

## 11. Fluxo de autenticação

```mermaid
sequenceDiagram
    participant B as Navegador
    participant I as IAS
    participant P as PostgreSQL
    participant K as Segredos

    B->>I: Credenciais e contexto normal ou administrativo
    I->>P: Estado compartilhado de abuso e credencial
    I->>I: Verificação Argon2id e políticas
    I->>K: Preparar assinatura e artefatos necessários
    I->>P: Efetivação transacional
    Note over I,P: revalidação, sessão, renovação, limites, auditoria e revogações aplicáveis
    I-->>B: Access token e cookie protegido após commit
```

O cálculo de hash poderá ocorrer fora da transação longa, mas a efetivação deverá revalidar as condições que não podem mudar concorrentemente. A forma física será definida em 07 e 10.

A consulta preliminar de abuso e credencial não consome limite por si só. O resultado obrigatório da tentativa, inclusive falha de autenticação, incremento de falhas, bloqueio aplicável e evento de auditoria, precisa ser coordenado e persistido antes da resposta. Um login recusado não cria sessão; a transação que registra a recusa não é rollback da tentativa apenas porque a autenticação falhou. Se o controle obrigatório não puder ser avaliado ou persistido, aplica-se a falha fechada de `IAS-DEC-055`.

O IAS prepara o segredo opaco de renovação e garante a disponibilidade da assinatura antes de confirmar a sessão. A projeção do access token deve refletir o estado e as revogações efetivamente coordenados; se a assinatura preparada deixar de corresponder ao estado final, a operação não confirma. Falha na preparação impede o commit. Falha de entrega depois do commit não desfaz os efeitos e não autoriza recriar a sessão ou revelar novamente o segredo por inferência; o tratamento seguro e o contrato de recuperação ficam em 08 e 10.

Login administrativo cria sessão administrativa distinta. Sessão normal não é convertida nem autoriza administração.

---

## 12. Fluxo de renovação

1. O navegador chama diretamente o IAS com cookie protegido e defesa CSRF aplicável.
2. O IAS avalia rate limiting compartilhado.
3. O IAS localiza sessão, família e membro pelo estado persistido.
4. O IAS verifica conta, credencial, categoria, expirações e autorização atual aplicável.
5. O IAS prepara o segredo sucessor e garante disponibilidade da assinatura sem consumi-los como estado autoritativo local.
6. Consumo do membro anterior, criação do sucessor pelo digest, atualização da sessão, detecção de reutilização, auditoria e efeitos obrigatórios são coordenados em uma transação.
7. A projeção e a assinatura devem corresponder ao estado final coordenado. Falha antes do commit impede a renovação; artefatos são entregues somente após commit, segundo 08 e 10.

Requisições concorrentes não dependem de lock local ou coordenação entre processos. A janela aprovada de cinco segundos e o erro seguro não autorizam reemissão do mesmo segredo.

Falha após commit e antes da entrega não restaura o membro consumido nem permite reemitir o sucessor. A classificação técnica do retry e da falha de entrega permanece em 10 §6, sem reconhecer legitimidade apenas pelo intervalo de reapresentação; nenhuma recuperação pode enfraquecer uso único ou a regra da janela técnica.

---

## 13. Fluxo de logout e revogação

No logout, o IAS revoga a sessão e invalida sua família de renovação antes de confirmar sucesso, preservando auditoria obrigatória. O frontend remove seu estado local.

Revogação administrativa, alteração de senha, credencial comprometida, desabilitação de conta e perda de privilégios administrativos aplicam os efeitos definidos em 00–05.

A decisão humana 10-Q01 encerrou Q46: a transição administrativa `active → disabled` da credencial de senha revoga todas as sessões ativas da conta, normais e administrativas, e suas `RefreshTokenFamily`, impede novos logins e refreshes e confirma credencial, revogações e auditoria obrigatória na mesma transação PostgreSQL. Não altera `account_status`; access tokens já emitidos podem continuar aceitos pela validação local da aplicação consumidora até `exp`. O estado e o motivo `credential_disabled` permanecem distintos de `compromised`/`credential_compromised`. Ver `10` §8.1; integração proposta sob o gate coordenado. O efeito usa o estado compartilhado e não depende de chamada à aplicação consumidora para completar a revogação. O access token já emitido poderá continuar aceito pela API consumidora somente até sua expiração curta; a V1 não introduz introspecção.

Se a revogação não puder ser persistida, o IAS não declara conclusão e nega operações dependentes do estado afetado.

---

## 14. Fluxos administrativos

Endpoints administrativos executam no próprio IAS e exigem sessão administrativa, token com audiência administrativa, conta e artefatos aptos, capacidade exata, políticas e controles gerais.

O fluxo lógico é:

1. estabelecer contexto administrativo válido;
2. verificar capacidade da operação antes de revelar alvo;
3. carregar autoridade e estado atuais;
4. calcular todos os alvos e efeitos diretos e indiretos;
5. verificar delegação, representação e último administrador;
6. efetivar todos os efeitos internos e auditoria na mesma transação;
7. responder somente após conclusão obrigatória.

Identidade de serviço não adquire administração humana. Não existe processamento parcial por conta.

---

## 15. Autenticação de serviço

A aplicação consumidora apresenta `client_id` e segredo exclusivamente em comunicação servidor a servidor. O IAS aplica a proteção contra abuso aprovada, com estado obrigatório de rate limiting e abuso compartilhado no PostgreSQL. Verifica o digest persistido, a aptidão do cliente e da credencial, a audiência e os escopos permitidos para emitir token de serviço ES256 com TTL configurável por instância: padrão de cinco minutos, mínimo de um minuto e máximo de dez minutos, conforme 01 IAS-REQ-DEC-015/022 e 10-Q02. A alteração depende do gate coordenado de 10 §14.4; não cria sessão nem refresh de serviço.

A validação preliminar pode anteceder a transação longa. Na efetivação, o IAS revalida os estados e invariantes sujeitos a concorrência e coordena, em uma única transação PostgreSQL, os efeitos internos obrigatórios aplicáveis, em especial controles de abuso e auditoria das tentativas bem-sucedidas ou recusadas. Para uma emissão bem-sucedida, a assinatura necessária deve estar disponível e coerente com o resultado validado antes da confirmação; falha na preparação ou assinatura impede o commit dessa emissão e o sucesso. Uma tentativa recusada preserva seus efeitos obrigatórios de abuso e auditoria sem emitir token. O token preparado somente é entregue depois do commit e não pode ser entregue caso a transação falhe. Falha de entrega após o commit não desfaz controles de abuso ou auditoria já persistidos. O contrato HTTP e de retry permanece em 08, 09 e 10 conforme aplicável, sem política de recuperação inferida aqui.

Token de serviço:

- não cria sessão humana;
- não usa cookie de renovação humano;
- não cria mecanismo de renovação;
- não herda capacidades de conta;
- não administra contas na V1;
- é validado conforme audiência e escopos próprios;
- não substitui access token humano.

Rede privada, allowlist ou mTLS poderão ser controles adicionais futuros ou ambientais, mas não substituem a autenticação aprovada nem são requisitos desta versão.

---

## 16. Integração com a aplicação consumidora

A integração mantém quatro responsabilidades separadas:

1. navegador autentica diretamente no IAS;
2. frontend chama a API consumidora com access token em memória;
3. API consumidora valida o token localmente e aplica a regra de domínio;
4. aplicação consumidora usa identidade de serviço para integrações servidor a servidor protegidas.

O perfil de domínio é criado ou atualizado idempotentemente no banco consumidor usando `sub`. Falha desse banco não remove automaticamente a conta do IAS. A aplicação impede acesso dependente do perfil até concluir sua regra.

Não há transação distribuída, evento externo automático, outbox ou reconciliação automatizada na V1.

---

## 17. Access tokens e validação local

O serviço de tokens projeta o contexto normal ou administrativo aprovado e assina JWT JWS ES256 com `kid`. Claims seguem `IAS-DEC-030` e `IAS-DEC-044`, com minimização, ordenação determinística e representação integral.

A API consumidora mantém configuração confiável de emissor, audiência, tipo e algoritmo. Ela resolve a chave pública por `kid`, valida assinatura e claims obrigatórios e somente então compõe a autorização contextual.

Alterações de autorização afetam renovações posteriores. Tokens já emitidos preservam a janela máxima aprovada. A aplicação não chama o IAS em cada requisição comum.

---

## 18. JWKS e distribuição de chaves

O publicador JWKS expõe somente material público vigente da instância. Chaves privadas nunca são retornadas nem persistidas no banco.

Consumidores:

- respeitam cache máximo de cinco minutos;
- atualizam em `kid` desconhecido;
- preservam lista positiva de algoritmo;
- rejeitam quando não encontram chave compatível após atualização segura.

Rotação ordinária mantém a chave anterior pelo período aprovado. Rotação emergencial poderá removê-la imediatamente. O procedimento de ativação coordena metadados persistidos e disponibilidade segura do segredo sem transação distribuída.

A materialização dos metadados de `SigningKey` permanece em 07 e 11, conforme 03. Se houver metadados persistidos, o PostgreSQL é sua fonte autoritativa; a configuração não secreta segue a fonte aprovada em `IAS-DEC-038`. Material público derivado pode ser servido durante falha do PostgreSQL somente se sua vigência e integridade forem demonstráveis; JWKS disponível não declara readiness geral. Ausência de material público confiável impede sua publicação.

---

## 19. Coordenação, consistência e concorrência

### 19.1 Fronteira de efetivação

Uma transação PostgreSQL única contém todos os efeitos internos obrigatórios da operação. A unidade exata depende do caso de uso, mas não pode excluir efeito necessário apenas para reduzir a transação.

| Operação | Efeitos coordenados principais |
|---|---|
| Login | sessão, família, membro, limites simultâneos, revogações aplicáveis, abuso e auditoria |
| Tentativa de login recusada | controles de abuso, falhas e bloqueio aplicáveis, auditoria obrigatória; nenhuma sessão criada |
| Autenticação de serviço | controle de abuso aplicável, estado e aptidão atuais de cliente e credencial, audiência e escopos permitidos, auditoria obrigatória; emissão somente após preparação criptográfica, sem sessão humana |
| Renovação | consumo, sucessor, sessão, reutilização, abuso e auditoria aplicável |
| Alteração própria de senha com sessão autora preservada | verificador da credencial, `Session` autora e mesma `RefreshTokenFamily`, consumo do membro corrente, exatamente um sucessor ligado ao predecessor, revogação das demais sessões exigidas e auditoria; tudo na mesma transação |
| Substituição de senha sem sessão preservada | credencial, revogações e auditoria aplicável |
| Desabilitação administrativa de credencial (10-Q01) | autoridade e guardas ordinárias, credencial, todas as sessões ativas da conta (normais e administrativas), famílias correspondentes e auditoria obrigatória; sem confirmação parcial e sem mudar account_status |
| Substituição administrativa | autoridade, credencial, revogações, idempotência e auditoria |
| Logout/revogação | sessão, família, membros e auditoria |
| Mudança de autorização | autoridade atual, alvos, último administrador, vínculos, versões, revogações e auditoria |
| Operação composta | todos os alvos e efeitos, sem confirmação parcial |
| Consulta auditável | evento durável antes da entrega dos dados |

Preparação de hash, cálculo de conjuntos, geração de segredo opaco e acesso a material criptográfico podem anteceder a transação, mas não substituem a revalidação coordenada da autoridade, dos alvos e dos invariantes antes do commit. Artefatos de resposta obrigatórios devem estar disponíveis e coerentes com o estado efetivado antes de confirmar; a entrega HTTP ocorre depois. Falha de entrega após commit é ambígua para o cliente e não implica rollback nem repetição automática dos efeitos.

Na autenticação de serviço, a verificação preliminar também não substitui a revalidação transacional do estado e da aptidão do cliente e da credencial, nem da audiência e dos escopos permitidos. Falha de qualquer efeito interno obrigatório impede sucesso; token preparado não é entregue se a transação não confirmar.

### 19.2 Limites da decisão

Este documento não escolhe nível de isolamento, ordem física de locks, constraint, `SELECT FOR UPDATE`, retry ou SQL. O documento 07 deverá demonstrar que a concretização preserva autoridade na efetivação, invariantes concorrentes e ausência de sucesso parcial.

A camada de runtime acessará PostgreSQL por `pgx/v5` com `pgxpool`, usando SQL explícito e parametrizado, sem ORM principal; `golang-migrate/migrate` executará migrations versionadas separadamente (`IAS-DEC-056`). A baseline física aprovada para 07 é UUIDv7 gerado pela aplicação em `uuid`, timestamps `timestamptz` tratados como UTC e integridade relacional explícita, inclusive garantia estrutural da credencial de serviço corrente (`IAS-DEC-057`). Tabelas, constraints, índices, SQL e migrations concretas permanecem em 07.

### 19.3 Recursos externos

Banco consumidor, mecanismo de segredos e coletor externo não participam da transação PostgreSQL. Operações com segredos deverão usar estados preparatórios e ativação segura definidos posteriormente. Telemetria externa poderá ser reenviada, mas não substitui auditoria durável.

---

## 20. Idempotência no nível arquitetural

Operações classificadas como idempotentes vinculam chave, operação, solicitante e resultado persistido. A reserva ou conclusão do registro deve ser coordenada com os efeitos internos para impedir repetição ou recuperação indevida.

Recuperar resultado exige identidade, sessão e autorização atuais pertinentes. A chave não é credencial. Autorrevogação impede recuperação pela sessão encerrada.

`IAS-DEC-059` fixa registro durável no PostgreSQL, unicidade lógica solicitante + operação + chave na validade, fingerprint seguro, estado de processamento, resultado/referência minimizada e TTL padrão de 24 horas. Reserva/conclusão concorrentes seguem a fronteira dos efeitos obrigatórios, sem duplicação. Não persistir segredos, tokens/cookies completos ou corpo HTTP completo indiscriminado. Schema e coordenação concreta em 07; replay, conflito e contrato HTTP em 08; segurança do fingerprint em 09.

---

## 21. Segurança web no nível arquitetural

Navegador e IAS operam no mesmo contexto de site e, preferencialmente, em origens HTTPS distintas sob o mesmo domínio registrável. A V1 não suporta implantação cross-site que exija `SameSite=None`.

O cookie de renovação permanece host-only, `HttpOnly`, `Secure`, `SameSite=Lax` e com caminho restrito. Operações modificadoras autenticadas por cookie exigem origem válida e token CSRF vinculado à sessão. CORS usa allowlist exata.

O proxy não é autoridade implícita. Sua confiança é configurada por instância e detalhada em 09/11.

---

## 22. Rate limiting e proteção contra abuso

Os valores de `IAS-DEC-033` permanecem normativos. Contadores, janelas e bloqueios são compartilhados pelo PostgreSQL entre todas as réplicas.

Se a avaliação ou persistência do controle obrigatório falhar:

- login, renovação ou operação administrativa dependente é recusada;
- não existe fallback autoritativo para memória local;
- a prontidão é negativa;
- o IAS não declara bloqueio, desbloqueio ou consumo de limite sem persistência.

O identificador de conta normalizado nunca é revelado pela resposta. IP é sinal sujeito à fronteira de proxy confiável. Algoritmo, cardinalidade, limpeza e proteção contra spoofing pertencem a 09 e 11.

---

## 23. Auditoria e observabilidade

Auditoria obrigatória é estado durável do IAS no PostgreSQL. Escrita administrativa não confirma e consulta auditável não entrega dados antes da preservação do evento requerido. Em contenção de segurança persistível cujo caminho normal de auditoria falhe, efeito de segurança/revogação e registro contingencial mínimo no próprio PostgreSQL confirmam na mesma transação (`IAS-DEC-060`). Se PostgreSQL não confirmar escrita, não há revogação concluída nem evidência durável prometida; operações dependentes falham fechadas e readiness é negativa. O registro contingencial não cria segunda infraestrutura; schema em 07 e reconciliação/operação em 12.

Logs, métricas e traces são sinais operacionais minimizados. A exportação externa ocorre fora da transação. Falha do coletor não impede sucesso quando o evento obrigatório já está durável.

Todas as réplicas propagam ou geram `request_id`. Telemetria deverá permitir distinguir réplica, operação, latência, erro, autenticação, renovação, rate limiting e pool do banco sem usar dados sensíveis como labels de alta cardinalidade.

Catálogo, retenção, pseudonimização, acesso e mecanismos de exportação pertencem a 12.

---

## 24. Segredos e material criptográfico

Chaves privadas, peppers e segredos operacionais ficam fora do banco, do repositório, dos logs e das respostas. Cada instância usa namespace, configuração e ciclo próprios.

O IAS falha rapidamente quando segredo obrigatório está ausente ou inválido. Réplica sem material necessário para emitir tokens não fica pronta para receber tráfego dependente dessa emissão.

Geração, rotação, ativação e retirada são auditadas. Não existe transação distribuída com o mecanismo de segredos; a ativação somente ocorre após material e metadados necessários estarem coerentes.

---

## 25. Backup, restore e recuperação

O backup do PostgreSQL e a proteção independente dos segredos deverão permitir cumprir RPO de 15 minutos e RTO de duas horas, sujeitos a validação executada.

Restore não poderá:

- reativar silenciosamente sessão revogada;
- restaurar credencial substituída, desabilitada ou comprometida como válida;
- publicar chave retirada sem decisão segura;
- reduzir autorização ou auditoria a estado incoerente.

Se a preservação segura da revogação de sessões não puder ser demonstrada, o procedimento conservador invalida sessões. Se a condição de credenciais ou chaves não puder ser garantida, readiness permanece negativa.

Procedimentos, ordem, verificações e evidências pertencem a 11–13.

---

## 26. Disponibilidade, escalabilidade e desempenho

A arquitetura visa:

```text
100.000 contas
20.000 usuários ativos mensais
20.000 sessões ativas
100 RPS sustentadas
300 RPS em pico
99,5% de disponibilidade mensal
RTO <= 2 horas
RPO <= 15 minutos
```

Réplicas HTTP são horizontalmente escaláveis porque não retêm estado crítico exclusivo. PostgreSQL é dependência obrigatória e sua indisponibilidade conta como indisponibilidade do IAS para operações dependentes.

Não se presume que a arquitetura já atinja as metas. Pool de conexões, contenção, índices, particionamento, calibração Argon2id e capacidade da infraestrutura serão definidos e testados posteriormente.

---

## 27. Health e readiness

### 27.1 Liveness

Confirma somente que o processo HTTP está ativo e capaz de responder. Não consulta todas as dependências nem declara prontidão. Pode ser público e minimizado.

### 27.2 Readiness

Confirma, de forma protegida e minimizada, pelo menos:

- conectividade e operação necessária do PostgreSQL;
- compatibilidade das migrations;
- configuração válida;
- disponibilidade do material criptográfico necessário;
- ausência de condição operacional que impeça tráfego seguro.

Falha em PostgreSQL ou em material obrigatório torna readiness negativa. Detalhes exploráveis não são expostos.

---

## 28. Falhas e modos degradados

| Falha | Comportamento arquitetural |
|---|---|
| Réplica encerrada | balanceador remove a réplica; estado crítico permanece compartilhado |
| PostgreSQL indisponível ou incapaz de confirmar escrita | operações dependentes falham fechadas; readiness negativa; não declarar revogação concluída ou evidência contingencial recuperável |
| Coletor externo indisponível | operação pode prosseguir após auditoria durável; telemetria poderá ser perdida ou reenviada conforme 12 |
| Mecanismo de segredos indisponível | operações que exigem segredo não prosseguem; réplica poderá ficar não pronta |
| Banco consumidor indisponível | IAS não remove conta; aplicação bloqueia recursos dependentes do perfil |
| Chave JWKS desconhecida no consumidor | consumidor atualiza material uma vez e rejeita se não resolver com segurança |
| Falha parcial interna antes do commit | rollback; sem sucesso |
| Falha após commit e antes da resposta | resultado ao cliente é ambíguo; efeitos não são repetidos, segredo de renovação não é reemitido por inferência e a recuperação depende do contrato posterior |
| Restore sem prova de revogação | invalidação conservadora de sessões |

Não existe modo degradado que substitua estado compartilhado por memória local ou elimine controle obrigatório.

---

## 29. Deploy e isolamento por instância

Cada implantação identifica explicitamente uma única instância e aponta somente para seus recursos. Configuração cruzada entre bancos, chaves ou segredos deve impedir readiness.

Atualizações ocorrem por instância e respeitam compatibilidade `N`/`N-1`, migrations separadas e rollout controlado. Novas capacidades administrativas não são concedidas automaticamente e exigem preparação aprovada antes do tráfego atualizado.

Kubernetes, máquina virtual, container service ou outro ambiente são escolhas operacionais futuras; nenhum é obrigatório por este documento.

---

## 30. Integrações externas e dependências

| Dependência | Obrigatoriedade | Natureza |
|---|---|---|
| PostgreSQL | obrigatória | estado compartilhado, autoritativo e durável |
| Mecanismo externo de segredos | obrigatório para material secreto aplicável | confidencialidade e ciclo de chaves/segredos |
| Proxy ou balanceador | necessário conforme topologia implantada | terminação/encaminhamento e distribuição de réplicas |
| Aplicação consumidora | externa ao IAS | validação local e domínio |
| Coletor de observabilidade | integração operacional | não participa da efetivação |
| Sistema de backup | operacional obrigatório | recuperação da instância |

Redis, fila, broker, event bus e cache distribuído não são dependências da V1.

---

## 31. Itens fora da V1

Permanecem fora da V1:

- introspecção pública;
- reautenticação e grants;
- cadastro público, convite, aprovação e verificação;
- recuperação autônoma, senha temporária e troca obrigatória;
- MFA, SSO e provedores externos;
- atribuição direta de capacidades;
- eventos externos, outbox e reconciliação automatizada;
- painel, SDK, middleware e CLI dedicada;
- multi-tenant, multi-região e compartilhamento entre instâncias;
- microservices internos, filas e caches distribuídos obrigatórios.

---

## 32. Decisões e pendências encaminhadas

### 32.1 Questões resolvidas para 06

| Questão | Resolução | Promoção |
|---|---|---|
| Q59 | PostgreSQL como único mecanismo obrigatório compartilhado; réplicas substituíveis e sem estado crítico apenas local | `IAS-DEC-053` |
| Q62 | transação PostgreSQL única para efeitos internos obrigatórios; sem transação distribuída | `IAS-DEC-054` |
| Q67 | proteção distribuída no PostgreSQL, falha fechada e proxy confiável explícito | `IAS-DEC-055` |
| Q52 | rotação atômica na alteração própria de senha com sessão e família preservadas; entrega/recovery HTTP em 08/10 | `IAS-DEC-058` |
| Q60 | `pgx/v5` + `pgxpool` no runtime, `golang-migrate/migrate`, SQL explícito parametrizado, sem ORM principal | `IAS-DEC-056` |
| Q61 | UUIDv7 em `uuid`, `timestamptz`/UTC e integridade relacional explícita; schema concreto em 07 | `IAS-DEC-057` |
| Q64 | registro durável, escopo único, fingerprint, resultado minimizado, concorrência e TTL padrão de 24 horas; HTTP em 08 | `IAS-DEC-059` |
| Q74 | contingência mínima no próprio PostgreSQL com efeito de contenção na mesma transação; schema em 07 e operação em 12 | `IAS-DEC-060` |

### 32.2 Questões ainda abertas

| Questões | Destino principal |
|---|---|
| Q46 — escolha encerrada | 10-Q01 humana; efeito incorporado em §§13 e 19.1; revisão/aprovação coordenada pendentes |
| Q47 | 08/10 |
| Q48–Q51, Q53–Q54 | 08–12 conforme natureza; entrega/recovery de Q52 em 08/10 |
| Q55–Q58 | 08/09/11 |
| Q63, Q65–Q66 | 07/08/09; contrato HTTP de Q64 em 08 e fingerprint em 09 |
| Q68 | 09 |
| Q69–Q71 | 09/11 |
| Q72 | 11 |
| Q73, Q75 | 12; reconciliação/retenção/operação de Q74 em 12 |
| Q76 | 12 |
| Q77–Q78 | 13 |
| Q79 | 14/15 |

Este documento registra dependências, mas não responde silenciosamente a essas questões.

---

## 33. Rastreabilidade

| Tema arquitetural | Decisões principais | Requisitos principais | Casos/entidades relacionados |
|---|---|---|---|
| Isolamento e topologia | 001, 011, 036, 053 | PRE-001, NFR-002, NFR-013, NFR-018 | OPS-001–009; `InstanceConfiguration` |
| Fronteira de domínio | 002–004, 012, 035 | PRE-003–005, INT-002, INT-005–006 | INT-003, INT-005; `Account` como correlação lógica |
| Sessão, credencial e renovação | 005, 008, 022, 027–029, 053–054, 058 | FUN-011, FUN-023–035, FUN-076 | AUTH-001–003, CRED-001; `Session`, `RefreshTokenFamily`, `RefreshToken`, `Credential` |
| Tokens e JWKS | 006–007, 025, 030–031, 044 | FUN-031–037, INT-001 | INT-001–002; `SigningKey`, `JwksDocument` |
| Administração e idempotência | 014, 024–026, 043–052, 054, 059 | FUN-038–043, FUN-059–076, especialmente FUN-075/076 | ACCT, SESS, AUTHZ; `IdempotencyRecord` |
| Serviço | 034, 039, 053–055 | INT-003, FUN-049, FUN-052–053, FUN-076 | IAS-UC-INT-004; `ServiceClient`, `ServiceCredential` |
| Abuso | 023, 033, 053, 055 | FUN-020, FUN-049, NFR-018, FUN-077 | AUTH-001/002, INT-004; `RateLimitState`, `LoginFailureState` |
| Auditoria e contenção | 039, 050, 053–054, 060 | FUN-053, FUN-069, FUN-076 | casos administrativos; `AuditEvent` e evidência contingencial de contenção |
| Persistência e baseline física | 036, 053–054, 056–057 | DEC-024, NFR-018, FUN-076 | `IdempotencyRecord`, `ServiceCredential` e demais conceitos persistentes; concretização em 07 |
| Disponibilidade | 016–018, 040–041, 053–055 | NFR-006, NFR-008, NFR-016, NFR-018 | OPS-006–009 |

---

## 34. Riscos arquiteturais

| Risco | Controle documental atual | Validação futura |
|---|---|---|
| contenção no PostgreSQL por rate limiting e operações amplas | estado único e transações delimitadas | carga, concorrência e análise de queries em 13 |
| PostgreSQL como dependência crítica | readiness, HA operacional, backup e restore | failover, RTO e RPO em 11–13 |
| transações longas por cálculo administrativo | separar cálculo não autoritativo e efetivação coordenada | perfis, locks e deadlocks em 07/13 |
| perda de resposta após commit | idempotência e recuperação autorizada | contratos e testes em 08/13 |
| proxy configurado incorretamente | confiança explícita e fail-safe | ameaça/configuração em 09/11 |
| segredo indisponível ou inconsistente | readiness negativa e ativação por etapas | rotação e falhas em 11/13 |
| restauração reativar estado revogado | invalidação conservadora | testes de restore em 11/13 |
| tokens locais manterem privilégio removido | curta duração e revogação de sessões pertinentes | testes temporais em 10/13 |

---

## 35. Critérios documentais de aceite

Esta versão é candidata à revisão quando:

1. representa o IAS como serviço independente e instância exclusiva;
2. não contém `tenant` nem compartilhamento entre aplicações;
3. descreve componentes como módulos do mesmo artefato, sem microservices implícitos;
4. identifica PostgreSQL como único mecanismo obrigatório compartilhado;
5. não mantém estado crítico exclusivamente em memória;
6. preserva sessão stateful, token curto, renovação silenciosa e validação local;
7. separa autenticação humana, administrativa e de serviço;
8. preserva a fronteira de autorização contextual;
9. define transação local única para efeitos internos obrigatórios;
10. não cria transação distribuída com a aplicação ou dependências externas;
11. define falha fechada para controles obrigatórios de abuso;
12. distingue liveness de readiness;
13. mantém segredos fora do banco e auditoria obrigatória durável;
14. não antecipa schema físico, contratos ou políticas especializadas;
15. encaminha todas as questões abertas aos documentos corretos;
16. não declara validação executada inexistente.

---

## 36. Revisão cruzada histórica

O registro abaixo preserva a revisão das versões anteriores; não constitui revisão independente nem aprovação de v1.3.1-proposta, cujo gate está em §37.

A revisão documental verificou:

- isolamento por instância e ausência de multi-tenancy;
- independência de domínio e minimização;
- sessão persistente, access token curto e validação local;
- renovação controlada pelo IAS;
- separação normal, administrativa e de serviço;
- PostgreSQL, Go e `net/http` preservados;
- ausência de estado crítico somente local;
- autoridade atual, último administrador e efeitos obrigatórios antes do sucesso;
- auditoria durável e falha externa não bloqueante após durabilidade;
- ausência de introspecção, reautenticação e demais funções futuras;
- questões Q46–Q79 não deliberadas preservadas fora do alcance; Q52, Q59–Q62, Q64, parcela arquitetural de Q67 e Q74 resolvidas nas parcelas expressamente aprovadas;
- inexistência de Redis, fila ou infraestrutura adicional transformada em requisito.

Resultado da revisão independente completa: os 16 critérios documentais de aceite foram atendidos e todos os achados conhecidos `REV-06-001` a `REV-06-011` foram corrigidos. Não foi identificada contradição arquitetural bloqueante. O responsável pelo projeto aprovou expressamente este documento na versão `1.0.0`, em 2026-09-22. A validação foi exclusivamente documental: desempenho, disponibilidade, segurança, criptografia, concorrência, backup e restore ainda dependem de implementação e evidências executadas. Não houve testes, benchmarks, validação criptográfica ou implementação nesta revisão, e a aprovação não autoriza implementação. O registro está em `rodada-de-decisoes-06-revisao-tecnica.md`.

---

## 37. Continuidade e gate histórico para `07-esquema-do-banco.md`

**Estado atual:** **Aprovado** em 2026-09-25 na baseline documental coordenada 01–10; vigência conjunta conforme `10` §14.4. Os registros de aprovações anteriores permanecem históricos; implementação não autorizada.

### Registro histórico pré-07

**Estado do gate:** pronto para revisão humana pré-07; elaboração aguarda autorização posterior.

O documento 06 foi **Aprovado** na versão `1.0.0` por manifestação expressa do responsável pelo projeto; `1.1.0` sincronizou decisões posteriormente aprovadas e `1.1.1` corrigiu sua rastreabilidade. A revisão histórica e a liberação anterior de 07 permanecem registradas. Esta rodada exige revisão humana da sincronização 00–06 e autorização posterior antes de elaborar `07-esquema-do-banco.md`.

A aprovação não autoriza implementação, migration ou alteração de banco. O schema físico ainda não está aprovado. Q60 e Q61 foram resolvidas em `IAS-DEC-056/057`; tabelas, colunas, constraints e índices concretos, SQL, isolamento, locks e migrations concretas pertencem a 07. As demais questões não deliberadas mantêm seus encaminhamentos.
