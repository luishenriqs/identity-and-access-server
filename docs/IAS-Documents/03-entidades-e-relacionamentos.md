# Identity and Access Server — IAS

## Entidades e relacionamentos

**Versão:** `2.2.1-proposta`  
**Data de aprovação histórica anterior:** 2026-09-19  
**Data da sincronização normativa:** 2026-09-25  
**Data da última revisão editorial:** 2026-09-22  
**Estado:** Aprovado  
**Documento anterior:** `02-casos-de-uso-e-atores.md`, versão `2.3.1-proposta` no pacote coordenado; a aprovação original deste modelo utilizou a versão `1.0.0`  
**Fontes normativas:** `00-decisoes-canônicas.md` e `01-requisitos-consolidados.md`  
**Escopo:** modelo conceitual e lógico do IAS, com entidades, atributos lógicos, relacionamentos, cardinalidades, ownership, invariantes e limites da V1

**Revisão editorial pós-aprovação do 05:** 2026-09-21 — continuidade, gate e rastreabilidade atualizados; versão documental e conteúdo técnico preservados.

**Registro da aprovação coordenada — 2026-09-25:** aprovado o conteúdo integral desta versão na baseline 01–10, sem alteração técnica. O identificador de versão revisado, inclusive o sufixo `-proposta`, é preservado para rastreabilidade e não indica o estado atual. Menções à proposta, à revisão ou à aprovação pendente nos registros anteriores documentam o ciclo encerrado; o estado vigente é **Aprovado**, conforme `10` §14.4. A aprovação abrange as especializações técnicas revisadas, sem reclassificá-las retroativamente como decisões humanas da rodada preparatória.

**Pacote final de sincronização — 2026-09-25:** Q01 foi incorporada em 01–09; Q07 em 08; CSRF e digest de refresh em 07/09. TTL de serviço e `expires_in` preservados. Esta versão está **Aprovada** por autorização expressa do responsável pelo projeto em 2026-09-25, após conclusão da revisão técnica independente com aprovação recomendada, conforme informado pelo responsável. A aprovação humana coordenada de 01–10 estabelece sua vigência documental conjunta; implementação não autorizada. Versões e evidências em `10` §§14.4–14.7.

### Histórico de versões

| Versão | Data | Síntese |
|---|---|---|
| `2.2.1-proposta` | 2026-09-25 | Parecer complementar de refresh: classificação técnica por reapresentação/janela não comprova legitimidade; alinhamento com 00 IAS-DEC-029 e 10 §6.2, preservando políticas. Proposta sob o mesmo gate coordenado. |
| `2.2.0-proposta` | 2026-09-25 | IAS-REV-GLOBAL-001–005: Q01 nos invariantes e matrizes; entidades e cardinalidades preservadas. Proposta sujeita a nova revisão global e aprovação humana coordenada; sem autorização de implementação. |
| `2.1.1` | 2026-09-22 | Identidade interna do `IdempotencyRecord` explicitada conforme Q64; estado, fontes e distinção entre mecanismo durável e schema concreto corrigidos. |
| `2.1.0` | 2026-09-22 | Sincronização lógica com `IAS-DEC-057`–`IAS-DEC-060`; baseline física reconhecida sem schema, idempotência durável e conceito auxiliar de contingência; aprovação histórica preservada. |
| `2.0.4` | 2026-09-22 | Sincronização exclusivamente editorial da aprovação de 06 v1.0.0 e do gate de elaboração documental de 07; modelo conceitual e lógico preservado. |
| `2.0.3` | 2026-09-22 | Precisão dos metadados, fontes históricas e seção 2.1; modelo conceitual e lógico preservado. |
| `2.0.2` | 2026-09-22 | Sincronização editorial do estado de Q59, Q62 e Q67; modelo conceitual preservado. |
| `2.0.1` | 2026-09-21 | Revisão editorial e de rastreabilidade após 00 v4.0.1, 01 v2.0.1 e 02 v2.0.1; corrigidos ciclo de vida, gate histórico e numeração; modelo conceitual/lógico preservado. |
| `2.0.0` | 2026-09-21 | Promoção autorizada de Q1–Q45, Q80 e Q81: invariantes de autorização, contextos, descrições e vínculos inativos, sem modelo físico. |
| `1.1.1` | 2026-09-20 | Rastreabilidade editorial: distinguidas as fontes da aprovação original das versões consultadas na sincronização `1.1.0`; modelo inalterado. |
| `1.1.0` | 2026-09-20 | Sincronização pontual do limite de sessões com `IAS-DEC-028`, versão `3.0.0`: teto total de cinco por conta e subteto de duas administrativas; modelo conceitual preservado. |
| `1.0.0` | 2026-09-19 | Aprovação formal do modelo conceitual e lógico após revisão da versão `0.2.2`; encaminhamentos posteriores classificados como não bloqueantes; gate liberado para `04-estados-e-transicoes.md`. |
| `0.2.2` | 2026-09-19 | Definição inequívoca da credencial de serviço corrente, da aptidão para uso e do descarte do digest em credenciais substituídas; normalização editorial do arquivo. |
| `0.2.1` | 2026-09-19 | Correção da representação dos papéis de auditoria, qualificação da cardinalidade sessão–família, distinção entre coleção e credencial corrente de serviço e explicitação da substituição atômica do membro de renovação após alteração da própria senha. |
| `0.2.0` | 2026-09-11 | Revisão completa após parecer técnico: distinção entre verificadores e digests de renovação, efeitos de substituição administrativa, cardinalidades, vigência de credenciais, classificação de chaves/configuração, sucessão de tokens, restore e rastreabilidade. Estado mantido como Proposto até aprovação expressa. |
| `0.1.0` | 2026-09-11 | Primeira proposta completa do modelo conceitual e lógico, elaborada após a aprovação do documento 02 e a deliberação das escolhas específicas de modelagem. |

---

## 1. Finalidade

Este documento formaliza o modelo conceitual e lógico do **Identity and Access Server — IAS**.

Seu objetivo é estabelecer, para a V1:

- entidades pertencentes ao IAS;
- responsabilidades e ownership de cada entidade;
- atributos lógicos necessários;
- identificadores conceituais;
- relacionamentos e cardinalidades;
- entidades associativas;
- invariantes de identidade, credencial, sessão, renovação, autorização e auditoria;
- artefatos transitórios que não constituem entidades persistentes;
- conceitos auxiliares cuja concretização física permanece aberta, embora PostgreSQL e a durabilidade dos registros aplicáveis já estejam decididos por `IAS-DEC-053`, `IAS-DEC-059` e `IAS-DEC-060`;
- limites entre o IAS e a aplicação consumidora;
- fronteiras evolutivas deliberadamente fora da V1;
- rastreabilidade com decisões, requisitos e casos de uso aprovados.

Este documento responde principalmente às perguntas:

```text
Quais informações pertencem ao IAS?
Quais entidades representam essas informações?
Como essas entidades se relacionam?
Quais cardinalidades e invariantes devem ser preservados?
Quais elementos são persistentes, transitórios ou auxiliares?
Quais decisões físicas permanecem reservadas a documentos posteriores?
```

Este documento não transforma o IAS em fonte de verdade de dados ou regras de domínio da aplicação consumidora.

---

## 2. Estado, autoridade e hierarquia

### 2.1 Estado desta versão

**Registro histórico até v2.1.1 (não aprova a proposta atual):** este documento esteve em estado **Aprovado** desde sua versão `1.0.0`, em 2026-09-19. As sincronizações `1.1.0`/`1.1.1` de 2026-09-20 e `2.0.0`/`2.0.1` de 2026-09-21, as revisões `2.0.2`–`2.0.4` e a sincronização `2.1.0` de 2026-09-22 preservam esse estado; `2.1.1` corrige completude e rastreabilidade sem nova aprovação humana.

A aprovação formal abrange o modelo conceitual e lógico, incluindo entidades, atributos lógicos, relacionamentos, cardinalidades, invariantes, limites da V1 e encaminhamentos classificados como não bloqueantes. A versão `2.0.0` incorporou consequências de `IAS-DEC-043` a `IAS-DEC-052`; `2.0.1`–`2.0.4` atualizaram rastreabilidade e estado documental. A versão `2.1.0` reconheceu `IAS-DEC-057` a `IAS-DEC-060` sem transformar o modelo em schema físico. A versão `2.1.1` explicita a identidade lógica de `IdempotencyRecord` prevista em Q64. PostgreSQL e a durabilidade aplicável já foram decididos; tabelas, colunas, constraints e operação concreta continuam nos documentos especializados.

O gate de elaboração deste documento foi liberado pela aprovação de `02-casos-de-uso-e-atores.md`, versão `1.0.0`, em 2026-09-11. O gate histórico para `04-estados-e-transicoes.md` foi cumprido posteriormente e permanece registrado para rastreabilidade.

### 2.2 Hierarquia aplicável

A ordem de precedência é:

1. `00-decisoes-canônicas.md`;
2. `01-requisitos-consolidados.md`;
3. este documento;
4. backlog por fases;
5. plano mestre de implementação;
6. `README.md`;
7. documento-base de arquitetura e proposta.

Este documento detalha as fontes superiores sem alterar seu significado. Qualquer incompatibilidade material deverá ser resolvida em favor das fontes de maior precedência até eventual atualização formal das decisões canônicas.

### 2.3 Documentos consultados

Na aprovação original do modelo, versão `1.0.0`, foram utilizados:

- `00-decisoes-canônicas.md`, versão `2.0.0`, aprovada;
- `01-requisitos-consolidados.md`, versão `1.0.0`, aprovada;
- `02-casos-de-uso-e-atores.md`, versão `1.0.0`, aprovada;
- documento-base `Identity and Access Server — IAS — Arquitetura e proposta`, como fonte histórica subordinada.

Na sincronização normativa da versão `1.1.0`, em 2026-09-20, foram consultadas as versões então vigentes:

- `00-decisoes-canônicas.md`, versão `3.0.0`, aprovada;
- `01-requisitos-consolidados.md`, versão `1.1.0`, aprovada e sincronizada;
- `02-casos-de-uso-e-atores.md`, versão `1.1.0`, aprovada e sincronizada.

A correção `1.1.1` atualiza somente esta rastreabilidade editorial. A versão `1.1.1` do documento 02 também é editorial e não altera o conteúdo consultado na sincronização.

Na sincronização normativa de 2026-09-21 foram utilizadas as fontes vigentes:

- `00-decisoes-canônicas.md`, versão `4.0.1`, aprovada;
- `01-requisitos-consolidados.md`, versão `2.0.1`, aprovada;
- `02-casos-de-uso-e-atores.md`, versão `2.0.1`, aprovada.

Essa sincronização incorpora somente consequências conceituais/lógicas das decisões e requisitos superiores; a semântica operacional completa permanece nos documentos especializados correspondentes.

Na revisão editorial `2.0.2`, foram consultadas 00 v4.1.1, 01 v2.1.1 e 02 v2.0.2. Na revisão `2.0.3`, as versões vigentes eram 00 v4.1.1, 01 v2.1.2 e 02 v2.0.3. Na revisão `2.0.4`, as versões vigentes eram 00 v4.1.2, 01 v2.1.3 e 02 v2.0.4, sucessoras editoriais. A sincronização `2.1.0` utilizou 00 v4.2.0, 01 v2.2.0 e 02 v2.1.0; esta correção `2.1.1` utiliza 00 v4.2.1, 01 v2.2.1 e 02 v2.1.1. Essas referências distinguem as fontes da aprovação original das revisões posteriores.

---

## 3. Escopo e limites de detalhamento

### 3.1 Conteúdo estabelecido

Este documento estabelece:

- modelo conceitual e lógico;
- nomes conceituais das entidades;
- atributos lógicos mínimos;
- identificadores opacos e estáveis;
- relacionamentos e cardinalidades;
- regras de ownership;
- invariantes funcionais e de integridade;
- distinção entre entidade persistente, artefato transitório e conceito auxiliar;
- efeitos conceituais de desativação, revogação, consumo e anonimização;
- referências necessárias para aprofundamento posterior.

### 3.2 Conteúdo reservado

Permanecem reservados aos documentos especializados:

- transições completas, eventos e máquinas de estado — `04-estados-e-transicoes.md`;
- semântica detalhada da autorização, taxonomia administrativa e cálculo de capacidades — `05-modelo-de-autorizacao.md`;
- componentes, deployment e escolha de mecanismos distribuídos — `06-arquitetura-e-integracoes.md`;
- tabelas, colunas, tipos PostgreSQL, índices, constraints, particionamento e migrations — `07-esquema-do-banco.md`;
- rotas, métodos, payloads, schemas externos e códigos de erro — `08-contratos-da-api.md`;
- controles técnicos completos e modelo de ameaças — `09-seguranca-e-ameacas.md`;
- detalhes de sessão, cookies, tokens, concorrência, reautenticação e revogação — `10-sessoes-tokens-e-reauth.md`;
- formato físico da configuração, bootstrap e segredos — `11-provisionamento-e-configuracao.md`;
- catálogo, schema, retenção, acesso e pseudonimização da auditoria — `12-observabilidade-auditoria-e-retencao.md`;
- estratégia executável e evidências de testes — `13-testes-e-validacao.md`.

### 3.3 Proibições de antecipação

Este documento não deverá:

- escolher por conta própria formato físico de identificador: `IAS-DEC-057` já fixou UUIDv7 em PostgreSQL `uuid`, sem transformar esta escolha em atributo do modelo conceitual;
- definir nomes físicos de tabelas ou colunas;
- determinar índices ou constraints PostgreSQL;
- escolher por conta própria mecanismo para estado distribuído auxiliar: `IAS-DEC-053` já fixou PostgreSQL como único mecanismo obrigatório compartilhado;
- definir novos estados canônicos;
- criar capacidade direta entre conta e capacidade na V1;
- criar entidades implementáveis para funcionalidades futuras;
- persistir access tokens apenas para representar sua existência;
- incorporar dados, vínculos ou regras contextuais de domínio.

---

## 4. Premissas preservadas

### 4.1 Isolamento por instância

Cada aplicação consumidora possui uma instância exclusiva do IAS, com deploy, banco, contas, credenciais, sessões, papéis, capacidades, clientes de serviço, segredos, chaves e configuração próprios.

Consequentemente:

- não existe entidade `Tenant` na V1;
- não existe `tenant_id` implícito nas entidades;
- todos os registros pertencem à única instância em que estão persistidos;
- nomes únicos são avaliados dentro dessa instância;
- referências nunca atravessam bancos de diferentes instâncias.

### 4.2 Independência de domínio

O IAS é fonte de verdade de:

- identidade mínima;
- credenciais;
- autenticação;
- sessões;
- papéis e capacidades;
- autenticação de serviço;
- controles genéricos de segurança;
- auditoria genérica.

A aplicação consumidora é fonte de verdade de:

- perfis completos;
- propriedade de recursos;
- matrículas;
- pagamentos e assinaturas;
- pedidos e reservas;
- disponibilidade profissional;
- progresso e histórico operacional;
- direito contextual de acesso a conteúdo;
- demais vínculos, estados e regras do negócio.

### 4.3 Correlação externa

A aplicação consumidora correlaciona seu perfil com a conta do IAS por meio do identificador opaco exposto como `sub`.

Essa correlação:

- é um vínculo lógico;
- não cria foreign key entre o banco consumidor e o banco do IAS;
- não torna o IAS responsável pela existência ou consistência do perfil de domínio;
- não autoriza transação distribuída entre os bancos;
- não permite armazenar o perfil consumidor no IAS por conveniência.

---

## 5. Convenções do modelo

### 5.1 Classificação dos elementos

| Classificação | Significado |
|---|---|
| Entidade lógica | Possui identidade e ciclo de vida próprios; a classificação não determina banco, tabela ou local físico de materialização. |
| Entidade lógica persistente | Entidade cujos dados requerem preservação durável para cumprir os fluxos aprovados; o esquema físico permanece reservado. |
| Agregado lógico de parâmetros | Conjunto coerente de parâmetros efetivos, sem presumir identidade persistente, tabela ou fronteira transacional. |
| Entidade associativa | Materializa conceitualmente um relacionamento muitos-para-muitos e suas regras próprias. |
| Artefato transitório | É emitido ou apresentado durante um fluxo, mas não exige registro persistente individual. |
| Conceito auxiliar | Representa estado técnico necessário; PostgreSQL e a durabilidade aplicável já foram decididos, enquanto a representação física concreta permanece em 07. |
| Fronteira evolutiva | Conceito reconhecido, mas sem entidade implementável na V1. |

### 5.2 Identificadores

Salvo quando uma chave funcional está explicitamente aprovada, toda entidade com identidade própria utiliza identificador interno:

- estável;
- único na instância;
- opaco;
- não derivado de e-mail, nome ou dado de domínio;
- representável externamente como string quando exposto por contrato.

A tecnologia e o tipo físico desses identificadores serão definidos em `07-esquema-do-banco.md`.

### 5.3 Atributos lógicos

Os atributos listados neste documento indicam informação necessária ao modelo. Eles não determinam:

- nome de coluna;
- tipo PostgreSQL;
- nulabilidade física;
- estratégia de serialização;
- índice;
- constraint;
- estrutura embutida ou tabela separada.

### 5.4 Datas e instantes

Instantes são conceitualmente registrados em UTC. Precisão, tipo físico e política de clock serão definidos nos documentos especializados.

### 5.5 Estados

Somente valores já canônicos são reproduzidos neste documento. Estados adicionais, transições, guardas e eventos completos pertencem a `04-estados-e-transicoes.md`.

### 5.6 Segredos e digests

Sempre que o modelo mencionar senha, token de renovação ou segredo de serviço:

- o valor em texto claro existe apenas durante o fluxo estritamente necessário;
- somente a representação aprovada para verificação poderá ser persistida;
- valores completos não aparecem em logs ou auditoria;
- hashes anteriores de senha são descartados após substituição do verificador, inclusive em `rehash`, sem preservação em outro registro da coleção;
- o digest substituído da credencial de serviço segue a regra específica da seção 11.2;
- digests de membros consumidos de `RefreshToken` constituem dados operacionais necessários à detecção de reutilização e não estão abrangidos pelo descarte de hashes de senha;
- o mecanismo de segredos externo permanece responsável pelos materiais que não podem residir no banco.

---

## 6. Deliberações específicas de modelagem

As deliberações abaixo foram autorizadas para a elaboração deste documento. Elas detalham as fontes superiores e não substituem decisões canônicas.

| ID | Deliberação |
|---|---|
| `IAS-ER-DEC-001` | O documento adota nível conceitual e lógico; o modelo físico fica reservado ao documento 07. |
| `IAS-ER-DEC-002` | Identificadores são estáveis, únicos e opacos; a tecnologia concreta fica reservada ao documento 07. |
| `IAS-ER-DEC-003` | `Credential` é coleção extensível; a V1 admite no máximo uma credencial de senha vigente por conta. |
| `IAS-ER-DEC-004` | Hashes antigos não são preservados; a rastreabilidade de substituições permanece na auditoria sem material criptográfico anterior. |
| `IAS-ER-DEC-005` | `Session`, `RefreshTokenFamily` e `RefreshToken` são entidades distintas. |
| `IAS-ER-DEC-006` | Desativação operacional é distinta de exclusão ou anonimização. |
| `IAS-ER-DEC-007` | `ServiceClient` e `ServiceCredential` são entidades distintas. |
| `IAS-ER-DEC-008` | `AuditEvent` é entidade conceitual append-only com referências lógicas opcionais. |
| `IAS-ER-DEC-009` | Estado distribuído de proteção contra abuso é representado por conceitos auxiliares; PostgreSQL foi definido posteriormente em `IAS-DEC-053/055`, sem definir aqui schema ou algoritmo. |

### 6.1 Alcance e escolhas estruturais deste documento

As deliberações `IAS-ER-DEC-001` a `IAS-ER-DEC-009` preservam o alcance autorizado. Em particular, `IAS-ER-DEC-004` refere-se ao descarte de hashes de senha substituídos, não à eliminação dos digests operacionais de renovação.

As cardinalidades sessão–família em fase renovável e cliente–credencial corrente, a preservação da identidade lógica de `Credential` na substituição e a classificação de chaves/configuração são escolhas estruturais explicitadas neste documento. A coleção de credenciais de serviço ao longo do ciclo de vida é distinta da credencial corrente e utilizável. São escolhas compatíveis com as fontes superiores, mas não são apresentadas como cardinalidades ou representações expressamente determinadas por elas. Foram consolidadas com a aprovação deste documento.

Nenhuma dessas escolhas autoriza novos métodos, rotação sobreposta de credenciais de serviço ou mudança dos efeitos canônicos de segurança.

---

## 7. Visão geral do modelo

### 7.1 Entidades e agregados lógicos

| Elemento | Classificação | Responsabilidade principal | Escopo |
|---|---|---|---|
| `Account` | Entidade lógica persistente | Identidade mínima e dimensões próprias de acesso | V1 |
| `Credential` | Entidade lógica persistente | Material verificável e estado de um método de autenticação da conta | V1, limitada a senha |
| `Role` | Entidade lógica persistente | Agrupador nomeado de capacidades | V1 |
| `Capability` | Entidade lógica persistente | Permissão estrutural atômica identificada por chave estável | V1 |
| `AccountRole` | Entidade associativa | Vínculo entre conta e papel | V1 |
| `RoleCapability` | Entidade associativa | Vínculo entre papel e capacidade | V1 |
| `Session` | Entidade lógica persistente | Continuidade autenticada persistente | V1 |
| `RefreshTokenFamily` | Entidade lógica persistente | Cadeia de rotação vinculada à sessão | V1 |
| `RefreshToken` | Entidade lógica persistente | Membro opaco, rotacionável e de uso único da família | V1 |
| `ServiceClient` | Entidade lógica persistente | Identidade da aplicação consumidora autenticada como serviço | V1 |
| `ServiceCredential` | Entidade lógica persistente | Identidade lógica e ciclo de vida da credencial de serviço, incluindo seu material verificável enquanto corrente | V1 |
| `SigningKey` | Entidade lógica | Metadados e material público necessários à assinatura e ao JWKS | V1 |
| `InstanceConfiguration` | Agregado lógico de parâmetros | Configuração efetiva e validada própria da instância | V1 |
| `AuditEvent` | Entidade lógica persistente | Registro append-only de evento relevante | V1 |

Essa classificação não determina tabelas ou componentes. `SigningKey` não exige armazenamento de seus metadados no banco; `InstanceConfiguration` não estabelece identidade persistente ou fronteira transacional. A fonte não secreta da configuração já é arquivo versionável, conforme `IAS-DEC-038`; formato concreto, precedência detalhada, materialização dos metadados de chaves e schema físico de auditoria permanecem nos documentos especializados.

### 7.2 Artefatos transitórios

| Artefato | Motivo para não ser entidade persistente individual |
|---|---|
| `UserAccessToken` | JWT curto por contexto: normal destinado à consumidora; administrativo destinado exclusivamente ao IAS, com autorização atual. |
| `ServiceAccessToken` | Token curto emitido após autenticação do cliente de serviço. |
| `CsrfToken` | Prova ligada à sessão, enviada fora do cookie; seu mecanismo físico será definido posteriormente. |
| `JwksDocument` | Representação pública derivada das chaves publicáveis, não uma fonte de verdade separada. |

### 7.3 Conceitos auxiliares

| Conceito | Responsabilidade |
|---|---|
| `RateLimitState` | Contadores e janelas distribuídos por dimensão de limitação. |
| `LoginFailureState` | Falhas consecutivas e bloqueio temporário por conta normalizada. |
| `IdempotencyRecord` | Detecção de repetição e consistência de escritas administrativas não naturalmente idempotentes. |
| `SessionCsrfState` | Vínculo lógico entre sessão e prova CSRF quando necessário. |

Os nomes dos conceitos auxiliares são nomes conceituais deste modelo. PostgreSQL é o mecanismo compartilhado aprovado; `IAS-DEC-059/060` fixam durabilidade de idempotência e contingência quando aplicáveis. Materialização concreta fica em 07; controles e operação especializados em 09/10/12.

### 7.4 Diagrama lógico principal

```mermaid
erDiagram
    Account ||--o{ Credential : possui
    Account ||--o{ AccountRole : recebe
    Role ||--o{ AccountRole : atribuido
    Role ||--o{ RoleCapability : agrupa
    Capability ||--o{ RoleCapability : compoe
    Account ||--o{ Session : inicia
    Session ||--o| RefreshTokenFamily : possui
    RefreshTokenFamily ||--|{ RefreshToken : rotaciona
```

A cardinalidade geral permite `0..1` família por sessão ao longo do ciclo de vida. Uma sessão estabelecida e em fase renovável possui exatamente uma família; a V1 não substitui essa família enquanto mantém a mesma sessão renovável.

### 7.5 Diagrama de serviço e auditoria

```mermaid
erDiagram
    ServiceClient ||--o{ ServiceCredential : possui
    Account o|--o{ AuditEvent : atua_como_ator
    Account o|--o{ AuditEvent : figura_como_alvo
    Session o|--o{ AuditEvent : referencia
    ServiceClient o|--o{ AuditEvent : referencia
```

As ligações com `AuditEvent` representam papéis lógicos independentes e opcionais. `actor_reference` e `target_reference` podem referenciar contas distintas no mesmo evento; `session_reference` identifica separadamente a sessão aplicável. Essas referências também podem representar atores ou alvos de outros tipos previstos pelo modelo, como clientes de serviço ou contexto operacional. O diagrama não exige foreign keys físicas nem impede pseudonimização posterior. A multiplicidade de `ServiceCredential` representa o ciclo de vida conceitual, não credenciais simultaneamente utilizáveis; somente a credencial corrente pode ser utilizável, e o cliente provisionado e pronto possui exatamente uma credencial corrente e utilizável, conforme a seção 11.3. A configuração governa políticas de chaves como dependência lógica, sem associação persistente obrigatória, conforme a seção 12.3.

---

## 8. Entidades de identidade e credencial

### 8.1 `Account`

#### Responsabilidade

`Account` representa a identidade mínima mantida pelo IAS e as dimensões genéricas que determinam sua aptidão para autenticação e acesso estrutural.

#### Ownership

Pertence exclusivamente ao IAS da instância. Não representa o perfil completo da pessoa na aplicação consumidora.

#### Identificador

Possui identificador interno estável e opaco. Quando incluído em token, esse identificador é exposto semanticamente como `sub`.

#### Atributos lógicos mínimos

| Atributo | Regra lógica |
|---|---|
| `id` | Identificador interno estável e opaco. |
| `email` | E-mail aceito para uso e apresentação conforme contrato futuro. |
| `normalized_email` | E-mail normalizado e único na instância. |
| `display_name` | Nome de exibição opcional e mínimo. |
| `creation_origin` | Origem da criação; na V1, `administrator`. |
| `account_status` | `active` ou `disabled`. |
| `verification_status` | `not_required`, `pending` ou `verified`; na V1 válida, `not_required`. |
| `approval_status` | `not_required`, `pending`, `approved` ou `rejected`; na V1 válida, `not_required`. |
| `must_change_password` | Booleano; na V1, `false`. |
| `authorization_version` | Versão monotônica alterada quando muda o conjunto R(u) de papéis ativos ou E(u) de capacidades efetivas. |
| `created_at` | Instante de criação. |
| `updated_at` | Instante da última alteração persistida relevante. |

#### Invariantes

- `normalized_email` é único na instância.
- A normalização remove espaços externos e converte o valor para minúsculas.
- A normalização não remove pontos, sufixos `+` nem aplica regras específicas de provedores.
- E-mail é o único identificador de login da V1.
- Telefone, nome de usuário e perfil de domínio não são armazenados na V1.
- As cinco dimensões `account_status`, `verification_status`, `approval_status`, `credential_status` e `must_change_password` não podem ser fundidas.
- Bloqueio temporário por abuso não altera `account_status`.
- Mudanças que alterem papéis ou capacidades efetivas incrementam `authorization_version`.
- Desabilitar a conta revoga todas as sessões pertinentes.

#### Relacionamentos

- uma conta possui zero ou mais credenciais conceituais;
- uma conta pode receber zero ou mais papéis por `AccountRole`;
- uma conta pode possuir zero ou mais sessões;
- uma conta pode ser referenciada logicamente por zero ou mais eventos de auditoria.

### 8.2 `Credential`

#### Responsabilidade

`Credential` representa um método de autenticação pertencente a uma conta, seu material verificável, sua versão criptográfica e seu estado próprio.

#### Ownership

Pertence ao IAS e sempre está vinculada a exatamente uma `Account`.

#### Atributos lógicos mínimos

| Atributo | Regra lógica |
|---|---|
| `id` | Identificador interno estável e opaco. |
| `account_id` | Referência à conta titular. |
| `type` | Tipo conceitual da credencial; na V1, somente `password`. |
| `verifier` | Hash Argon2id da senha; nunca texto claro. |
| `verifier_version` | Versão dos parâmetros necessários a `rehash` oportunista. |
| `credential_status` | `active`, `disabled` ou `compromised`. |
| `created_at` | Instante de criação da credencial. |
| `updated_at` | Instante da última substituição ou alteração relevante. |

#### Invariantes

- Cada credencial pertence a exatamente uma conta.
- A V1 suporta somente credencial do tipo senha.
- Uma conta possui no máximo uma credencial de senha vigente.
- Para uma conta apta a autenticar por senha, existe exatamente uma credencial de senha ativa.
- O texto claro da senha nunca é persistido, retornado após a criação ou registrado.
- A senha é derivada com Argon2id e salt aleatório exclusivo.
- Pepper, quando utilizado, permanece fora do banco.
- A substituição altera o verificador corrente, preserva a identidade lógica da credencial neste modelo e descarta o hash anterior, inclusive quando motivada por `rehash`. Essa regra não determina a operação física de persistência.
- Substituição administrativa revoga todas as sessões da conta alvo; alteração autenticada da própria senha revoga as demais sessões e somente permite preservar a sessão responsável mediante novos artefatos.
- Hashes anteriores não são mantidos em registros históricos nem na auditoria.
- Invalidação impede novas autenticações com a credencial.
- `compromised` revoga todas as sessões pertinentes.
- A decisão humana 10-Q01 encerrou Q46: a transição administrativa `active → disabled` da credencial de senha revoga todas as sessões ativas da conta, normais e administrativas, e suas `RefreshTokenFamily`, impede novos logins e refreshes e confirma credencial, revogações e auditoria obrigatória na mesma transação PostgreSQL. Não altera `account_status`; access tokens já emitidos podem continuar aceitos pela validação local da aplicação consumidora até `exp`. O estado e o motivo `credential_disabled` permanecem distintos de `compromised`/`credential_compromised`. Ver `10` §8.1; integração proposta sob o gate coordenado.
- Credenciais futuras não podem ser habilitadas por mera inclusão de valor em `type`; exigem decisão, fluxo e contrato aprovados.

#### Coleção extensível

A cardinalidade conceitual `Account 1:N Credential` preserva evolução para métodos futuros. Essa cardinalidade não inclui MFA, autenticação sem senha ou provedores externos na V1.

Na V1, a restrição lógica por tipo impede múltiplas credenciais de senha vigentes para a mesma conta.

“Vigente” designa a credencial corrente, mesmo quando seu `credential_status` seja `disabled` ou `compromised`; não é novo estado canônico nem sinônimo de aptidão para autenticar. A invalidação não cria registro histórico ou credencial substituta. A substituição não conserva o verificador anterior em outro membro da coleção. Este modelo mantém a identidade lógica de `Credential` durante a substituição; a rastreabilidade da mudança reside em auditoria sem material criptográfico sensível. Não se introduz coleção histórica de senhas na V1.

A cardinalidade `1 : 0..N` descreve a coleção conceitualmente extensível. Ela não autoriza criar contas sem a credencial inicial exigida por `IAS-UC-ACCT-001` e `IAS-UC-OPS-004`. Aptidão para autenticação exige, além da credencial ativa, conta e políticas genéricas aptas.

---

## 9. Entidades de autorização estrutural

### 9.1 `Role`

#### Responsabilidade

`Role` representa um agrupador nomeado de capacidades dentro da instância.

#### Atributos lógicos mínimos

| Atributo | Regra lógica |
|---|---|
| `id` | Identificador interno estável e opaco. |
| `name` | Nome estável e único na instância. |
| `description` | Descrição administrativa opcional e não normativa. |
| Disponibilidade operacional | Condição que permite ou impede o uso do papel; nome e valores completos ficam no documento 04. |
| `created_at` | Instante de criação. |
| `updated_at` | Instante da última alteração relevante. |

#### Invariantes

- O nome é único na instância.
- Um papel não concede bypass implícito.
- O papel administrativo inicial contém capacidades explícitas.
- Papel inativo não pode produzir novas concessões efetivas.
- Não existe exclusão física administrativa de papel na V1, mesmo sem uso; somente desativação.
- Desativação e remoção de vínculos são auditadas.
- Alterações que afetem autorização efetiva atualizam `authorization_version` das contas afetadas.
- Perda de privilégio administrativo revoga as sessões administrativas pertinentes.

### 9.2 `Capability`

#### Responsabilidade

`Capability` representa uma permissão estrutural atômica, configurada para a instância e identificada por chave estável.

#### Atributos lógicos mínimos

| Atributo | Regra lógica |
|---|---|
| `id` | Identificador interno estável e opaco. |
| `key` | Chave estável, opaca para interpretação de negócio e única na instância. |
| `description` | Descrição administrativa opcional. |
| Disponibilidade operacional | Condição que permite ou impede o uso da capacidade; nome e valores completos ficam no documento 04. |
| `created_at` | Instante de criação. |
| `updated_at` | Instante da última alteração relevante. |

#### Invariantes

- A chave é única na instância.
- O IAS trata a chave como identificador opaco de permissão estrutural.
- A chave pode usar vocabulário da aplicação, como `courses.read`, sem transferir regras de negócio ao IAS.
- A capacidade não armazena matrícula, pagamento, propriedade, prazo ou outra condição contextual.
- Capacidade inativa não integra novas autorizações efetivas.
- Não existe exclusão física administrativa de capacidade na V1, mesmo sem uso; o catálogo reservado também não admite desativação local.
- Alterações que afetem autorização efetiva atualizam as contas alcançadas.

### 9.3 `AccountRole`

#### Responsabilidade

`AccountRole` representa a atribuição explícita de um papel a uma conta.

#### Identidade conceitual

O vínculo é unicamente determinado pelo par `Account` e `Role`. A necessidade de identificador físico próprio será decidida no documento 07.

#### Atributos lógicos mínimos

| Atributo | Regra lógica |
|---|---|
| `account_id` | Conta que recebe o papel. |
| `role_id` | Papel atribuído. |
| `created_at` | Instante da atribuição. |

#### Invariantes

- O par conta–papel não pode ser duplicado.
- Conta e papel pertencem à mesma instância por construção.
- Somente papel válido e operacionalmente disponível pode ser atribuído.
- Criação e remoção são idempotentes conforme o contrato futuro.
- Incrementar `authorization_version` somente se R(u) ou E(u) mudar. Remover vínculo de papel inativo sem mudança desses conjuntos não incrementa a versão.
- Remoção de privilégio administrativo revoga sessões administrativas pertinentes.
- A atribuição exige capacidade administrativa explícita.

### 9.4 `RoleCapability`

#### Responsabilidade

`RoleCapability` representa a associação explícita de uma capacidade a um papel.

#### Identidade conceitual

O vínculo é unicamente determinado pelo par `Role` e `Capability`. A necessidade de identificador físico próprio será decidida no documento 07.

#### Atributos lógicos mínimos

| Atributo | Regra lógica |
|---|---|
| `role_id` | Papel que agrupa a capacidade. |
| `capability_id` | Capacidade associada. |
| `created_at` | Instante da associação. |

#### Invariantes

- O par papel–capacidade não pode ser duplicado.
- Papel e capacidade pertencem à mesma instância por construção.
- Somente entidades válidas e operacionalmente disponíveis podem formar novo vínculo.
- Criação e remoção são idempotentes conforme o contrato futuro.
- Atualizar `authorization_version` exatamente das contas cujo R(u) ou E(u) mudar; remoção de vínculo sem efeito nesses conjuntos não incrementa versões.
- Perda de privilégio administrativo revoga sessões administrativas pertinentes.

### 9.5 Cardinalidades de autorização

| Origem | Destino | Cardinalidade |
|---|---|---|
| `Account` | `AccountRole` | `1 : 0..N` |
| `Role` | `AccountRole` | `1 : 0..N` |
| `Role` | `RoleCapability` | `1 : 0..N` |
| `Capability` | `RoleCapability` | `1 : 0..N` |

Consequentemente:

- `Account` e `Role` possuem relacionamento muitos-para-muitos;
- `Role` e `Capability` possuem relacionamento muitos-para-muitos;
- não existe relacionamento direto `Account`–`Capability` na V1;
- capacidades efetivas de uma conta são derivadas dos papéis ativos e das capacidades ativas associadas;
- a regra contextual da aplicação consumidora permanece obrigatória após a capacidade estrutural.

---

## 10. Entidades de sessão e renovação

### 10.1 `Session`

#### Responsabilidade

`Session` representa a continuidade autenticada persistente de uma conta, separada da curta duração do access token.

#### Ownership

Pertence ao IAS e está vinculada a exatamente uma `Account`.

#### Atributos lógicos mínimos

| Atributo | Regra lógica |
|---|---|
| `id` | Identificador interno estável e opaco; semanticamente exposto como `sid` quando aplicável. |
| `account_id` | Conta autenticada. |
| `category` | Categoria normal ou administrativa, determinada pelo contexto aprovado. |
| `created_at` | Instante de criação. |
| `last_used_at` | Último uso válido que conta para inatividade. |
| `idle_expires_at` | Limite de inatividade aplicável. |
| `absolute_expires_at` | Limite absoluto, nunca ampliado por renovação. |
| `revoked_at` | Instante de revogação, quando existente. |
| `revocation_reason` | Motivo lógico auditável, quando aplicável. |
| `origin_context` | Origem técnica minimizada permitida. |

#### Invariantes

- Cada sessão pertence a exatamente uma conta.
- Access token e sessão possuem durações independentes.
- Renovação válida atualiza `last_used_at` atomicamente.
- Renovação não amplia `absolute_expires_at`.
- Sessão revogada, inativa ou expirada não emite novos tokens.
- Desabilitação da conta impede renovação e revoga sessões pertinentes.
- Credencial comprometida revoga sessões pertinentes.
- Alteração autenticada da própria senha revoga todas as demais sessões; a sessão autora somente pode continuar mediante novos artefatos.
- Substituição administrativa da credencial revoga todas as sessões da conta alvo, sem a exceção de preservação da sessão autora aplicável à alteração própria.
- Cada conta pode possuir no máximo cinco sessões ativas no total, das quais no máximo duas administrativas, conforme `IAS-DEC-028`. As sessões administrativas integram o teto total.
- Se a nova sessão excederia o teto total ou o subteto administrativo, a sessão ativa mais antiga do conjunto que precisa ser reduzido é revogada antes da criação da nova.
- O detalhamento da classificação e das transições pertence aos documentos 04 e 10.

#### Durações baseline

| Categoria | Inatividade | Limite absoluto | Persistência do cookie |
|---|---:|---:|---|
| Normal | 30 dias | 90 dias | Persistente |
| Administrativa | 12 horas | 7 dias | Não persiste após a sessão do navegador |

Os valores poderão ser configurados somente dentro de limites seguros posteriormente aprovados.

### 10.2 `RefreshTokenFamily`

#### Responsabilidade

`RefreshTokenFamily` representa a cadeia de tokens de renovação emitidos e rotacionados para uma sessão.

#### Atributos lógicos mínimos

| Atributo | Regra lógica |
|---|---|
| `id` | Identificador interno estável e opaco. |
| `session_id` | Sessão proprietária da família. |
| `created_at` | Instante de criação. |
| `revoked_at` | Instante de revogação, quando existente. |
| `revocation_reason` | Motivo lógico, incluindo reutilização confirmada quando aplicável. |

#### Invariantes

- Cada família pertence a exatamente uma sessão.
- Como escolha estrutural da V1, cada sessão estabelecida e apta à renovação possui exatamente uma família durante sua fase renovável. A V1 não cria uma família adicional nem substitui a família sem encerrar ou revogar a sessão. Estados transitórios de criação, encerramento e retenção serão detalhados nos documentos 04 e 10 sem permitir cadeias paralelas.
- A emissão de novos artefatos para uma sessão preservada, inclusive após alteração própria de senha, respeita a mesma associação e o limite de um membro utilizável; o procedimento pertence ao documento 10.
- Na preservação da sessão após alteração da própria senha, o membro anteriormente vigente torna-se não utilizável no mesmo efeito atômico que emite exatamente um sucessor na mesma família. O sucessor é ligado ao predecessor conforme a regra de `replaced_by`; não se cria nova família, cadeia paralela nem intervalo com dois membros utilizáveis.
- Revogar a sessão invalida sua família.
- Revogar a família impede novas renovações da sessão.
- Reutilização confirmada fora da janela técnica revoga família e sessão.
- A família não contém o token em texto claro.

### 10.3 `RefreshToken`

#### Responsabilidade

`RefreshToken` representa um membro de uso único de uma família de renovação.

#### Atributos lógicos mínimos

| Atributo | Regra lógica |
|---|---|
| `id` | Identificador interno estável e opaco. |
| `family_id` | Família à qual o membro pertence. |
| `digest` | Digest usado para localização e verificação; nunca o token completo. |
| `issued_at` | Instante de emissão. |
| `consumed_at` | Instante do consumo bem-sucedido, quando existente. |
| `expires_at` | Limite nunca superior ao limite absoluto da sessão. |
| `replaced_by` | Referência lógica opcional a um único sucessor da mesma família. |

#### Invariantes

- Cada token pertence a exatamente uma família.
- O valor opaco contém pelo menos 256 bits aleatórios.
- Somente o digest é persistido.
- Cada membro é aceito no máximo uma vez para uma renovação bem-sucedida.
- Digests e dados de consumo necessários para reconhecer reutilização e identificar sessão e família são preservados operacionalmente; prazos e eliminação serão definidos nos documentos 10 e 12 sem inviabilizar `IAS-DEC-029`.
- Um membro possui no máximo um predecessor e um sucessor, ambos da mesma família; a sucessão não admite autorreferência nem ciclos.
- `replaced_by` é estabelecido junto ao consumo e à emissão atômica do sucessor; sua ausência não implica que o membro seja utilizável.
- Consumo e emissão do sucessor ocorrem atomicamente.
- Em família ativa, no máximo um membro permanece utilizável como vigente.
- Token consumido não é reenviado.
- Concorrência dentro da janela máxima de cinco segundos retorna erro seguro e recuperável sem reemitir o token vencedor.
- Reutilização confirmada fora da janela provoca revogação da família e da sessão.
- Estado e transação não dependem da memória de um único processo.

### 10.4 Cardinalidades de sessão e renovação

| Origem | Destino | Cardinalidade |
|---|---|---|
| `Account` | `Session` | `1 : 0..N` |
| `Session` estabelecida e em fase renovável | `RefreshTokenFamily` | `1 : 1` |
| `RefreshTokenFamily` estabelecida | `RefreshToken` | `1 : 1..N` ao longo do ciclo de vida |

A existência de múltiplos membros na família é histórica e operacional. Ela não significa que múltiplos tokens possam ser utilizados simultaneamente. A família estabelecida contém o membro inicial e seus sucessores conforme a retenção operacional aplicável; isso não estabelece retenção ilimitada após o encerramento.

A associação `Session 1 : 1 RefreshTokenFamily` durante a fase renovável é uma escolha compatível com os fluxos da V1, não uma cardinalidade expressamente imposta por `IAS-DEC-029`. No ciclo de vida geral, uma sessão possui `0..1` família. Sua aprovação não autoriza família paralela nem substituição de família para contornar reutilização ou revogação.

---

## 11. Entidades de autenticação de serviço

### 11.1 `ServiceClient`

#### Responsabilidade

`ServiceClient` representa a identidade própria da aplicação consumidora ao realizar chamadas internas autenticadas ao IAS.

#### Ownership

Pertence à instância do IAS. Não é uma conta humana, não possui sessão de usuário e não recebe administração implicitamente.

#### Atributos lógicos mínimos

| Atributo | Regra lógica |
|---|---|
| `id` | Identificador interno estável e opaco. |
| `client_id` | Identificador público estável e único na instância. |
| `display_name` | Nome operacional opcional. |
| Disponibilidade operacional | Condição que permite ou impede autenticar o cliente; nome e valores completos ficam no documento 04. |
| `allowed_audiences` | Audiências que podem ser emitidas para o cliente. |
| `allowed_scopes` | Escopos explicitamente permitidos. |
| `created_at` | Instante de criação. |
| `updated_at` | Instante da última alteração relevante. |

#### Invariantes

- `client_id` é único na instância.
- Cliente inativo não obtém token de serviço.
- Audiência e escopos emitidos são subconjuntos do permitido.
- Identidade de serviço não concede administração de contas.
- Identidade de usuário não substitui autenticação de serviço.
- Escopos de serviço não substituem capacidades do usuário nem regras de domínio.

### 11.2 `ServiceCredential`

#### Responsabilidade

`ServiceCredential` representa a identidade lógica e o ciclo de vida de uma credencial associada ao `ServiceClient`, incluindo seu material verificável enquanto ela for corrente. Um registro eventualmente preservado após substituição não permanece apto à autenticação e não conserva o digest anterior.

#### Atributos lógicos mínimos

| Atributo | Regra lógica |
|---|---|
| `id` | Identificador interno estável e opaco. |
| `service_client_id` | Cliente titular. |
| `secret_digest` | Digest do segredo aleatório exclusivo enquanto a credencial conserva material verificável corrente. O digest é removido ou desassociado quando a credencial é substituída; eventual registro retido após a substituição não preserva esse material. |
| Disponibilidade operacional | Condição que permite ou impede o uso da credencial; nome e valores completos ficam no documento 04. |
| `created_at` | Instante de criação. |
| `updated_at` | Instante da última substituição ou alteração. |

#### Invariantes

- Cada credencial pertence a exatamente um cliente de serviço.
- Um cliente de serviço pode possuir zero ou mais credenciais ao longo de seu ciclo de vida. Em qualquer instante, existe no máximo uma credencial corrente por cliente. Somente a credencial corrente pode ser utilizável, embora ela possa permanecer corrente e estar operacionalmente indisponível. Um cliente provisionado e pronto para autenticação possui exatamente uma credencial corrente e utilizável. Credenciais substituídas não são correntes, não são utilizáveis e, quando seus registros forem retidos, não preservam o digest anterior. Credenciais simultaneamente utilizáveis não são permitidas na V1.
- “Corrente” é uma condição lógica que identifica a única credencial do cliente cujo material verificável ainda não foi substituído. Não constitui novo estado canônico. Conforme `IAS-DEC-057`, sua representação física em 07 terá garantia estrutural, sem booleano genérico desprovido de invariante de unicidade.
- O segredo completo nunca é persistido, enviado ao navegador ou reutilizado como token.
- A substituição descarta o digest anterior; auditoria não contém o segredo nem seu digest.
- Credencial inativa não autentica o cliente.
- A V1 possui um único mecanismo: `client_id` e segredo trocados por token de serviço assinado.

### 11.3 Cardinalidade

```text
ServiceClient: 1 : 0..N ServiceCredential ao longo do ciclo de vida
Em qualquer instante: 0..1 ServiceCredential corrente por ServiceClient
Somente a ServiceCredential corrente pode ser utilizável
ServiceClient provisionado e pronto: exatamente uma ServiceCredential corrente e utilizável
```

A separação das entidades permite substituir a credencial sem redefinir a identidade do cliente. A multiplicidade representa o ciclo de vida conceitual, sem exigir retenção física de registros substituídos; um registro eventualmente retido não conserva o digest anterior. A credencial corrente pode estar operacionalmente indisponível, e somente ela pode ser utilizável. A substituição sem sobreposição permanece a baseline operacional da V1. Seu procedimento, incluindo ordem de distribuição, ativação, descarte do digest anterior, falhas e rollback seguro, será definido nos documentos 09 e 11. Qualquer período com duas credenciais simultaneamente utilizáveis exige deliberação prévia. “Um único mecanismo” em `IAS-DEC-034` não constitui prova suficiente de cardinalidade histórica `1:1`.

---

## 12. Chaves e configuração

### 12.1 `SigningKey`

#### Responsabilidade

`SigningKey` representa o ciclo lógico das chaves usadas para assinar tokens e publicar material de validação. Sua identidade, ativação, publicação e retirada justificam a classificação como entidade lógica, sem obrigar tabela ou armazenamento dos metadados no banco. Pertence exclusivamente à instância; a chave privada permanece sob custódia do mecanismo de segredos.

#### Atributos lógicos mínimos

| Atributo | Regra lógica |
|---|---|
| `id` | Identidade lógica interna estável e opaca que permite referenciar o material criptográfico independentemente de sua representação de publicação; não exige um segundo identificador físico além de `kid`. |
| `kid` | Identificador estável usado no cabeçalho dos tokens e no JWKS. |
| `algorithm` | Na V1, `ES256`. |
| `public_material` | Material público necessário à validação. |
| `private_key_reference` | Referência ao material privado mantido no mecanismo de segredos. |
| `lifecycle_state` | Estado lógico de uso e publicação; valores completos ficam no documento 04. |
| `activated_at` | Instante de ativação, quando aplicável. |
| `retire_after` | Limite de publicação durante transição ordinária, quando aplicável. |
| `created_at` | Instante de criação. |

#### Invariantes

- `kid` é único entre chaves simultaneamente relevantes na instância.
- A chave privada não é armazenada no banco nem no repositório.
- O algoritmo da V1 é `ES256`.
- Existe uma chave ativa identificável para emissão normal.
- Chave anterior permanece publicável por período superior à validade máxima do token mais clock skew, salvo retirada emergencial por comprometimento.
- Rotação ordinária ocorre no máximo a cada 90 dias.
- Geração, ativação, substituição e remoção são auditadas.
- O JWKS é derivado somente das chaves publicáveis.

### 12.2 `InstanceConfiguration`

#### Responsabilidade

`InstanceConfiguration` representa o conjunto lógico de parâmetros validados que especializam uma instância sem remover proteções mínimas. Pertence exclusivamente à instância. “Agregado lógico de parâmetros” não designa agregado transacional, entidade persistente ou fonte de verdade adicional para contas, papéis e capacidades.

#### Grupos lógicos mínimos

- identificação da instância, emissor e audiências;
- origens permitidas e topologia web;
- política de criação de contas;
- política de senha;
- duração de tokens e sessões;
- limites de sessões simultâneas;
- rate limiting e proteção contra força bruta;
- parâmetros de cookies e CSRF;
- referências a segredos e chaves;
- parâmetros operacionais e de observabilidade permitidos.

#### Invariantes

- Existe uma configuração efetiva por instância.
- Configuração inválida ou insegura impede ativação da instância.
- Configuração não reduz baselines obrigatórias.
- Segredos não são incorporados ao conteúdo persistido quando devem permanecer no mecanismo externo.
- Mudanças sensíveis são auditadas.
- A configuração não secreta provém de arquivo versionável validado por schema; segredos são fornecidos por variáveis de ambiente ou mecanismo externo, conforme `IAS-DEC-038`.
- Formato concreto, schema, precedência detalhada e validação executável pertencem ao documento 11.

### 12.3 Relação entre configuração e chaves

`InstanceConfiguration` governa os parâmetros de emissão, validação e rotação, mas não contém a chave privada. Essa é uma dependência lógica de política, não uma associação persistente obrigatória nem uma foreign key. Uma instância pode possuir zero ou mais elementos `SigningKey` conforme sua fase operacional, mas precisa de chave ativa antes de emitir tokens assinados. A ausência de chave necessária impede prontidão; o zero não representa uma instância apta à emissão.

---

## 13. Auditoria

### 13.1 `AuditEvent`

#### Responsabilidade

`AuditEvent` representa um registro append-only de ação ou resultado relevante para identidade, credencial, autenticação, sessão, autorização, administração, configuração sensível, chaves ou segurança.

#### Atributos conceituais mínimos

| Atributo | Regra lógica |
|---|---|
| `id` | Identificador estável do evento. |
| `type` | Categoria ou tipo do evento; catálogo definitivo fica no documento 12. |
| `result` | Resultado observado. |
| `occurred_at` | Instante UTC do evento. |
| `actor_reference` | Referência lógica opcional ao ator humano, de serviço ou operacional. |
| `target_reference` | Referência lógica opcional ao alvo. |
| `session_reference` | Referência lógica opcional à sessão. |
| `technical_origin` | Origem técnica minimizada permitida. |
| `request_id` | Identificador de correlação recebido ou gerado. |
| `metadata` | Metadados estritamente permitidos pelo catálogo futuro. |

#### Invariantes

- Eventos são append-only no nível da aplicação IAS.
- Evento já registrado não é reescrito para representar novo resultado.
- Referências a ator, alvo e sessão são lógicas e opcionais; ator e alvo conhecidos e aplicáveis são registrados conforme `IAS-DEC-039`. Opcionalidade não autoriza omitir contexto disponível exigido pela auditoria.
- A ausência posterior da entidade referenciada não invalida o evento.
- Senhas, tokens completos, segredos, cookies e hashes de credenciais são proibidos.
- O acesso à auditoria é restrito e também auditado.
- Após exclusão ou anonimização, identificadores necessários à segurança são pseudonimizados conforme política do documento 12.
- Auditoria não contém perfil ou evento de domínio por conveniência.

#### Retenção baseline

| Categoria | Retenção padrão |
|---|---:|
| Auditoria de segurança | 365 dias |
| Logs operacionais | 30 dias |
| Métricas agregadas | 90 dias |

Somente a primeira linha representa diretamente `AuditEvent`. Logs e métricas não são entidades deste modelo. Prazos configuráveis, catálogo e procedimentos de retenção pertencem ao documento 12.

---

## 14. Conceitos auxiliares de segurança e operação

### 14.1 Regra geral

Os conceitos desta seção representam estado necessário ao comportamento aprovado, mas não determinam tecnologia, banco, tabela ou estrutura física.

Quando distribuídos, eles não podem depender exclusivamente da memória de um processo.

### 14.2 `RateLimitState`

Representa contagem e janela por dimensão explícita de limitação.

Dimensões baseline:

| Dimensão | Limite aprovado |
|---|---:|
| Login por conta normalizada | 5 tentativas em 15 minutos |
| Login por IP | 100 tentativas em 15 minutos |
| Renovação por sessão | 30 tentativas por minuto |
| Operações administrativas por conta | 60 por minuto |

Invariantes:

- dimensões combinam-se sem revelar a existência da conta;
- contagem é compartilhada entre processos;
- limites somente variam dentro de pisos e tetos seguros;
- expiração de janela é determinística;
- limite excedido produz auditoria e métricas sem dados sensíveis.

### 14.3 `LoginFailureState`

Representa falhas consecutivas e bloqueio temporário associado à chave normalizada de conta, inclusive quando a resposta externa não confirma sua existência.

Atributos conceituais:

- chave protegida de contagem;
- quantidade de falhas consecutivas;
- início ou referência da janela;
- limite de bloqueio;
- instante até o qual novas tentativas válidas permanecem bloqueadas.

Invariantes:

- dez falhas consecutivas produzem bloqueio de 15 minutos;
- autenticação válida ou término seguro da janela zera o contador;
- bloqueio é separado de `account_status`;
- estado é distribuído;
- resposta pública permanece resistente a enumeração;
- bloqueio, recuperação e limites excedidos são auditados.

### 14.4 `IdempotencyRecord`

Representa a proteção lógica contra repetição inconsistente de criações administrativas e escritas não naturalmente idempotentes.

Invariantes:

- o registro possui identidade interna UUIDv7 própria, sem substituir a unicidade lógica de solicitante + operação + chave durante a validade;
- a mesma chave no mesmo escopo não produz efeitos incompatíveis;
- repetição com conteúdo conflitante é rejeitada conforme contrato futuro;
- o registro não armazena senha, segredo ou token completo;
- é conceito persistente e durável do IAS: solicitante + operação + chave são únicos na validade; fingerprint seguro, estado, resultado/referência mínima e instantes de criação, conclusão e expiração compõem sua representação lógica; TTL padrão de 24 horas;
- reserva/conclusão coordenadas não duplicam efeitos; a chave não confere autorização; não persistir material secreto nem corpo HTTP completo indiscriminado;
- tabela e constraints concretas pertencem a 07, contrato público a 08 e segurança do fingerprint a 09, conforme `IAS-DEC-059`.

### 14.4.1 Evidência contingencial de contenção

Conceito auxiliar persistente de segurança/auditoria, sem se tornar entidade de domínio nem novo estado de `AuditEvent`. Quando a contenção for persistível e o caminho normal de auditoria falhar, sua evidência mínima será durável no próprio PostgreSQL e coordenada com o efeito de segurança, conforme `IAS-DEC-060`. Comporta identidade interna UUIDv7, tipo/resultado, ator/alvo conhecidos, sessão aplicável, `request_id`, instante UTC, correlação, metadados não sensíveis e estado/instante de reconciliação. Schema em 07; reconciliação, retenção, acesso e exportação em 12. `AuditEvent` permanece append-only nas operações normais do IAS; o papel de runtime não possui autorização para `UPDATE` ou `DELETE`. A exceção operacional controlada de pseudonimização aprovada em Q19 permite, exclusivamente a um papel operacional separado do runtime e das permissões administrativas ordinárias, `UPDATE(actor_reference, target_reference)`, sem `DELETE` e sem alteração das demais colunas. `session_reference` permanece fora desse grant. Essa exceção é auditável, não autoriza edição genérica de eventos nem torna a auditoria editável pelo runtime normal, conforme `07` §10.1 e `12` §16.

### 14.5 `SessionCsrfState`

Representa o vínculo lógico da prova CSRF com a sessão quando operações autenticadas por cookie a exigirem.

Invariantes:

- a prova é ligada à sessão;
- é enviada fora do cookie de renovação;
- requisições modificadoras também validam `Origin` presente e permitido;
- seu valor sensível não aparece em logs ou auditoria;
- formato, rotação e persistência pertencem aos documentos 09 e 10.

---

## 15. Artefatos transitórios

### 15.1 `UserAccessToken`

JWT assinado de curta duração, emitido a partir de conta e sessão aptas.

Claims mínimos:

```text
iss, aud, sub, exp, iat, nbf, jti, sid,
roles, capabilities, authorization_version
```

Invariantes:

- JWS com `ES256`;
- cabeçalho contém `typ`, `alg` e `kid`;
- duração padrão de dez minutos;
- clock skew máximo de 60 segundos;
- não contém segredo, perfil de domínio ou dado pessoal desnecessário;
- papéis e capacidades são minimizados, ordenados deterministicamente e limitados;
- não é fonte de verdade da sessão;
- não é persistido no navegador em `localStorage` ou `sessionStorage` pelo padrão do IAS;
- pode permanecer tecnicamente válido até expirar após revogação local da sessão, salvo mecanismo futuro aplicável.

O IAS poderá registrar metadados permitidos de emissão, mas não precisa persistir cada JWT como entidade para validá-lo localmente.

### 15.2 `ServiceAccessToken`

Token assinado de curta duração emitido após autenticação válida do `ServiceClient`.

Invariantes:

- duração padrão de cinco minutos;
- audiência e escopos são explícitos;
- não cria sessão de usuário;
- não concede administração implicitamente;
- não é o próprio segredo do cliente;
- não é enviado ao navegador;
- chamadas internas protegidas rejeitam identidade de usuário isolada.

### 15.3 `CsrfToken`

Prova entregue fora do cookie e validada pelo IAS para operações modificadoras autenticadas por cookie. Seu estado de vínculo pode ser representado por `SessionCsrfState`, sem promover o valor completo a entidade persistente.

### 15.4 `JwksDocument`

Representação pública derivada das `SigningKey` publicáveis.

Invariantes:

- contém somente material público;
- permite localizar chave por `kid`;
- respeita a coexistência necessária durante rotação ordinária;
- não contém chave privada nem referência explorável ao mecanismo de segredos;
- consumidores atualizam o conjunto em `kid` desconhecido e respeitam cache máximo de cinco minutos.

---

## 16. Regras consolidadas de relacionamento

### 16.1 Matriz de cardinalidades

| Origem | Relação | Destino | Cardinalidade | Regra principal |
|---|---|---|---|---|
| `Account` | possui | `Credential` | `1 : 0..N` | V1 admite somente senha e no máximo uma credencial de senha vigente. |
| `Account` | recebe por | `AccountRole` | `1 : 0..N` | O vínculo conta–papel é único. |
| `Role` | participa de | `AccountRole` | `1 : 0..N` | Um papel pode alcançar várias contas. |
| `Role` | agrupa por | `RoleCapability` | `1 : 0..N` | O vínculo papel–capacidade é único. |
| `Capability` | participa de | `RoleCapability` | `1 : 0..N` | Uma capacidade pode integrar vários papéis. |
| `Account` | inicia | `Session` | `1 : 0..N` | Limites simultâneos dependem da categoria. |
| `Session` | possui | `RefreshTokenFamily` | `1 : 0..1` no ciclo de vida geral; `1 : 1` na fase renovável | Escolha deste modelo; família é invalidada com a sessão e não pode ser substituída para manter a mesma sessão renovável. |
| `RefreshTokenFamily` | contém ao longo do tempo | `RefreshToken` | `1 : 1..N` | No máximo um membro é utilizável como vigente. |
| `ServiceClient` | possui ao longo do ciclo de vida | `ServiceCredential` | `1 : 0..N` | Em qualquer instante existe no máximo uma credencial corrente; somente a corrente pode ser utilizável; cliente provisionado e pronto possui exatamente uma corrente e utilizável. |
| `RefreshToken` predecessor | é substituído por | `RefreshToken` sucessor | `0..1 : 0..1` | Mesma família, sem ciclos; ausência de sucessor não implica aptidão. |
| `InstanceConfiguration` | governa políticas de | `SigningKey` | Não estabelece cardinalidade de associação persistente | Dependência de política; emissão exige chave ativa. |
| Entidades relevantes | são referenciadas por | `AuditEvent` | `0..1 : 0..N` por papel lógico | Referências são opcionais e sobrevivem conceitualmente à remoção do alvo. |

### 16.2 Integridade entre conta, credencial e sessão

- Sessão não existe sem conta.
- Credencial não existe sem conta.
- Conta sem credencial de senha ativa não autentica por senha.
- Sessão válida não torna credencial inválida apta a novo login.
- Condições que impedem renovação são reavaliadas pelo IAS.
- Alteração própria da senha revoga todas as demais sessões; a sessão responsável somente pode ser preservada com novos artefatos. Substituição administrativa revoga todas as sessões da conta alvo.
- Na sessão preservada após alteração própria da senha, o membro vigente anterior torna-se não utilizável atomicamente com a emissão de um único sucessor na mesma família.
- Alterações compostas exigidas pelos casos de uso devem ser consistentes no nível funcional; falha não deixa credencial ou sessões em estado parcial observável. Garantias físicas ficam no documento 07.

### 16.3 Integridade da autorização

- Não existe concessão direta `Account`–`Capability` na V1.
- Papel e capacidade inativos não produzem autorização efetiva nova.
- Toda mudança efetiva é refletida por nova `authorization_version` das contas afetadas.
- Renovação posterior emite autorização vigente.
- Token já emitido pode permanecer válido somente durante sua curta validade.
- Remoção de privilégio administrativo revoga sessões administrativas pertinentes.

### 16.4 Integridade da renovação

- Família e membros não existem sem sessão.
- Revogação de sessão alcança a família.
- Consumo de membro e emissão de sucessor são atômicos.
- Um membro consumido nunca volta ao estado utilizável.
- A preservação da sessão após alteração própria da senha não cria outra família nem intervalo com dois membros utilizáveis.
- Reapresentação do membro consumido dentro da janela técnica e reuse confirmado após ela possuem consequências distintas conforme 10 §6.2; o intervalo não comprova legitimidade nem distingue atacante com artefatos aptos.
- O limite absoluto da sessão prevalece sobre qualquer expiração de membro.

### 16.5 Integridade de serviço

- `ServiceCredential` não existe sem `ServiceClient`. Em qualquer instante, existe no máximo uma credencial corrente por cliente, e somente ela pode ser utilizável. Credencial substituída não autentica e não conserva o digest anterior quando seu registro for retido.
- Cliente ou credencial inativos não obtêm token de serviço.
- Escopos e audiência apresentados não ampliam os permitidos.
- Serviço não herda papéis ou capacidades de contas humanas.

### 16.6 Integridade após restauração

- Restore não pode reativar silenciosamente sessões ou credenciais previamente revogadas, substituídas, desabilitadas ou comprometidas.
- A preservação segura das revogações de sessões e de credenciais deve ser demonstrada separadamente.
- Se a preservação das revogações de sessão não puder ser demonstrada, todas as sessões são invalidadas conservadoramente.
- Se a segurança das credenciais restauradas não puder ser demonstrada, a instância permanece fora de tráfego até medida conservadora que impeça seu uso indevido.
- O descarte de verificadores no estado corrente não declara eliminação retroativa de cópias de backup. Sua proteção e retenção pertencem aos procedimentos especializados.
- Esses invariantes preservam `IAS-DEC-018` e `IAS-UC-OPS-009`, sem introduzir entidade de backup nem procedimento físico de recuperação no documento 03. O procedimento pertence ao documento 11, com retenção no documento 12.

---

## 17. Desativação, revogação, exclusão e anonimização

### 17.1 Separação conceitual

Os conceitos possuem finalidades distintas:

| Conceito | Finalidade |
|---|---|
| Desativação | Impedir uso operacional futuro de uma entidade configurável ou identidade. |
| Revogação | Encerrar a continuidade ou validade renovável de sessão, família ou artefato associado. |
| Consumo | Marcar membro de renovação como já utilizado e não reutilizável. |
| Exclusão | Remover dados conforme fluxo autorizado e política aplicável. |
| Anonimização ou pseudonimização | Reduzir ou dissociar identificadores conforme finalidade e retenção aprovadas. |

Esses conceitos não devem ser reduzidos a um campo genérico `deleted`.

### 17.2 Regras da V1

- `Account` é desabilitada por `account_status = disabled`.
- `Credential` é invalidada por `credential_status = disabled` ou `compromised`.
- `Role` e `Capability` podem ser desativados.
- Na V1, não existe exclusão física administrativa nem reativação de `Role` ou `Capability`, estejam ou não em uso; desativação preserva os vínculos até remoção explicitamente autorizada.
- `Session` e `RefreshTokenFamily` são revogados.
- `RefreshToken` é consumido uma única vez.
- `ServiceClient` e `ServiceCredential` possuem disponibilidade operacional própria.
- Verificadores de senha substituídos não são preservados; a credencial de serviço segue a seção 11.2.
- Digests de membros consumidos de renovação são preservados para detecção de reutilização conforme a seção 10.3, sujeitos a retenção operacional posteriormente definida.
- A auditoria mantém rastreabilidade permitida sem material sensível.

### 17.3 Fluxos posteriores

Fluxos completos de exclusão, anonimização, pseudonimização, retenção e coordenação com a aplicação consumidora permanecem reservados ao documento 12 e aos contratos de integração aplicáveis.

Este documento não determina cascatas físicas de exclusão.

---

## 18. Elementos deliberadamente ausentes da V1

### 18.1 Funcionalidades futuras sem entidade implementável

Os conceitos abaixo não originam entidades, tabelas, atributos ativos ou endpoints parciais na V1:

- convite;
- aprovação operacional de cadastro;
- prova de verificação de e-mail ou outro identificador;
- recuperação autônoma de acesso;
- redefinição de senha sem sessão autenticada;
- senha temporária;
- troca obrigatória de senha;
- MFA;
- autenticação sem senha;
- provedores externos;
- introspecção pública para operações críticas;
- reautenticação por escopo;
- grant de reautenticação;
- autogestão de múltiplas sessões pelo usuário;
- eventos externos, outbox e reconciliação automatizada.

Os estados canônicos que antecipam evolução permanecem separados, mas seus fluxos futuros não são implementados por inferência.

### 18.2 Entidades de domínio proibidas

O modelo do IAS não contém:

- curso, matrícula ou progresso;
- assinatura, pagamento ou compra;
- pedido, reserva ou agenda;
- profissional, disponibilidade ou serviço de negócio;
- conteúdo, licença ou prazo de acesso;
- organização de domínio;
- propriedade de recurso;
- perfil completo da aplicação consumidora.

Uma chave de capacidade relacionada a esses vocabulários não cria nenhuma dessas entidades no IAS.

---

## 19. Fronteira com a aplicação consumidora

### 19.1 Vínculo permitido

`IAS.Account.id` é exposto como `sub` e utilizado como chave lógica única pela aplicação consumidora, sem integridade física entre bancos.

### 19.2 Vínculos proibidos

- foreign key entre os bancos;
- transação distribuída coordenada pelo IAS;
- cópia de perfil completo para o IAS;
- armazenamento de direitos de domínio no token ou na sessão;
- uso de duração da sessão como prazo de matrícula, assinatura ou acesso;
- interpretação pelo IAS da semântica de uma chave de capacidade.

### 19.3 Composição final da autorização

```text
sessão válida
AND conta habilitada
AND capacidade presente
AND política genérica satisfeita
AND regra de domínio satisfeita
```

Os quatro primeiros termos podem envolver dados e controles do IAS. O último pertence exclusivamente à aplicação consumidora.

---

## 20. Rastreabilidade

A referência identifica o fundamento ou a restrição aplicável, não transforma cada requisito em entidade. As classificações distinguem suporte lógico da V1, fronteiras futuras e detalhamento encaminhado. Requisitos de procedimento, teste ou domínio consumidor não exigem entidade funcional no IAS.

### 20.1 Decisões canônicas por área

| Área | Decisões | Natureza |
|---|---|---|
| Isolamento, dados mínimos e domínio | `IAS-DEC-001`, `IAS-DEC-002`, `IAS-DEC-003`, `IAS-DEC-004`, `IAS-DEC-011`, `IAS-DEC-012`, `IAS-DEC-035` | Restrições transversais |
| Escopo, atores e persistência por categoria | `IAS-DEC-013`, `IAS-DEC-014`, `IAS-DEC-015` | V1 e exclusões |
| Conta e credencial | `IAS-DEC-019`, `IAS-DEC-020`, `IAS-DEC-021`, `IAS-DEC-022`, `IAS-DEC-023` | V1 — modelo e efeitos |
| Autorização | `IAS-DEC-024`, `IAS-DEC-025`, `IAS-DEC-026`, `IAS-DEC-043` a `IAS-DEC-052` | V1 — vínculos, contextos, autoridade, metadados e invariantes |
| Sessão e renovação | `IAS-DEC-005`, `IAS-DEC-006`, `IAS-DEC-007`, `IAS-DEC-008`, `IAS-DEC-027`, `IAS-DEC-028`, `IAS-DEC-029` | V1 — modelo e artefatos |
| Tokens e chaves | `IAS-DEC-006`, `IAS-DEC-007`, `IAS-DEC-025`, `IAS-DEC-027`, `IAS-DEC-030`, `IAS-DEC-031` | V1 — emissão e validação |
| Segurança web e abuso | `IAS-DEC-032`, `IAS-DEC-033` | V1 — conceitos auxiliares |
| Serviço | `IAS-DEC-014`, `IAS-DEC-027`, `IAS-DEC-034` | V1 — identidade e credencial |
| Configuração, stack e idempotência | `IAS-DEC-011`, `IAS-DEC-036`, `IAS-DEC-037`, `IAS-DEC-038` | Baselines preservadas; detalhe posterior |
| Auditoria e observabilidade | `IAS-DEC-039`, `IAS-DEC-040` | Modelo conceitual e procedimentos posteriores |
| Recuperação, capacidade e validação | `IAS-DEC-016`, `IAS-DEC-017`, `IAS-DEC-018`, `IAS-DEC-041`, `IAS-DEC-042` | Invariantes de recuperação; metas e evidências posteriores |
| Introspecção e reautenticação | `IAS-DEC-009`, `IAS-DEC-010` | Futuro — fora da V1 |

### 20.2 Requisitos por entidade, artefato ou restrição

| Elemento ou área | Requisitos e fontes | Cobertura / destino | Natureza |
|---|---|---|---|
| `Account` | `IAS-REQ-FUN-001`, `IAS-REQ-FUN-002`, `IAS-REQ-FUN-003`, `IAS-REQ-FUN-004`, `IAS-REQ-FUN-005`, `IAS-REQ-FUN-007`, `IAS-REQ-FUN-008`, `IAS-REQ-FUN-017`, `IAS-REQ-FUN-042` | 8.1, 9 e 19 | V1 — modelado |
| `Credential` | `IAS-REQ-FUN-009`, `IAS-REQ-FUN-010`, `IAS-REQ-FUN-011`, `IAS-REQ-FUN-015`, `IAS-REQ-FUN-016`, `IAS-REQ-FUN-017`, `IAS-REQ-FUN-018`, `IAS-REQ-FUN-052` | 8.2, 10.1 e 16.2 | V1 — modelado |
| `Role`, `Capability` e vínculos | `IAS-REQ-FUN-007`, `IAS-REQ-FUN-038`, `IAS-REQ-FUN-039`, `IAS-REQ-FUN-040`, `IAS-REQ-FUN-042`, `IAS-REQ-FUN-043`, `IAS-REQ-FUN-059` a `IAS-REQ-FUN-075` conforme aplicável | 9, 16.3 e registro de sincronização da seção 27 | V1 — modelado conceitualmente; sem antecipar semântica completa do 05 |
| `Session` | `IAS-REQ-FUN-019`, `IAS-REQ-FUN-021`, `IAS-REQ-FUN-023`, `IAS-REQ-FUN-024`, `IAS-REQ-FUN-025`, `IAS-REQ-FUN-026`, `IAS-REQ-FUN-027`, `IAS-REQ-FUN-028`, `IAS-REQ-FUN-029`, `IAS-REQ-FUN-030` | 10.1 e 16 | V1 — modelado |
| `RefreshTokenFamily` e `RefreshToken` | `IAS-REQ-FUN-024`, `IAS-REQ-FUN-025`, `IAS-REQ-FUN-026`, `IAS-REQ-FUN-030`, `IAS-REQ-FUN-034`, `IAS-REQ-FUN-035`, `IAS-REQ-FUN-052` | 10.2 a 10.4 e 16.4 | V1 — modelado |
| `UserAccessToken` | `IAS-REQ-FUN-031`, `IAS-REQ-FUN-032`, `IAS-REQ-FUN-033`, `IAS-REQ-FUN-043`, `IAS-REQ-FUN-045`, `IAS-REQ-FUN-052` | 15.1 e 19 | V1 — modelado |
| Serviço: cliente, credencial e token | `IAS-REQ-FUN-049`, `IAS-REQ-FUN-052`, `IAS-REQ-FUN-053` | 11, 13 e 15.2 | V1 — modelado |
| `SigningKey` e `JwksDocument` | `IAS-REQ-FUN-031`, `IAS-REQ-FUN-036`, `IAS-REQ-FUN-037`, `IAS-REQ-FUN-052` | 12.1 e 15.4 | V1 — modelado |
| `InstanceConfiguration` | `IAS-REQ-FUN-006`, `IAS-REQ-FUN-016`, `IAS-REQ-FUN-021`, `IAS-REQ-FUN-029`, `IAS-REQ-FUN-055`, `IAS-REQ-FUN-056`, `IAS-REQ-FUN-057` | 12.2 e 12.3; detalhes no documento 11 | V1 — modelado |
| `AuditEvent` | `IAS-REQ-FUN-053` | 13 | V1 — modelado |
| `RateLimitState` e `LoginFailureState` | `IAS-REQ-FUN-020`, `IAS-REQ-FUN-049` | 14.2 e 14.3 | V1 — modelado |
| `SessionCsrfState`, `CsrfToken` e origem | `IAS-REQ-FUN-050`, `IAS-REQ-FUN-051` | 12.2, 14.5 e 15.3 | V1 — modelado |
| `IdempotencyRecord` | `IAS-DEC-037`, `IAS-DEC-059`, `IAS-REQ-DEC-025`, `IAS-REQ-FUN-075`; documento 02, seção 5.3 | 14.4; identidade e escopo lógico aprovados; schema em 07 e contrato em 08 | V1 — conceito auxiliar persistente |
| Sinais para alertas e saúde operacional | `IAS-REQ-FUN-054`, `IAS-REQ-FUN-058` | 13 e 12; documentos 06, 11 e 12 | Detalhe encaminhado; não exige entidade funcional própria |
| Fronteiras futuras | `IAS-REQ-FUN-012`, `IAS-REQ-FUN-013`, `IAS-REQ-FUN-014`, `IAS-REQ-FUN-022`, `IAS-REQ-FUN-041`, `IAS-REQ-FUN-044`, `IAS-REQ-FUN-046`, `IAS-REQ-FUN-047`, `IAS-REQ-FUN-048` | 18.1; concessão direta excluída em 9 e 16.3 | Futuro — excluído da implementação da V1 |
| Isolamento, serviço e minimização | `IAS-REQ-PRE-001`, `IAS-REQ-PRE-002`, `IAS-REQ-PRE-003`, `IAS-REQ-PRE-004`, `IAS-REQ-PRE-005` | 4, 8 e 19 | Restrição transversal |
| Validação e domínio consumidor | `IAS-REQ-INT-001`, `IAS-REQ-INT-002`, `IAS-REQ-INT-005`, `IAS-REQ-INT-006` | 4.3, 15 e 19 | V1 — fronteira de integração |
| Autenticação de serviço | `IAS-REQ-INT-003` | 11 e 15.2 | V1 — modelado |
| Renovação exclusiva ao IAS | `IAS-REQ-INT-004` | 10 e 19.2 | Restrição transversal |
| Estado local após logout | `IAS-REQ-INT-007` | `UserAccessToken` transitório, seção 15.1; `IAS-UC-AUTH-003` | Responsabilidade consumidora; contrato no documento 08 |
| Segurança, isolamento e minimização | `IAS-REQ-NFR-001`, `IAS-REQ-NFR-002`, `IAS-REQ-NFR-003`, `IAS-REQ-NFR-004`, `IAS-REQ-NFR-005` | 4, 5 e invariantes das entidades | Restrição transversal |
| Observabilidade e auditoria | `IAS-REQ-NFR-006`, `IAS-REQ-NFR-007`, `IAS-REQ-NFR-017` | 13, 14 e 17; detalhes no documento 12 | V1 — modelado e detalhe encaminhado |
| Testabilidade | `IAS-REQ-NFR-008` | 23 e 24; execução no documento 13 | Detalhe encaminhado |
| Versionamento e compatibilidade | `IAS-REQ-NFR-009`, `IAS-REQ-NFR-015` | 5.2 e 21; documentos 07, 08, 11 e 13 | Restrição transversal; implementação encaminhada |
| Implantação e operação isoladas | `IAS-REQ-NFR-010`, `IAS-REQ-NFR-013` | 4.1, 12 e 16.6; documento 11 | Restrição transversal |
| Validação local resiliente | `IAS-REQ-NFR-011` | 15.1 e 15.4 | V1 — artefatos de validação |
| Configuração controlada | `IAS-REQ-NFR-012` | 12.2 | V1 — modelado |
| Integração explícita | `IAS-REQ-NFR-014` | 4.3, 11, 15 e 19 | V1 — fronteira de integração |
| Capacidade, desempenho e recuperação | `IAS-REQ-NFR-016` | 16.6; metas de `IAS-DEC-016`, `IAS-DEC-017` e `IAS-DEC-018` | Restrição preservada; arquitetura e evidências nos documentos 06, 11 e 13 |
| Exclusões do domínio consumidor | `IAS-REQ-OOS-001`, `IAS-REQ-OOS-002`, `IAS-REQ-OOS-003`, `IAS-REQ-OOS-004`, `IAS-REQ-OOS-005`, `IAS-REQ-OOS-006`, `IAS-REQ-OOS-007`, `IAS-REQ-OOS-008`, `IAS-REQ-OOS-009`, `IAS-REQ-OOS-010` | 4.2, 18.2 e 19 | Fora do IAS — responsabilidade consumidora |

### 20.3 Casos de uso e efeitos suportados

| Casos de uso | Elementos e efeitos no modelo | Natureza / destino |
|---|---|---|
| `IAS-UC-AUTH-001`, `IAS-UC-AUTH-002`, `IAS-UC-AUTH-003` | Conta, credencial, sessão, família, membros, tokens, CSRF e auditoria; login, rotação e logout | V1 — seções 8, 10, 13 a 16 |
| `IAS-UC-CRED-001` | Verificador substituído, demais sessões revogadas, membro anterior inutilizado e sucessor único na mesma família da sessão preservada | V1 — 8.2, 10.1 a 10.3 e 16.2 |
| `IAS-UC-CRED-002` | Verificador substituído e todas as sessões da conta alvo revogadas | V1 — 8.2, 10.1 e 16.2 |
| `IAS-UC-CRED-003` | Invalidação e auditoria; comprometimento preservado; disabled revoga todas as sessões ativas e famílias na mesma transação, conforme 10-Q01 | V1 — §8.2; 10 §8.1; integração proposta |
| `IAS-UC-ACCT-001`, `IAS-UC-ACCT-002`, `IAS-UC-ACCT-004` | Conta mínima, credencial inicial e vínculos autorizados; consulta minimizada; desabilitação e revogação | V1 — 8, 9, 13 e 16 |
| `IAS-UC-SESS-001`, `IAS-UC-SESS-002`, `IAS-UC-SESS-003` | Sessões identificáveis por conta, consulta administrativa e revogação individual ou em conjunto | V1 — 10, 13 e 16 |
| `IAS-UC-AUTHZ-001`, `IAS-UC-AUTHZ-002`, `IAS-UC-AUTHZ-003`, `IAS-UC-AUTHZ-004`, `IAS-UC-AUTHZ-005`, `IAS-UC-AUTHZ-006` | Papéis, capacidades e vínculos; versões de autorização e revogações administrativas por perda efetiva | V1 — 9 e 16.3 |
| `IAS-UC-INT-001`, `IAS-UC-INT-002` | Chaves, JWKS e token transitório para validação local | V1 — 12.1 e 15 |
| `IAS-UC-INT-003`, `IAS-UC-INT-005` | Autorização composta e correlação por sub; perfil e consistência pertencem à consumidora | Fronteira — 4.3 e 19; integração no documento 06 |
| `IAS-UC-INT-004` | Cliente e credencial de serviço; token curto com audiência e escopos | V1 — 11 e 15.2 |
| `IAS-UC-OPS-001` | Configuração efetiva, fontes e limites seguros | 12.2; procedimento no documento 11 |
| `IAS-UC-OPS-002` | Compatibilidade do estado persistido; sem entidade funcional de migration | Procedimento nos documentos 07 e 11 |
| `IAS-UC-OPS-003` | Configuração inicial, papéis e capacidades; bootstrap transacional e repetível | 9 e 12; procedimento no documento 11 |
| `IAS-UC-OPS-004` | Conta, credencial e vínculo administrativo inicial, sem sessão automática | 8 e 9; procedimento no documento 11 |
| `IAS-UC-OPS-005` | Identidade e ciclo lógico das chaves, publicação e auditoria | 12.1, 13 e 15.4; procedimento no documento 11 |
| `IAS-UC-OPS-006`, `IAS-UC-OPS-007` | Saúde operacional; prontidão depende de configuração, banco, migrations e chaves | Sem entidade funcional própria; documentos 06 e 11 |
| `IAS-UC-OPS-008` | Artefato protegido de recuperação, sem entidade funcional no núcleo | Procedimento no documento 11; retenção no documento 12 |
| `IAS-UC-OPS-009` | Não reativação de sessões e credenciais; medidas conservadoras antes do tráfego | 16.6; procedimento no documento 11 |
| `IAS-UC-AUTHZ-007`, `IAS-UC-AUTHZ-008` | Descrição como metadado sem efeito autorizativo; guardas de Q80 sem nova entidade | 9.1, 9.2 e seção 27 |
| `IAS-UC-AUTHZ-009`, `IAS-UC-AUTHZ-010` | Catálogos como projeções/consultas das entidades existentes, sem coleção de titulares nova | 9 e seção 27 |
| `IAS-UC-OPS-010`, `IAS-UC-OPS-011` | Concessão operacional e atualização atuam sobre entidades/vínculos existentes; não criam entidade de bypass | 9, 12 e seção 27; procedimento no documento 11 |

A cobertura de operações não cria APIs administrativas adicionais. A inicialização e o bootstrap preservam a criação consistente de conta, credencial e vínculos, sem sessão automática; a consulta não modifica essas entidades. O procedimento de backup não exige uma entidade `Backup` no modelo funcional.

---

## 21. Dependências para documentos posteriores

| Item | Natureza | Documento de destino | Bloqueante para este documento |
|---|---|---|---|
| Transições completas de conta, credencial, sessão, família, papel, capacidade, cliente e chave | Estado | `04-estados-e-transicoes.md` | Não |
| Semântica completa do cálculo de capacidades, autoridade e aplicação do catálogo administrativo já canônico | Autorização | `05-modelo-de-autorizacao.md` | Não |
| Tecnologia do estado distribuído | PostgreSQL já fixado em `IAS-DEC-053`; algoritmos/controles auxiliares detalhados posteriormente | `06-arquitetura-e-integracoes.md`, `09-seguranca-e-ameacas.md` | Não |
| Tabelas, tipos, índices, constraints e migrations | Persistência | `07-esquema-do-banco.md` | Não |
| Garantias transacionais físicas de efeitos compostos | Persistência | `07-esquema-do-banco.md` | Não |
| Rotas, payloads e erros | Contrato | `08-contratos-da-api.md` | Não |
| Formato e ciclo da prova CSRF | Segurança | `09-seguranca-e-ameacas.md`, `10-sessoes-tokens-e-reauth.md` | Não |
| Efeito de `credential_status = disabled` sobre sessões existentes | Q46 encerrada por 10-Q01; incorporada em §8.2 e §20.3 | `10` §8.1; revisão/aprovação coordenada do pacote | Não há nova escolha humana |
| Alteração própria de senha com sessão preservada: fronteira de uma transação PostgreSQL já fixada em `IAS-DEC-058`; SQL, concorrência com renovação, cookie, falhas de entrega/recuperação, apresentação posterior do token anterior, janela máxima de cinco segundos e classificação de reutilização | Sessões e renovação | `07-esquema-do-banco.md`, `08-contratos-da-api.md`, `10-sessoes-tokens-e-reauth.md` | Não, preservados os invariantes da seção 10.2 |
| Substituição de credencial de serviço sem sobreposição: o documento 07 define representação física da condição corrente, unicidade por cliente, presença condicional de `secret_digest`, descarte ou desassociação do digest anterior, impedimento de reutilização de credencial substituída, migrations e constraints; os documentos 09 e 11 detalham distribuição, ativação, falhas e rollback seguro. Eventual sobreposição exige deliberação prévia; não há obrigação de retenção física dos registros substituídos | Persistência, segurança e provisionamento | `07-esquema-do-banco.md`, `09-seguranca-e-ameacas.md`, `11-provisionamento-e-configuracao.md` | Não para a baseline da V1 |
| Formato concreto, schema e precedência detalhada da configuração, preservando as fontes de `IAS-DEC-038` | Provisionamento | `11-provisionamento-e-configuracao.md` | Não |
| Retenção operacional e eliminação dos digests de membros consumidos | Sessões e privacidade | `10-sessoes-tokens-e-reauth.md`, `12-observabilidade-auditoria-e-retencao.md` | Não, preservada a detecção de reutilização |
| Restore conservador de sessões e credenciais | Operação | `11-provisionamento-e-configuracao.md` | Não, preservados os invariantes da seção 16.6 |
| Catálogo, schema e pseudonimização de `AuditEvent` | Auditoria | `12-observabilidade-auditoria-e-retencao.md` | Não |
| Fluxos completos de exclusão e anonimização | Privacidade | `12-observabilidade-auditoria-e-retencao.md` | Não |

Não foi identificada decisão material ausente que impeça a aprovação deste documento. Qualquer detalhe posterior deverá aprofundar este modelo sem alterar decisões superiores.

---

## 22. Riscos documentais e controles

| Risco | Controle neste documento |
|---|---|
| Confundir entidade lógica com tabela | Tipos físicos, índices e constraints foram reservados ao documento 07. |
| Transformar instância isolada em multi-tenancy | `Tenant` e `tenant_id` foram explicitamente excluídos da V1. |
| Incorporar domínio por meio de capacidades | `Capability.key` foi definida como chave estrutural opaca. |
| Misturar estados da conta e credencial | Dimensões canônicas permaneceram separadas. |
| Tratar token curto como sessão | `Session` e `UserAccessToken` foram classificados separadamente. |
| Permitir replay de renovação | Família, membro, consumo único e reutilização foram modelados explicitamente. |
| Confundir verificadores substituídos com evidência operacional de renovação | Hashes de senha são descartados; digests de renovação necessários à detecção de reutilização são preservados operacionalmente. |
| Reativar estado inseguro após restore | Preservação das revogações é demonstrada ou medidas conservadoras impedem uso e tráfego indevidos. |
| Quebrar auditoria após exclusão | Referências de `AuditEvent` são lógicas e opcionais. |
| Escolher persistência distribuída prematuramente | Estado de abuso foi classificado como conceito auxiliar. |
| Implementar funcionalidade futura parcialmente | Fronteiras evolutivas não geram entidades implementáveis na V1. |

---

## 23. Critérios de aceite do documento

A aprovação histórica de v1.0.0 confirmou os critérios abaixo; a proposta atual exige nova revisão global e aprovação coordenada, incluindo Q01:

- todas as entidades necessárias à V1 estão representadas;
- nenhuma entidade de domínio consumidor foi incorporada;
- ownership e correlação entre bancos estão explícitos;
- identificadores permanecem estáveis e opacos sem escolha física antecipada;
- dimensões de estado permanecem separadas;
- a coleção extensível de credenciais não habilita métodos futuros na V1;
- hashes anteriores de senha não são preservados em registros correntes ou históricos da coleção;
- digests de renovação necessários à detecção de reutilização não são eliminados pela regra de descarte de verificadores;
- substituição administrativa revoga todas as sessões da conta alvo;
- cardinalidades do modelo distinguem existência, fase operacional e aptidão;
- uma sessão possui no máximo uma família no ciclo de vida geral e exatamente uma enquanto estabelecida e renovável, sem famílias paralelas ou substituição para contornar revogação;
- a coleção conceitual de credenciais de serviço ao longo do ciclo de vida admite no máximo uma credencial corrente por cliente; somente a corrente pode ser utilizável; credenciais substituídas não são utilizáveis e não preservam o digest anterior quando seus registros forem retidos;
- credenciais de serviço simultaneamente utilizáveis não são autorizadas na V1;
- `replaced_by` representa sucessão na mesma família, sem ciclos;
- restore não reativa silenciosamente sessões ou credenciais inseguras;
- conta–papel e papel–capacidade são muitos-para-muitos;
- atribuição direta de capacidade à conta permanece fora da V1;
- sessão, família e membro de renovação permanecem entidades distintas;
- rotação, uso único, concorrência e reutilização possuem invariantes compatíveis com `IAS-DEC-029`;
- a preservação da sessão após alteração própria da senha inutiliza atomicamente o membro anterior e emite um único sucessor na mesma família;
- cliente e credencial de serviço permanecem distintos;
- access tokens e JWKS são artefatos transitórios ou derivados, não fontes persistentes paralelas;
- auditoria é append-only, minimizada e independente de foreign keys obrigatórias;
- estado distribuído auxiliar não depende da memória de um processo;
- desativação, revogação, consumo, exclusão e anonimização não são confundidos;
- detalhes físicos e contratos permanecem nos documentos especializados;
- a rastreabilidade cobre decisões, requisitos e casos de uso aplicáveis;
- não existe contradição com as fontes superiores;
- o responsável pelo projeto concedeu aprovação expressa após a revisão.

---

## 24. Validação documental desta revisão

A versão `0.2.0` tratou oito achados do parecer técnico anterior. A versão `0.2.1` corrigiu a representação dos papéis de auditoria, qualificou as cardinalidades propostas e explicitou o efeito atômico sobre a renovação quando a própria senha é alterada. A versão `0.2.2` removeu a ambiguidade residual sobre `ServiceCredential` corrente, aptidão para uso e descarte do digest anterior. A versão `1.0.0` registra a aprovação formal, sem alterar o modelo técnico aprovado.

### 24.1 Registro de tratamento dos achados

| Achado | Correção incorporada | Seções |
|---|---|---|
| `REV-03-001` | Descarte de hashes separado da retenção operacional de digests de renovação | 5.6, 6.1, 10.3, 17.2, 22 e 23 |
| `REV-03-002` | Substituição administrativa revoga todas as sessões da conta alvo | 8.2, 10.1 e 16.2 |
| `REV-03-003` | Sessão–família qualificada pela fase renovável; cliente–credencial distingue coleção de ciclo de vida, credencial corrente e aptidão, sem sobreposição | 6.1, 7.4, 7.5, 10.2, 10.4, 11 e 16.1 |
| `REV-03-004` | Credencial corrente distinguida de ativa; substituição sem histórico de verificadores | 8.2 |
| `REV-03-005` | Taxonomia lógica, identidade de chave e fontes de configuração explicitadas | 5.1, 7.1, 12 e 21 |
| `REV-03-006` | Sucessão na mesma família, sem ciclos, com predecessor e sucessor limitados | 10.3 e 16.1 |
| `REV-03-007` | Invariantes conservadores de restauração | 16.6, 20 e 21 |
| `REV-03-008` | Rastreabilidade separa V1, restrições, futuros e procedimentos | 20 |
| `REV-03-009` | Auditoria distingue ator e alvo no diagrama, com referências lógicas independentes | 7.5 e 16.1 |
| `REV-03-010` | Alteração própria da senha inutiliza atomicamente o membro anterior e emite um único sucessor na mesma família | 10.2, 16.2, 16.4 e 21 |
| `REV-03-011` | Credencial de serviço corrente definida como condição lógica única; somente a corrente pode ser utilizável; registros substituídos eventualmente retidos não preservam o digest anterior | 7.1, 11.2, 11.3, 16.1, 16.5, 21 e 23 |

### 24.2 Verificações documentais realizadas

- comparação das alterações com a versão `0.2.1` e com os fundamentos dos documentos 00, 01 e 02 e do documento-base subordinado;
- conferência dos identificadores citados contra as fontes fornecidas;
- cobertura dos 32 casos de uso e classificação dos requisitos funcionais, de integração, não funcionais, premissas e exclusões;
- coerência entre as cardinalidades, os diagramas e os invariantes corrigidos;
- preservação dos nomes canônicos e da separação entre conta, credencial, sessão e domínio;
- ausência de novos mecanismos de autenticação, tipos físicos, tabelas ou tecnologia de estado distribuído;
- conferência dos critérios de aceite e do gate antes da aprovação formal da versão `1.0.0`.

Essas verificações são documentais. Não representam execução de testes de software, validação de implementação ou revisão independente adicional. A aprovação formal do documento foi concedida pelo responsável pelo projeto em 2026-09-19.

---

## 25. Gate histórico de continuidade

No fluxo original de elaboração, o próximo documento previsto era `04-estados-e-transicoes.md`.

Esse gate foi **liberado e posteriormente cumprido** após o atendimento dos critérios:

1. revisão do documento contra as fontes superiores;
2. correção de inconsistências ou omissões materiais identificadas;
3. aprovação das entidades, atributos lógicos, relacionamentos, cardinalidades e invariantes;
4. classificação dos pontos encaminhados como não bloqueantes;
5. registro do estado **Aprovado** mediante autorização expressa do responsável pelo projeto.

Qualquer revisão que exija mudar comportamento, arquitetura ou segurança já aprovados deverá retornar primeiro ao processo de decisão canônica.

---

## 26. Declaração final

O modelo aprovado preserva o IAS como servidor independente e reutilizável de identidade e acesso, implantado em uma instância exclusiva por aplicação consumidora.

Na V1, o núcleo lógico é composto por:

```text
Account
+ Credential
+ Role / Capability
+ AccountRole / RoleCapability
+ Session
+ RefreshTokenFamily / RefreshToken
+ ServiceClient / ServiceCredential
+ SigningKey
+ InstanceConfiguration
+ AuditEvent
+ estado auxiliar de segurança e operação
```

Esse núcleo fornece identidade mínima, autenticação, continuidade, autorização estrutural, autenticação de serviço, segurança genérica e auditoria sem assumir propriedade sobre perfil, vínculo, recurso, estado ou regra contextual da aplicação consumidora.

**Estado atual:** **Aprovado** em 2026-09-25 na baseline documental coordenada 01–10; vigência conjunta conforme `10` §14.4. Os registros de aprovações anteriores permanecem históricos; implementação não autorizada.

**Registro histórico pré-07 (não descreve a proposta atual):**

O documento permanece **Aprovado**. Os gates de 04 e 05 são históricos e foram cumpridos; 06 v1.0.0 foi aprovado. `IAS-DEC-057` resolveu UUIDv7/`uuid`, `timestamptz`/UTC e baseline de constraints; são escolhas físicas posteriores, não atributos conceituais deste modelo. Q52, Q64 e Q74 estão resolvidas nas parcelas registradas em `IAS-DEC-058`–`IAS-DEC-060`. O modelo conceitual e lógico é preservado. A elaboração de 07 aguarda revisão humana desta sincronização e autorização posterior. Implementação não autorizada; schema físico ainda não aprovado.

## 27. Registro da sincronização normativa de autorização — 2.0.0/2.0.1

Esta atualização promove as respostas expressas Q1–Q45, Q80 e Q81 conforme autorização de consolidação. Preserva a aprovação histórica do modelo e, nesta revisão, está alinhada a `00` v4.0.1, `01` v2.0.1 e `02` v2.0.1. As fontes citadas nas seções históricas identificam a época da aprovação original.

### 27.1 Conjuntos e invariantes lógicos

R(u) contém os papéis ativos vinculados à conta; C(r) contém as capacidades ativas associadas ao papel, mesmo quando o próprio papel está inativo. E(u) é a união de C(r) para r em R(u); I é o catálogo administrativo do produto; A(u) = E(u) ∩ I; D(u) = E(u) − I. Não existem negação, herança, curingas ou concessões diretas à conta. Os conjuntos não são novas entidades persistentes.

A versão muda quando R ou E mudar. Perda de qualquer elemento de A revoga todas as sessões administrativas e suas famílias pertinentes; concessão não revive sessões. Descrições e remoções inefetivas não geram incremento nem revogação fictícios.

Role.name segue ASCII [a-z][a-z0-9_]{0,63}. Capability.key usa segmentos [a-z][a-z0-9_]* separados por ponto, até 128 caracteres. Nome e chave são imutáveis; unicidade inclui inativos; entrada inválida é rejeitada sem normalização. O primeiro segmento ias é reservado às 21 definições versionadas pelo produto em IAS-DEC-043. Descrições admitem Unicode e não representam política executável.

### 27.2 Descrições e elementos inativos

Papel ativo ou inativo: editar descrição exige ias.roles.update_description e C(r) ⊆ E(s). Capacidade ativa da aplicação: ias.capabilities.update_description e posse da própria capacidade. Capacidade inativa da aplicação: mesma capacidade de edição e guardas gerais, sem posse efetiva impossível. Não comparar contas titulares somente para editar descrição. Auditar; preservar estado, vínculos, versão e sessões. Descrições reservadas são controladas pelo produto.

Remover papel inativo de conta exige ias.account_roles.remove e autoridade A(t) ⊆ A(s), sem exigir C(r) ⊆ E(s). Remover capacidade inativa de papel ou capacidade ativa de papel inativo exige ias.role_capabilities.remove e guardas gerais aplicáveis, sem exigir posse da capacidade retirada. A remoção de capacidade ativa de papel inativo é exceção expressa à regra ordinária de `IAS-DEC-045`; para papel ativo, a regra geral permanece vigente. Nenhuma dessas remoções reativa elemento ou permite nova associação inativa.

### 27.3 Sessão, artefatos e autoridade

Session conserva contexto normal ou administrativo, escolhido explicitamente no login e validado pelo IAS; administração exige A(u) não vazio e sessão distinta. Não há promoção de sessão normal. UserAccessToken normal projeta D(u), administrativo projeta A(u), com destinos separados. Cada token contém somente papéis que contribuam ao conjunto projetado; a versão continua sendo da conta. Conta apta sem capacidades pode autenticar normalmente sem obter permissão.

A capacidade da operação e os limites de conteúdo/alvo são cumulativos. Operações de conta exigem A(t) ⊆ A(s); substituição administrativa de senha exige E(t) ⊆ E(s). Alterações indiretas verificam cada conta efetivamente afetada. Criação composta verifica todas as capacidades das operações componentes. Detalhamento: IAS-DEC-045 e IAS-REQ-FUN-060/061.

O estado ordinário deve preservar ao menos uma conta ativa, com credencial corrente ativa, apta e com I ⊆ E(u). Bloqueio temporário e ausência de sessão não retiram por si essa condição. Contenção de segurança continua obrigatória. Não criar conta especial nem bypass.

### 27.4 Consistência e fronteiras

IdempotencyRecord não concede acesso: recuperar resultado exige autorização atual. Escritas ordinárias e leituras auditáveis dependem de evento durável antes de confirmação ou entrega. Contenção prioriza segurança segundo IAS-DEC-050, sem prometer evidência durável na ausência de armazenamento.

Validar autoridade, conjunto afetado, efeitos, versões, último administrador e representação completa de tokens ao efetivar. Não escolher transação, tabela, índice ou infraestrutura aqui. Primeira concessão operacional e atualização explícita do catálogo não criam API administrativa irrestrita.

**Escopo histórico do parágrafo seguinte:** marco pré-07, anterior a 10-Q01. A reserva de disabled ali relatada foi encerrada; o estado atual está em §8.2 e §21.

Rastreabilidade: IAS-DEC-043 a IAS-DEC-052; IAS-REQ-FUN-059 a IAS-REQ-FUN-075; IAS-UC-AUTHZ-007 a IAS-UC-AUTHZ-010 e IAS-UC-OPS-010/011. Na ocasião da sincronização de 2026-09-21, Q46–Q79 continuavam abertas e este documento não aprovava 05 nem liberava 06. Posteriormente, Q59, Q62 e a parcela arquitetural de Q67 foram resolvidas em `IAS-DEC-053` a `IAS-DEC-055`; nesta rodada, Q52, Q60, Q61, Q64 e Q74 foram resolvidas nas parcelas expressamente aprovadas em `IAS-DEC-056` a `IAS-DEC-060`. O efeito de credencial disabled sobre sessões permanece aberto. A aprovação posterior do 05 e o gate vigente estão registrados na seção 26.
