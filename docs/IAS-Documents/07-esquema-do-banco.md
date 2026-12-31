# Identity and Access Server — IAS

## 07 — Esquema do banco de dados

**Status:** Aprovado  
**Versão:** `0.3.1-proposta`  
**Data:** 2026-09-28  
**Data de aprovação documental:** 2026-09-28  
**Data de aprovação histórica anterior:** 2026-09-23  
**Escopo:** esquema físico e garantias de persistência da V1 em PostgreSQL  
**Autoridade:** `00-decisoes-canônicas.md` → `01-requisitos-consolidados.md` → documentos especializados `02`–`06` e escolha de rate limiting aprovada em `09` §§3–5 → documento-base.

**Registro histórico da aprovação coordenada — 2026-09-25:** a versão anterior foi aprovada na baseline 01–10, sem alteração técnica adicional. Esse registro permanece histórico e não aprova automaticamente o conteúdo novo desta v0.3.1-proposta.

**Pacote histórico de sincronização — 2026-09-25:** Q01 foi incorporada em 01–09; Q07 em 08; CSRF e digest de refresh em 07/09. TTL de serviço e `expires_in` foram preservados. Esse pacote foi aprovado na baseline anterior; implementação permaneceu não autorizada. Versões e evidências em `10` §§14.4–14.7.

**Sincronização Q19 — 2026-09-28:** a decisão humana 12-Q19 especializa a pseudonimização como `UPDATE` operacional excepcional e controlado das referências identificáveis em `audit_events`. A análise concluiu que a decisão cabe no schema vigente e exige somente sincronização normativa desta política de grants/autoridade. Esta v0.3.1-proposta não cria tabela, coluna, índice, constraint, trigger ou migration e não altera a aprovação histórica da versão anterior. A revisão independente final concluiu GATE A e a versão exata foi aprovada por manifestação humana expressa em 2026-09-28; implementação permanece não autorizada.

### Histórico

| Versão | Data | Descrição |
|---|---|---|
| `0.3.1-proposta` | 2026-09-28 | Sincronização normativa de Q19: `UPDATE` operacional excepcional e controlado somente sobre referências identificáveis de `audit_events`; runtime normal permanece sem `UPDATE/DELETE`; sem alteração física de schema, índice, constraint ou migration. **Aprovada definitivamente por manifestação humana expressa em 2026-09-28 após GATE A da revisão independente final**; sem autorização de implementação. |
| `0.3.0-proposta` | 2026-09-25 | IAS-REV-GLOBAL-001–005: CSRF corrente/antecessora na mesma linha; Q01 transacional e remissão ao digest SHA-256 proposto. Proposta sujeita a nova revisão global e aprovação humana coordenada; sem autorização de implementação. |
| 0.2.5 | 2026-09-23 | Correção final de rastreabilidade: a referência da parcela aprovada de `09` foi atualizada de `0.1.0-parcial` para `0.1.1-parcial`; conteúdo técnico, invariantes, schema e ausência de validação executável preservados. **Aprovado definitivamente por manifestação humana expressa em 2026-09-23.** |
| 0.2.4 | 2026-09-22 | Correção editorial da remissão temporal de §2, item 3 para a fronteira da janela móvel exata aprovada em 09 §3 e descrita em 07 §8.1; proposta não aprovada preservada. |
| 0.2.3 | 2026-09-22 | Sincronização física da parcela de rate limiting com a escolha especializada de 09 §§3–5 expressamente aprovada; esquema proposto para revisão, sem aprovação de 07 ou validação executável. |
| 0.2.2 | 2026-09-22 | Algoritmo de rate limiting e sua representação física reclassificados como proposta condicional; gate pré-07 e categoria física de sessão esclarecidos. |
| 0.2.1 | 2026-09-22 | REV-07-09/10: alcance real da unicidade de digest de serviço e protocolo de conflito da reserva idempotente em `READ COMMITTED`; proposta para conferência final. |
| 0.2.0 | 2026-09-22 | Correção dos achados REV-07-01 a REV-07-08: tempo de decisão, contagem de recusas, ordem de criação e locks, renovação, constraints, idempotência, contingência e índices; proposta para revisão. |
| 0.1.0 | 2026-09-22 | Primeira proposta física; a liberação histórica após 06 v1.0.0 não comprova, por si, a autorização posterior exigida após a sincronização de `IAS-DEC-056` a `IAS-DEC-060` (ver §15). |

---

## 1. Finalidade, fontes e limite

Este documento materializa em PostgreSQL as entidades de 03, estados de 04, invariantes de autorização de 05 e fronteira de execução de 06. Foram examinadas as versões anexadas em 2026-09-22 de `00` a `06` e o documento-base `identity-and-access-server-ias-arquitetura-proposta.md`. As decisões `IAS-DEC-053`–`IAS-DEC-060` governam especialmente estado compartilhado, transação local, acesso a dados, representação física, alteração própria de senha, idempotência e contingência de auditoria.

A baseline anterior aprovada preserva nomes de tabelas/colunas, índices, ordem de bloqueios e consultas ilustrativas. A presente v0.3.1-proposta mantém integralmente essa representação física e acrescenta somente a sincronização normativa de Q19 em §10.1, §12, §14 e §15. São **decisões já aprovadas** PostgreSQL isolado por instância, Go com `pgx/v5` e `pgxpool`, SQL parametrizado sem ORM principal, `golang-migrate/migrate`, UUIDv7 criado pela aplicação em coluna `uuid`, `timestamptz` tratado como UTC, constraints explícitas e uma transação local para cada conjunto de efeitos internos obrigatórios. O conteúdo novo de Q19 foi submetido à revisão coordenada da versão exata e aprovado por manifestação humana expressa em 2026-09-28. Este documento não autoriza implementação ou execução de migration.

Ficam com `08` formatos HTTP, códigos e recuperação após resposta perdida; com o restante de `09` seleção criptográfica dos digests/fingerprints, custódia/rotação de chaves e proteção detalhada de IP, preservada a escolha de rate limiting já aprovada em suas §§3–5; com `10` semântica de entrega e recuperação dos segredos de renovação, detalhamento de 10-Q01 já incorporado em §§4.2/11.2 e política de retenção da cadeia; com `11` operação de segredos, configuração, atualização e restore; com `12` catálogo de eventos, retenção e reconciliação; com `13` evidência executável. Uma dependência em outro documento não autoriza relaxar os invariantes aprovados. A escolha especializada de rate limiting foi aprovada expressamente em 09 §§3–5, versão 0.1.1-parcial, com exceção limitada de sequência. Sua representação física foi sincronizada aqui e **aprovada como parte da versão histórica 0.2.5 por manifestação humana expressa**, sem concluir 09, liberar 08 ou autorizar código, SQL e migrations.

## 2. Convenções físicas

1. Uma instância = um banco isolado. Nenhuma tabela `tenants`, `tenant_id`, referência a perfil de domínio ou FK para o banco consumidor.
2. Chaves internas de entidades usam `uuid NOT NULL` gerado como UUIDv7 no IAS. Chaves puramente associativas usam PK composta; não recebem ID artificial. `kid`, `client_id`, nome de papel e chave de capacidade são identificadores próprios, não substitutos da PK interna.
3. Instantes usam `timestamptz`; o IAS grava e apresenta UTC, sem pressupor que PostgreSQL armazene o fuso original. Guardas de prazo usam um instante do PostgreSQL obtido por `clock_timestamp()` **depois** de adquirir os locks relevantes. Capturar esse instante uma vez por decisão e passá-lo como parâmetro às consultas e gravações dessa decisão; não usar `transaction_timestamp()` para guardas que podem aguardar locks. Expiração de sessão e membro e `blocked_until` seguem essa regra; no rate limiting, a janela móvel exata aprovada em 09 §3 usa `T − W < occurred_at ≤ T`, conforme §8.1, com T obtido após os locks e reavaliação temporal quando a transação se alongar. Um prazo que possa vencer enquanto a transação prossegue exige reavaliação sob os mesmos locks imediatamente antes da última escrita/commit, com limite de duração da transação. O instante da decisão e o instante efetivo do commit são distintos: não existe atomicidade entre relógio e commit, nem garantia de que um prazo não vença entre a última leitura e o commit. O contrato de validade após commit deve considerar essa possibilidade sem declarar apto um artefato já vencido. Não confiar no relógio de uma réplica para expiração autoritativa. `created_at` é imutável em uso normal. A aplicação fornece IDs; banco fornece timestamps.
4. Estados textuais com `CHECK` usam valores exatos. Valores reservados para funcionalidades posteriores não são graváveis pela V1. Migração futura deve ampliar explicitamente as constraints e implementar os fluxos antes de liberar novos valores.
5. FKs operacionais têm `ON DELETE RESTRICT`/`NO ACTION`, sem cascata que apague sessão, trilha de renovação ou vínculo silenciosamente. Exclusão/anonimização é processo futuro; auditoria guarda referências lógicas sem FK para não bloquear retenção ou pseudonimização.
6. `CHECK` assegura propriedades de uma linha; relações entre linhas, aptidão temporal, catálogos reservados, último administrador, alcance do solicitante e resultado de R/E exigem transação coordenada e testes. Não alegar que um índice sozinho assegura esses invariantes.
7. Material criptográfico sensível jamais entra em auditoria, idempotência, logs ou tabelas de histórico. Colunas de verificador/digest nas tabelas próprias recebem privilégios mínimos; chaves privadas, pepper e segredos operacionais ficam fora do banco.
8. SQL de leitura e escrita é explícito, parametrizado por `pgx`; identificadores SQL não são montados a partir de entrada de usuário. Transações usam uma conexão do pool, cancelamento por `context.Context`, limite de duração e tratamento específico de SQLSTATE.

## 3. Inventário e ownership

| Tabela | Entidade/conceito de origem | Chave | Papel na V1 |
|---|---|---|---|
| `accounts` | `Account` | `id` | identidade mínima e versão de autorização |
| `credentials` | `Credential` | `id` | único verificador de senha corrente por conta |
| `roles`, `capabilities` | `Role`, `Capability` | `id` | catálogos da instância |
| `account_roles`, `role_capabilities` | vínculos de 03 | pares de FKs | concessões estruturais |
| `sessions` | `Session` | `id` | continuidade e categoria |
| `refresh_token_families`, `refresh_tokens` | família e membro | `id` | rotação, replay e revogação |
| `service_clients`, `service_client_audiences`, `service_client_scopes`, `service_credentials` | cliente, listas e credencial | `id` ou par | autenticação de serviço |
| `signing_keys` | metadados de `SigningKey` | `id` | publicação/estado de chave; privado externo |
| `rate_limit_subjects`, `rate_limit_attempts`, `login_failure_states` | controles auxiliares | par dimensão/chave, ocorrência e chave de falhas | abuso distribuído; escolha de 09, representação física proposta em §8.1 |
| `idempotency_records` | `IdempotencyRecord` | `id` | resultado durável e exclusão concorrente |
| `session_csrf_states` | `SessionCsrfState` | `session_id` | digests da prova corrente e da antecessora imediata, vinculados à sessão; estado compartilhado |
| `audit_events`, `containment_evidence` | auditoria e evidência contingencial | `id` | trilha durável e contingência |
| `authorization_coordination` | coordenação física de autorização | `id = 1` | guarda singleton de catálogo e emissões humanas |

`InstanceConfiguration` permanece arquivo não secreto versionável com segredos externos: nenhuma tabela de configuração efetiva é introduzida. `UserAccessToken`, `ServiceAccessToken`, `CsrfToken` enviado ao navegador e `JwksDocument` são artefatos derivados, não tabelas. `signing_keys` guarda somente metadados e material público; sua necessidade física decorre de coordenar o ciclo e o JWKS entre réplicas, sem colocar chave privada no PostgreSQL.

### 3.1 Catálogo verificável de colunas e constraints

Na matriz abaixo, `!` significa `NOT NULL`, `?` significa nullable; `u=uuid`, `t=text`, `ts=timestamptz`, `b=bytea`, `j=jsonb`, `i=integer`, `n=bigint`, `s=smallint`, `bool=boolean`. Todos os IDs internos `u` são UUIDv7 gerados pelo IAS. Toda FK indicada usa `ON DELETE RESTRICT`/`NO ACTION`, nunca cascata; não há FK entre bancos. `PK` e `UQ` criam índices próprios. Os índices **adicionais**, sem duplicar essas estruturas, estão em §12. Checks de cardinalidade entre linhas, tempo atual, autoridade e prontidão são guardas transacionais/operacionais conforme §§4–11, não promessas de `CHECK`. As duas linhas de rate limiting nesta matriz concretizam a escolha especializada aprovada em 09 §§3–5; seus detalhes físicos integram a versão 0.2.5 aprovada documentalmente.

| Tabela | Colunas (tipo/nulidade) | PK, FK, UQ e checks verificáveis |
|---|---|---|
| `accounts` | `id u!`, `email t!`, `normalized_email t!`, `display_name t?`, `creation_origin t!`, `account_status t!`, `verification_status t!`, `approval_status t!`, `must_change_password bool!`, `authorization_version n!`, `created_at ts!`, `updated_at ts!` | PK `id`; UQ `normalized_email`; checks de valores V1, versão positiva, e `updated_at >= created_at` (§4.1). |
| `credentials` | `id u!`, `account_id u!`, `type t!`, `verifier t!`, `verifier_version i!`, `credential_status t!`, `created_at ts!`, `updated_at ts!` | PK `id`; FK `account_id→accounts.id`; UQ `(account_id,type)`; checks `type='password'`, status no catálogo de 04, versão positiva e tempos ordenados. |
| `roles` | `id u!`, `name t!`, `description t?`, `status t!`, `created_at ts!`, `updated_at ts!` | PK `id`; UQ `name`; regex do nome e status `active/inactive`; tempo ordenado. |
| `capabilities` | `id u!`, `key t!`, `description t?`, `status t!`, `is_product_catalog bool!`, `created_at ts!`, `updated_at ts!` | PK `id`; UQ `key`; regex/comprimento da chave e status `active/inactive`; catálogo reservado por seed/guarda, tempo ordenado. |
| `account_roles` | `account_id u!`, `role_id u!`, `created_at ts!` | PK `(account_id,role_id)`; FKs para `accounts.id`, `roles.id`; aptidão das pontas é guarda transacional. |
| `role_capabilities` | `role_id u!`, `capability_id u!`, `created_at ts!` | PK `(role_id,capability_id)`; FKs para `roles.id`, `capabilities.id`; aptidão das pontas é guarda transacional. |
| `authorization_coordination` | `id s!` | PK `id`; `CHECK(id=1)`; exatamente uma linha criada/validada na migration, não por request (§5.2/§13). |
| `sessions` | `id u!`, `account_id u!`, `category t!`, `created_at ts!`, `last_used_at ts!`, `idle_expires_at ts!`, `absolute_expires_at ts!`, `revoked_at ts?`, `revocation_reason t?`, `origin_context j?` | PK `id`; FK `account_id→accounts.id`; checks de categoria, ordem temporal e par de revogação (§6.1); limites de sessão são guardas transacionais. |
| `refresh_token_families` | `id u!`, `session_id u!`, `created_at ts!`, `revoked_at ts?`, `revocation_reason t?` | PK `id`; FK `session_id→sessions.id`; UQ `session_id`; check do par de revogação. |
| `refresh_tokens` | `id u!`, `family_id u!`, `digest b!`, `issued_at ts!`, `expires_at ts!`, `consumed_at ts?`, `replaced_by u?` | PK `id`; FK `family_id→refresh_token_families.id`; FK composta `(family_id,replaced_by)→(family_id,id)` diferida; UQ `digest`, `(family_id,id)`, `replaced_by` não nulo e membro não consumido por família; checks de tempos e par consumo/sucessor (§6.3). |
| `service_clients` | `id u!`, `client_id t!`, `display_name t?`, `status t!`, `created_at ts!`, `updated_at ts!` | PK `id`; UQ `client_id`; checks de status, identificador não vazio e tempo ordenado. |
| `service_client_audiences` | `service_client_id u!`, `audience t!` | PK `(service_client_id,audience)`; FK para `service_clients.id`; check valor não vazio. |
| `service_client_scopes` | `service_client_id u!`, `scope t!` | PK `(service_client_id,scope)`; FK para `service_clients.id`; check valor não vazio. |
| `service_credentials` | `id u!`, `service_client_id u!`, `secret_digest b?`, `status t!`, `superseded_at ts?`, `created_at ts!`, `updated_at ts!` | PK `id`; FK para `service_clients.id`; UQ corrente por cliente e digest não nulo; checks de par corrente/digest, status e tempo (§7.2). |
| `signing_keys` | `id u!`, `kid t!`, `algorithm t!`, `public_material j!`, `private_key_reference t!`, `lifecycle_state t!`, `created_at ts!`, `activated_at ts?`, `retire_after ts?` | PK `id`; UQ `kid` e ativa singleton; checks de algoritmo, estados, tempos e JSON objeto (§7.3); material público seguro/prontidão são guardas. |
| `rate_limit_subjects` | `dimension t!`, `subject_digest b!`, `created_at ts!` | PK `(dimension,subject_digest)`; checks dimensão admitida e digest não vazio; chaves protegidas e guarda temporal em §8.1. |
| `rate_limit_attempts` | `id u!`, `dimension t!`, `subject_digest b!`, `occurred_at ts!` | PK `id`; FK composta `(dimension,subject_digest)→rate_limit_subjects`; check dimensão; no máximo uma ocorrência por dimensão admitida por requisição como guarda transacional (§8.1). |
| `login_failure_states` | `subject_digest b!`, `consecutive_failures i!`, `window_started_at ts!`, `blocked_until ts?`, `updated_at ts!` | PK `subject_digest`; checks contador não negativo, `updated_at >= window_started_at`, `blocked_until IS NULL OR blocked_until > window_started_at`. |
| `session_csrf_states` | `session_id u!`, `proof_digest b!`, `previous_proof_digest b?`, `created_at ts!`, `rotated_at ts?`, `previous_valid_until ts?` | PK/FK `session_id→sessions.id`; corrente e antecessora têm 32 bytes; nulabilidade conjunta de previous; com antecessora, rotated_at não nulo e `rotated_at < previous_valid_until <= rotated_at + 30 segundos`; preservar `rotated_at IS NULL OR rotated_at >= created_at`; checks documentados em §8.3; prova em claro proibida. |
| `idempotency_records` | `id u!`, `requester_account_id u!`, `operation_key t!`, `key_digest b!`, `request_fingerprint b!`, `processing_state t!`, `result_reference j?`, `created_at ts!`, `expires_at ts!`, `completed_at ts?` | PK `id`; FK para `accounts.id`; UQ `(requester_account_id,operation_key,key_digest)`; checks de estado/resultado/tempo e guarda diferida de conclusão (§9). |
| `audit_events` | `id u!`, `event_type t!`, `result t!`, `occurred_at ts!`, `actor_kind t?`, `actor_reference t?`, `target_kind t?`, `target_reference t?`, `session_reference u?`, `technical_origin j?`, `request_id t!`, `correlation_id t?`, `metadata j!` | PK `id`; sem FK lógica de ator/alvo/sessão; checks de pares kind/reference, `request_id` não vazio e objetos JSON; allowlist em 12. |
| `containment_evidence` | `id u!`, `containment_type t!`, `result t!`, `occurred_at ts!`, `actor_kind t?`, `actor_reference t?`, `target_kind t?`, `target_reference t?`, `session_reference u?`, `request_id t!`, `correlation_id t?`, `metadata j!`, `reconciliation_state t!`, `reconciled_at ts?`, `audit_event_id u?` | PK `id`; FK opcional `audit_event_id→audit_events.id`; UQ `audit_event_id` não nulo; checks de pares, `request_id`, JSON e reconciliação (§10.2). |

`authorization_coordination` é criada por migration idempotente com `id=1`, verificada antes de bootstrap e no readiness. A role de runtime recebe `SELECT/UPDATE` somente da linha, sem `INSERT/DELETE`; DDL e seed pertencem à role de migration. Se a linha faltar ou houver incompatibilidade, a instância não fica pronta. A trava de linha protege catálogo e emissões; não contém autorização em si.

## 4. Identidade e credenciais

### 4.1 `accounts`

| Coluna | Tipo/nulidade | Regra |
|---|---|---|
| `id` | `uuid NOT NULL` | PK, UUIDv7 |
| `email`, `normalized_email` | `text NOT NULL` | e-mail de apresentação e login; normalização por trim externo e minúsculas conforme 03/DEC-019 |
| `display_name` | `text NULL` | dado mínimo opcional |
| `creation_origin` | `text NOT NULL` | `administrator` na V1; bootstrap segue a origem aprovada sem introduzir outro valor por inferência |
| `account_status` | `text NOT NULL` | `active` ou `disabled` |
| `verification_status` | `text NOT NULL` | `not_required` na V1 |
| `approval_status` | `text NOT NULL` | `not_required` na V1 |
| `must_change_password` | `boolean NOT NULL` | `false` na V1 |
| `authorization_version` | `bigint NOT NULL` | começa em 1, cresce uma vez por operação efetiva que mude R ou E; `CHECK (> 0)` |
| `created_at`, `updated_at` | `timestamptz NOT NULL` | UTC lógico; `updated_at >= created_at` |

`UNIQUE (normalized_email)` é permanente inclusive para conta desabilitada; não reutilizar identificador por desabilitação. Aplicação rejeita e-mail inválido antes de persistir. Uma constraint verifica `normalized_email = lower(btrim(email))` apenas se a normalização aprovada for exatamente essa operação para o conjunto admitido; evitar divergência entre normalização Unicode do Go e collation/banco: o valor normalizado é calculado em um único módulo, armazenado com collation determinística e confrontado em teste de integração. A constraint da V1 verifica ao menos não vazio, ausência de espaços externos e os valores fixos de verificação/aprovação/troca; unicidade continua responsabilidade do índice único. A unicidade precisa ser consistente com a semântica de minúsculas adotada; registrar e testar Unicode/collation antes da primeira migration.

Criação administrativa ou bootstrap insere conta, credencial inicial, vínculos aprovados e evento no mesmo commit. FK da credencial garante que ela não exista sem conta; a direção inversa (conta apta precisa de credencial ativa) é invariante de operação, não FK simples. Não publicar conta nova fora dessa transação.

### 4.2 `credentials`

| Coluna | Tipo/nulidade | Regra |
|---|---|---|
| `id` | `uuid NOT NULL` | PK |
| `account_id` | `uuid NOT NULL` | FK `accounts(id)` |
| `type` | `text NOT NULL` | `password` na V1 |
| `verifier` | `text NOT NULL` | verificador Argon2id completo; nunca texto claro |
| `verifier_version` | `integer NOT NULL` | versão positiva de parâmetros |
| `credential_status` | `text NOT NULL` | `active`, `disabled`, `compromised` |
| `created_at`, `updated_at` | `timestamptz NOT NULL` | atualização do verificador e do estado |

`UNIQUE(account_id, type)` sem filtro e `CHECK(type = 'password')` na V1 impedem duas senhas vigentes mesmo se uma estiver `disabled`. `CHECK(credential_status IN ('active','disabled','compromised'))`, `CHECK(verifier_version > 0)` e `CHECK(updated_at >= created_at)` completam as restrições de linha. Atualizar a mesma linha na substituição ou rehash; sobrescrever o verificador e sua versão, sem coluna de histórico, tabela de hashes anteriores ou armazenamento em auditoria. A mudança de `credential_status` segue 04. A decisão humana 10-Q01 encerrou Q46: a transição administrativa `active → disabled` da credencial de senha revoga todas as sessões ativas da conta, normais e administrativas, e suas `RefreshTokenFamily`, impede novos logins e refreshes e confirma credencial, revogações e auditoria obrigatória na mesma transação PostgreSQL. Não altera `account_status`; access tokens já emitidos podem continuar aceitos pela validação local da aplicação consumidora até `exp`. O estado e o motivo `credential_disabled` permanecem distintos de `compromised`/`credential_compromised`. Ver `10` §8.1; integração documental aprovada no gate coordenado. O efeito é guarda e escrita transacional sob a ordem de §11.1, não trigger nem nova tabela/coluna. A operação ordinária mantém proteção do último administrador e auditoria normal; não herda a exceção de contenção própria de comprometimento.

## 5. Autorização estrutural

### 5.1 Catálogos e vínculos

| Tabela | Colunas essenciais | Restrições físicas |
|---|---|---|
| `roles` | `id uuid`, `name text`, `description text NULL`, `status text`, `created_at/updated_at timestamptz` | PK; `UNIQUE(name)` incluindo inativos; `CHECK(name ~ '^[a-z][a-z0-9_]{0,63}$')`; `status IN ('active','inactive')` |
| `capabilities` | `id uuid`, `key text`, `description text NULL`, `status text`, `is_product_catalog boolean`, `created_at/updated_at timestamptz` | PK; `UNIQUE(key)` incluindo inativas; comprimento 1–128 e regex de segmentos de 05; `status IN ('active','inactive')`; catálogo de produto controlado pelo artefato, flag não autoriza mutação por SQL de aplicação |
| `account_roles` | `account_id uuid`, `role_id uuid`, `created_at timestamptz` | PK `(account_id,role_id)`; FKs para `accounts`, `roles` |
| `role_capabilities` | `role_id uuid`, `capability_id uuid`, `created_at timestamptz` | PK `(role_id,capability_id)`; FKs para `roles`, `capabilities` |

`CHECK` de chave de capacidade: comprimento <= 128 e padrão `^[a-z][a-z0-9_]*(\.[a-z][a-z0-9_]*)*$`. O primeiro segmento `ias` fica reservado ao catálogo embutido de exatamente 21 capacidades de `IAS-DEC-043`; migration/seed versionado instala e verifica correspondência exata. Inserções locais `ias` e `ias.*` que não sejam definições do produto, edição/desativação/exclusão das definições reservadas, reativação e exclusão física administrativa são proibidas na camada de domínio e nos privilégios da role de runtime; `CHECK` sozinho não distingue o processo de atualização do produto. Uma conta não recebe capacidade diretamente.

Novas associações exigem entidades ativas; vínculos antigos com inativos permanecem para rastreabilidade. Identificadores e descrições têm funções distintas: edições de descrição não alteram R/E nem versões. Índices adicionais `account_roles(role_id,account_id)` e `role_capabilities(capability_id,role_id)` suportam alterações indiretas e revogação. Nenhuma FK ou trigger interpreta uma chave `courses.read` como regra de curso.

### 5.2 Versão e proteção de concorrência

`accounts.authorization_version` é um contador por conta, não uma versão global do catálogo. A operação calcula R/E antes e depois sobre a mesma visão protegida: mudança de R **ou** E incrementa exatamente uma vez por conta na operação composta; mudança apenas de descrição, repetição sem efeito ou remoção inativa sem mudança de conjuntos não incrementa. Havendo perda em A, revogar todas as sessões administrativas/famílias da conta no mesmo commit, inclusive a autora. Tokens assinados antes do commit mantêm a janela normal até `exp` na validação local.

Para coordenar mutações de papéis/capacidades compartilhados, toda transação administrativa que possa afetar R/E adquire primeiro um **bloqueio transacional de catálogo** em uma linha singleton `authorization_coordination(id smallint PRIMARY KEY CHECK(id=1))` da instância; operações que apenas criam ou removem vínculo de conta também seguem essa ordem. Admissão/emissão administrativa obtém o mesmo bloqueio antes de ler a projeção vigente. Essa linha é um mecanismo físico de coordenação, não uma nova fonte de autorização. Ela serializa alterações indiretas e emissões para impedir visão misturada entre múltiplas contas, inclusive alteração de catálogo sem titulares no início que concorra com atribuição. Esse custo de contenção deve ser medido em 13; não usar leitura prévia isolada como prova final de autoridade.

Dentro desse bloqueio, bloquear contas relevantes por `id` em ordem crescente, incluindo solicitante, alvos e todas as contas com R/E afetados, e bloquear sessões/famílias pertinentes antes de mudar seus estados. Calcular A/E/R do solicitante e alvos **antes** do efeito, testar autoridade de 05, último administrador completo e limite de representação do token (`IAS-DEC-052`) sobre o estado composto **depois**. Para mudanças indiretas, obter lista completa de titulares, não paginar a avaliação; se escopo for grande demais, rejeitar de forma controlada, nunca confirmar subconjunto. O bloqueio global evita concorrência entre essas operações e emissões que usam o catálogo. Guardas de status de conta, credencial e sessão também são reavaliadas sob seus locks antes do commit. Bloqueio temporário de login não entra no predicado do último administrador.

## 6. Sessões e renovação

### 6.1 `sessions`

| Coluna | Tipo/nulidade | Regra |
|---|---|---|
| `id` | `uuid NOT NULL` | PK; `sid` do token |
| `account_id` | `uuid NOT NULL` | FK `accounts(id)` |
| `category` | `text NOT NULL` | `normal` ou `administrative`; este último é o valor físico da categoria lógica `administrativa` de 04, sem conversão de contexto |
| `created_at`, `last_used_at`, `idle_expires_at`, `absolute_expires_at` | `timestamptz NOT NULL` | ordem temporal consistente; limite absoluto imutável após criação |
| `revoked_at`, `revocation_reason` | `timestamptz NULL`, `text NULL` | ambos nulos ou ambos presentes; motivo do catálogo de 10 |
| `origin_context` | `jsonb NULL` | campos técnicos minimizados e validados por allowlist; não um perfil |

`CHECK(last_used_at >= created_at AND idle_expires_at > last_used_at AND absolute_expires_at > created_at AND idle_expires_at <= absolute_expires_at)`; após renovação próxima ao limite absoluto, a expiração por inatividade é truncada nesse limite. `CHECK((revoked_at IS NULL) = (revocation_reason IS NULL))` e `CHECK(category IN ('normal','administrative'))`. Os índices `(account_id,created_at,id) WHERE revoked_at IS NULL`, `(account_id,category,created_at,id) WHERE revoked_at IS NULL` ajudam seleção da sessão mais antiga. **Índice parcial não pode incluir relógio atual**: atividade exige comparar o mesmo instante capturado após locks com `idle_expires_at` e `absolute_expires_at` na consulta. `id` resolve empate de `created_at` deterministicamente, proposta física para o detalhamento de 10.

O mapeamento `administrativa` (lógico em 04 §6) → `administrative` (SQL) é inequívoco e não altera a categoria. O documento 08 definirá valores contratuais próprios; eles não são deduzidos automaticamente do valor da coluna.

Admissão de sessão bloqueia a linha da conta e, para contexto administrativo, a coordenação de autorização antes da conta; conta bloqueada serializa logins, desabilitação, substituição/comprometimento de credencial e revogações por conta. Conta as sessões temporalmente ativas de ambas as categorias no banco. Se necessário, revoga a sessão mais antiga do conjunto que excederia o teto (administrativas primeiro se ambos os tetos excederem), revoga sua família, grava auditoria e cria sessão/família/membro na mesma transação. Confirma `<=5` ativas totais e `<=2` administrativas. As demais operações que revogam sessão da conta seguem a mesma linha de bloqueio. Um índice não é garantia desse teto dependente do relógio e de agregação; a serialização pela conta é.

### 6.2 `refresh_token_families`

| Coluna | Tipo/nulidade | Regra |
|---|---|---|
| `id` | `uuid NOT NULL` | PK |
| `session_id` | `uuid NOT NULL` | FK `sessions(id)` e `UNIQUE(session_id)` permanente |
| `created_at` | `timestamptz NOT NULL` | família inicial |
| `revoked_at`, `revocation_reason` | `timestamptz NULL`, `text NULL` | par coerente |

`CHECK((revoked_at IS NULL) = (revocation_reason IS NULL))` protege o par de revogação. Não substituir a família de uma sessão para contornar replay. Uma sessão estabelecida e renovável deve ter família e membro inicial criados na mesma transação. Revogação explícita da sessão também preenche `revoked_at` da família; expiração por prazo é calculada, não escrita como revogação fictícia.

### 6.3 `refresh_tokens`

| Coluna | Tipo/nulidade | Regra |
|---|---|---|
| `id` | `uuid NOT NULL` | PK |
| `family_id` | `uuid NOT NULL` | FK para família; parte da FK composta de sucessão |
| `digest` | `bytea NOT NULL` | SHA-256 dos bytes exatos do token opaco, integral, 32 bytes, conforme proposta especializada em 09 §18 e 10 §5; `UNIQUE(digest)` e lookup preservados; não é o token; aprovação coordenada concluída |
| `issued_at`, `expires_at` | `timestamptz NOT NULL` | `expires_at > issued_at`, não supera sessão absoluta (guarda transacional) |
| `consumed_at` | `timestamptz NULL` | só uma renovação bem-sucedida por membro |
| `replaced_by` | `uuid NULL` | sucessor da mesma família; preenchido com consumo |

`UNIQUE(family_id,id)` habilita FK composta `(family_id,replaced_by) REFERENCES refresh_tokens(family_id,id)` **DEFERRABLE INITIALLY DEFERRED**, permitindo inserir sucessor e atualizar predecessor na mesma transação. `UNIQUE(replaced_by)` quando não nulo impõe no máximo um predecessor. `UNIQUE(family_id) WHERE consumed_at IS NULL` garante **no máximo um membro ainda não consumido** por família, inclusive os expirados; durante rotação, atualizar consumo antes de inserir sucessor, sem intervalo confirmado com dois utilizáveis. Checks: `CHECK ((consumed_at IS NULL AND replaced_by IS NULL) OR (consumed_at IS NOT NULL AND replaced_by IS NOT NULL))` e `CHECK (replaced_by IS NULL OR replaced_by <> id)`. Na V1, as únicas combinações persistidas são **ambos nulos** (membro nunca consumido, que ainda pode estar vencido/revogado) ou **ambos presentes** (rotação bem-sucedida com sucessor). Consumo sem sucessor não é fluxo aprovado: expiração e revogação são inferidas pela sessão/família, sem fabricar consumo. A rotação normal e a alteração própria de senha exigem exatamente uma linha predecessora atualizada e uma linha sucessora nova na mesma família e no mesmo commit; zero ou mais de uma linha, violação de FK/unique/check ou falha de auditoria anulam toda a transação. Acyclicidade não decorre das constraints: inserir apenas sucessores novos, proibir reatribuição e testar. `UNIQUE(digest)` preserva localização de membros consumidos durante a retenção operacional; política de exclusão é 10/12.

O predicado de uso exige `consumed_at IS NULL`, posição corrente, instante da decisão posterior aos locks `< expires_at`, família e sessão sem revogação, dois limites da sessão não vencidos no mesmo instante, conta e guardas da operação aptas. Só o digest persistido permite localizar o membro; colisão/reapresentação de um digest antigo não cria membro. Expiração não é coluna de estado. Consumo concorrente dentro da janela máxima de 5 segundos não obtém sucessor nem o segredo vencedor; apresentação fora da janela, classificada conforme 10, revoga família e sessão em transação auditada. Não presumir que a janela autoriza reenviar cookie.

## 7. Cliente de serviço e chaves de assinatura

### 7.1 `service_clients` e listas

`service_clients`: `id uuid PRIMARY KEY`, `client_id text NOT NULL UNIQUE`, `display_name text NULL`, `status text NOT NULL CHECK(status IN ('active','inactive'))`, `created_at timestamptz NOT NULL`, `updated_at timestamptz NOT NULL`. Audiências e escopos permitidos ficam em tabelas normalizadas `service_client_audiences(service_client_id uuid REFERENCES service_clients, audience text NOT NULL, PRIMARY KEY(service_client_id,audience))` e `service_client_scopes(service_client_id uuid REFERENCES service_clients, scope text NOT NULL, PRIMARY KEY(service_client_id,scope))`. Valores não vazios, delimitados e validados pelo contrato 08; escopos de serviço não são capacidades humanas. Troca de segredo e emissão verificam cliente, credencial, audiência e escopos atuais coordenadamente. Desativação é unilateral na V1.

### 7.2 `service_credentials`

| Coluna | Tipo/nulidade | Regra |
|---|---|---|
| `id` | `uuid NOT NULL` | PK |
| `service_client_id` | `uuid NOT NULL` | FK para `service_clients` |
| `secret_digest` | `bytea NULL` | presente **somente** no registro corrente; `UNIQUE(secret_digest)` quando não nulo |
| `status` | `text NOT NULL` | `active` ou `inactive` |
| `superseded_at` | `timestamptz NULL` | `NULL` significa condição **corrente**, não novo estado |
| `created_at`, `updated_at` | `timestamptz NOT NULL` | tempos do ciclo |

`UNIQUE(service_client_id) WHERE superseded_at IS NULL` impõe no máximo uma corrente por cliente. `CHECK((superseded_at IS NULL AND secret_digest IS NOT NULL) OR (superseded_at IS NOT NULL AND secret_digest IS NULL))` liga a condição corrente ao único material verificável; `UNIQUE(secret_digest) WHERE secret_digest IS NOT NULL` impede apenas duplicação de digests **ainda presentes** no banco. Após o descarte do digest anterior, esse índice não detecta reutilização do segredo invalidado. A substituição exige como guarda operacional gerar um segredo novo e independente, sem aceitar o antigo como entrada ou reativar seu registro; geração, entrega e falhas serão detalhadas em 09/11. Essa guarda não representa comparação com histórico descartado. `status = inactive` pode coexistir com credencial corrente; ela não autentica. Na substituição, sob lock do cliente, a linha anterior recebe `superseded_at`, `status='inactive'` e `secret_digest=NULL` **antes** da inserção da nova corrente, no mesmo commit; nenhum estado confirmado aceita dois segredos. Registro histórico sem digest é opcional, mas esta proposta o preserva para rastreabilidade. Nenhuma linha anterior volta a corrente; criação de nova credencial é a única forma de restabelecer autenticação após desativação da credencial, conforme 04. Cliente inativo não é reativado pela troca. Se distribuição do novo segredo falhar após commit, não reabilitar o antigo: procedimento e estado não pronto dependem de 09/11.

### 7.3 `signing_keys`

`id uuid PRIMARY KEY`, `kid text NOT NULL UNIQUE`, `algorithm text NOT NULL CHECK(algorithm='ES256')`, `public_material jsonb NOT NULL CHECK(jsonb_typeof(public_material)='object')`, `private_key_reference text NOT NULL` (referência opaca, sem segredo), `lifecycle_state text NOT NULL CHECK(lifecycle_state IN ('prepared','active','verification_only','retired'))`, `created_at timestamptz NOT NULL`, `activated_at timestamptz NULL`, `retire_after timestamptz NULL`. `UNIQUE((1)) WHERE lifecycle_state='active'` garante no máximo uma chave ativa; a presença de uma ativa para prontidão é guarda operacional. Checks temporais verificáveis: `CHECK ((lifecycle_state = 'prepared' AND activated_at IS NULL) OR (lifecycle_state <> 'prepared' AND activated_at IS NOT NULL))`, `CHECK (activated_at IS NULL OR activated_at >= created_at)` e `CHECK (retire_after IS NULL OR (activated_at IS NOT NULL AND retire_after > activated_at))`. `retire_after` pode ser nulo em retirada emergencial; o prazo suficiente de publicação ordinária e a transição permitida são guardas operacionais, não inferíveis por `CHECK` de uma linha. Material público tem allowlist ES256 e não admite JWK privado; validar estrutura/ausência de campos privados na aplicação e por privilégios, não prometer que `jsonb` por si os rejeita. Rotação bloqueia a coordenação apropriada, verifica material externo preparado, transiciona antiga para `verification_only`, ativa nova e grava auditoria em um commit. Não marcar chave pronta/ativa se material privado correspondente não estiver disponível; PostgreSQL não coordena transação distribuída com o cofre. JWKS deriva somente de chaves `active` e `verification_only`, salvo retirada emergencial.

## 8. Controles auxiliares compartilhados

### 8.1 `rate_limit_subjects` e `rate_limit_attempts` — janela móvel exata

**Escolha especializada aprovada em 09 §§3–5:** registro de ocorrências em janela móvel exata, com admissão conjunta de todas as dimensões aplicáveis. Permanecem os limites de 5 tentativas/15 minutos por conta normalizada, 100/15 minutos por IP, 30/minuto por sessão de renovação e 60/minuto por conta administrativa. O estado é autoritativo no PostgreSQL entre réplicas; falha de avaliação ou persistência fecha o fluxo. Dez falhas consecutivas e bloqueio de 15 minutos permanecem em `login_failure_states`. A aprovação dessa escolha **não aprova este esquema físico de 07**.

**Representação física proposta:** `rate_limit_subjects(dimension text NOT NULL, subject_digest bytea NOT NULL, created_at timestamptz NOT NULL, PRIMARY KEY(dimension,subject_digest))` e `rate_limit_attempts(id uuid PRIMARY KEY, dimension text NOT NULL, subject_digest bytea NOT NULL, occurred_at timestamptz NOT NULL, FOREIGN KEY(dimension,subject_digest) REFERENCES rate_limit_subjects)`. Em ambas as tabelas, `CHECK(dimension IN ('login_account','login_ip','refresh_session','admin_account'))`; na primeira, `CHECK(octet_length(subject_digest)>0)`. FK com `ON DELETE RESTRICT`/`NO ACTION`, sem cascata. A PK do sujeito e a FK são estruturais; teto, intervalo, uma ocorrência por dimensão admitida por requisição e ausência de consumo parcial são **guardas transacionais**, não `CHECK` de uma linha. O `id` de ocorrência é UUIDv7 gerado pelo IAS; nenhum identificador cru de conta ou IP é gravado nessas tabelas.

**Sujeitos e fronteira:** login usa simultaneamente conta normalizada, inclusive inexistente, e IP confiável; renovação identificável usa sessão; operação administrativa autenticada usa conta solicitante. Chaves derivadas por HMAC de segredo da instância com separação de finalidade/dimensão e versão seguem 09 §4; rotação não pode apagar quota ou bloqueio. Durante coexistência de versões, a avaliação deve considerar e bloquear ordenadamente todo estado ativo do mesmo sujeito lógico, sem duplicar ocorrência por dimensão; se isso não puder ser garantido, falhar fechado até migração segura. Formato, custódia e procedimento exatos permanecem em 09/11. IP encaminhado só é confiável dentro da fronteira configurada de proxy; fora dela prevalece o endereço observado. Após todos os locks relevantes, obter T por `clock_timestamp()` e contar para cada sujeito ocorrências com `T − W < occurred_at AND occurred_at <= T`; a ocorrência exatamente em `T − W` saiu da janela. Para W usar 15 minutos no login e um minuto na renovação/administração. Se houver ocorrência futura por regressão anômala do relógio, não ocultá-la da decisão: impedir admissão até avaliação confiável e sinalizar falha fechada. Reavaliar tempo e guardas perto da confirmação se a transação se alongar; não usar instante de abertura da transação após espera.

**Criação, locks e admissão conjunta:** calcular todos os pares `(dimension,subject_digest)` aplicáveis, ordená-los binariamente e, para cada par, criar linha ausente com conflito não abortivo e bloquear a linha confirmada antes de avançar. Se a limpeza a removeu durante espera, repetir criação/lock do mesmo par. Não criar todos primeiro para só então ordená-los. Com todos os sujeitos bloqueados, criar/bloquear `login_failure_states` quando aplicável; a ordem inversa é proibida. Sob esses locks, capturar T, purgar somente ocorrências elegíveis conforme a retenção e contar em `(T − W, T]` todos os tetos e decidir **conjuntamente antes de qualquer inserção**; reavaliar T e guardas perto da confirmação se a transação se alongar. Se qualquer teto estiver saturado, recusar e não inserir ocorrência em nenhuma dimensão, auditando o excesso. Essa regra intencional impede que uma origem já limitada esgote quotas independentes de outros sujeitos. Se todos admitirem, inserir uma ocorrência com o mesmo T para cada dimensão aplicável, na mesma transação. Uma guarda posterior que recuse credencial, bloqueio, capacidade ou autoridade mantém ocorrências e auditoria obrigatórias, mas não confirma efeito de negócio. Não usar rollback geral para apagar contagem de recusa posterior.

**Limpeza, falhas e custo:** limpeza concorrente bloqueia sujeitos na mesma ordem, revalida T, remove ocorrências fora da janela/retenção e só remove sujeito quando nenhum estado necessário ou operação concorrente depender da linha; requisição que esperou essa remoção recria/bloqueia antes de decidir. Retenção não pode ser menor que a participação em qualquer janela; margem e purga seguem 11/12. O teto limita ocorrências vivas por sujeito na janela, mas não limita a quantidade global de sujeitos distintos: medir crescimento, contenção, pool, bloat e custo de auditoria em 11/13, sem expulsar estado vivo para ganhar capacidade. Retry limitado de deadlock/serialização recomeça a transação inteira e não substitui locks. Falha de avaliação, escrita, limpeza indispensável ou auditoria obrigatória impede confirmar operação dependente, sem fallback autoritativo local. Resposta perdida após commit não desfaz consumo confirmado nem autoriza repetição automática de efeito não idempotente.

Detalhes de custódia/rotação da chave HMAC, parsing de IP/proxy, políticas operacionais, catálogo de auditoria e provas executáveis continuam nos documentos 09/11/12/13. As consultas, constraints, locks e índices acima integram a **definição física aprovada de 07 v0.2.5**, alinhada à escolha especializada aprovada; sua execução não foi validada.

### 8.2 `login_failure_states`

`subject_digest bytea PRIMARY KEY`, `consecutive_failures integer NOT NULL CHECK(consecutive_failures>=0)`, `window_started_at timestamptz NOT NULL`, `blocked_until timestamptz NULL`, `updated_at timestamptz NOT NULL`. Chave protegida deriva do e-mail normalizado mesmo se a conta não existe, sem confirmação pública; `subject_digest` nunca é e-mail. Na escolha especializada de 09, inserir/bloquear a linha ausente de `login_failure_states` **após** bloquear todos os sujeitos de rate limiting aplicáveis em §8.1; toda operação e limpeza que toque ambos mantém essa ordem. Dez falhas consecutivas geram bloqueio de 15 minutos; sucesso comprovado ou término seguro da janela zera o contador no mesmo efeito obrigatório, com auditoria pertinente. Após o lock, comparar `blocked_until` com o instante de decisão; reavaliar antes da confirmação se a transação se alongar. Bloqueio não altera `accounts.account_status`. Proteção e rotação da chave digest, política de janela e limpeza são detalhadas em 09/11/12; rotacionar chave sem migração simultânea de estado não pode zerar bloqueios.

### 8.3 `session_csrf_states`

Representação física **proposta**, sincronizada com as decisões humanas 10-Q14/Q15/Q16 e `10` §10: uma única linha por sessão no PostgreSQL compartilhado, sem nova entidade.

| Coluna | Tipo/nulidade | Significado |
|---|---|---|
| `session_id` | `uuid PRIMARY KEY REFERENCES sessions(id)` | vínculo exclusivo com a sessão; PK/FK preservadas |
| `proof_digest` | `bytea NOT NULL` | SHA-256 integral (32 bytes) da prova corrente |
| `previous_proof_digest` | `bytea NULL` | SHA-256 integral (32 bytes) da antecessora imediata, quando houver |
| `created_at` | `timestamptz NOT NULL` | primeira emissão; imutável |
| `rotated_at` | `timestamptz NULL` | instante autoritativo da última substituição da corrente |
| `previous_valid_until` | `timestamptz NULL` | prazo exclusivo de aceitação da antecessora |

Constraints de linha documentais: `octet_length(proof_digest) = 32`; antecessora nula ou com `octet_length(previous_proof_digest) = 32`; `previous_proof_digest` e `previous_valid_until` ambos nulos ou ambos presentes. Preservar `rotated_at IS NULL OR rotated_at >= created_at`. Quando houver antecessora, exigir explicitamente `rotated_at IS NOT NULL` e `rotated_at < previous_valid_until <= rotated_at + 30 segundos`. Esses requisitos não dependem de comparação com relógio corrente em CHECK; validade da sessão e prazo atual são guardas transacionais.

Cada prova é gerada por CSPRNG com pelo menos 256 bits; somente os digests são persistidos. O transporte é decodificado deterministicamente até os bytes originais antes de SHA-256. A validação compara os digests em tempo constante apropriada, exclusivamente no contexto da sessão válida; o digest persistido não é prova apresentável e não serve para procurar sessão. `Origin` continua obrigatório conforme 08/09.

Login cria a corrente com par anterior nulo. Refresh, alteração própria de senha e bootstrap CSRF substituem a prova segundo `10` §10. Sob os locks aplicáveis e tempo `T` do PostgreSQL após espera: corrente anterior → `previous_proof_digest`; nova prova → `proof_digest`; `rotated_at = T`; `previous_valid_until` posterior a T e no máximo T + 30 segundos. Descartar o par anterior já existente: na terceira emissão, somente a terceira corrente e a segunda antecessora podem ser aceitas; a primeira não é recuperada nem tem prazo prolongado.

Serializar pelo lock de `sessions` e pelo estado compartilhado, mantendo integralmente a ordem global de §11.1. No bootstrap, sessão → família/membro quando exigidos pelas guardas do cookie → estado CSRF; no refresh e na alteração própria, sessão → família → membro → estado CSRF, sempre depois das classes anteriores exigidas. No login, inserir CSRF na fase de escritas posteriores. Não adquirir CSRF para depois esperar por sessão/família/membro; não criar nova estratégia de locking nem lock local autoritativo. Refresh/senha confirmam rotação CSRF no mesmo efeito transacional dos demais artefatos; bootstrap confirma somente a substituição, sem estender sessão ou renovar refresh.

Aceitar corrente ou antecessora imediata com `agora < previous_valid_until`, além de sessão e demais guardas válidas; em igualdade o prazo venceu. Revalidar antes da efetivação se houver espera/alongamento conforme §2. Logout, revogação ou expiração invalidam **ambas imediatamente**, mesmo com linha ainda presente ou prazo anterior não vencido. A prova não autentica, não substitui Origin e não mitiga XSS. Limpeza do par vencido segue os mesmos locks e reavaliação; não apaga corrente apta, não restaura antecessora nem prolonga sobreposição. PK por sessão continua suficiente para lookup; nenhum índice adicional é introduzido.

Esta seção especifica o layout e invariantes para revisão; nenhuma migration executável foi criada ou executada, nem houve DDL ou alteração de banco.

## 9. Idempotência persistente

`idempotency_records` contém:

| Coluna | Tipo/nulidade | Regra |
|---|---|---|
| `id` | `uuid NOT NULL` | PK UUIDv7 |
| `requester_account_id` | `uuid NOT NULL` | FK V1 para `accounts(id)` com `ON DELETE RESTRICT`; exclusão futura exige revisão |
| `operation_key` | `text NOT NULL` | identificador interno fixo da operação, não rota arbitrária |
| `key_digest` | `bytea NOT NULL` | representação protegida de `Idempotency-Key`; nunca chave bruta se sensível |
| `request_fingerprint` | `bytea NOT NULL` | impressão segura de payload canônico minimizado; desenho criptográfico em 09 |
| `processing_state` | `text NOT NULL` | `reserved` ou `completed`; estado auxiliar, não de negócio |
| `result_reference` | `jsonb NULL` | apenas IDs e discriminador necessários para recuperar resposta autorizada, sem segredo/corpo íntegro |
| `created_at`, `expires_at` | `timestamptz NOT NULL` | validade padrão 24 horas; `expires_at > created_at` |
| `completed_at` | `timestamptz NULL` | `completed` requer instante e referência mínima ou marcador explícito de resultado sem objeto |

`UNIQUE(requester_account_id,operation_key,key_digest)` é permanente durante a retenção; não usar índice parcial com `now()` para unicidade temporal. `CHECK (processing_state IN ('reserved','completed'))`, `CHECK (expires_at > created_at)`, `CHECK (result_reference IS NULL OR jsonb_typeof(result_reference)='object')` e `CHECK ((processing_state='reserved' AND completed_at IS NULL AND result_reference IS NULL) OR (processing_state='completed' AND completed_at IS NOT NULL AND completed_at >= created_at AND result_reference IS NOT NULL))`. A referência de `completed` é um objeto JSON mínimo com discriminador explícito, inclusive quando não houver objeto de domínio; allowlist e tamanho são validados na aplicação. `reserved` é apenas estado transitório da transação, nunca confirmável na baseline: além da guarda de escrita, uma constraint trigger diferida consulta **o estado final da linha pelo ID** no fim da transação e rejeita linha existente que não terminou `completed` (linha já removida não precisa concluir); avaliar `NEW` do INSERT inicial seria incorreto. `CHECK` isolado não conhece o momento do commit. Não criar lease persistido sem decisão e prova próprias.

**Sequência sob exclusão concorrente em `READ COMMITTED`:** após os locks anteriores da ordem global, executar `INSERT ... ON CONFLICT (requester_account_id,operation_key,key_digest) DO NOTHING RETURNING id` para tentar reservar a linha com UUIDv7 e `reserved`; a unique key serializa a mesma chave, inclusive se a linha ainda não existia. Se `RETURNING` trouxer o ID, a transação possui a nova reserva. Se não trouxer linha, inclusive após espera por inserção concorrente não confirmada, executar **em comando posterior**, com novo snapshot, `SELECT ... FOR UPDATE` pela mesma chave; não prosseguir com leitura da mesma instrução de inserção. Se a consulta não encontrar linha após uma alteração concorrente, inclusive limpeza que a removeu, repetir a tentativa de inserção com limite de tentativas e falhar fechado se o limite for excedido. Violação `23505` inesperada não autoriza consulta na transação abortada: fazer rollback até um savepoint válido ou reiniciar a transação inteira antes de reler. Após inserir ou bloquear linha confirmada, capturar novo `clock_timestamp()` antes de decidir. Linha válida com fingerprint diferente causa conflito sem efeitos; linha válida com fingerprint igual permite recuperar somente após validar identidade, sessão e autoridade **atuais** sob locks pertinentes, sem repetir efeitos. Linha expirada, sob lock da mesma chave, pode ser substituída por novo ID/fingerprint apenas depois de confirmar `expires_at <= instante_atual` e de não haver operação anterior não confirmada; remover/substituir a linha antiga e inserir a nova na mesma transação, com efeitos e auditoria. Se a limpeza já a removeu, a tentativa de inserção disputa a mesma unique key com qualquer concorrente; reavaliar após qualquer espera. Repetir leitura temporal e de autoridade perto da confirmação quando relevante. A transação que efetua negócio marca `completed` antes do commit; rollback elimina reserva e efeitos juntos. Se uma guarda posterior recusar a operação após reserva, remover a linha `reserved` na mesma transação antes de confirmar somente quota e auditoria obrigatórias; a trigger diferida impede esquecer esse passo. Isso não define resposta HTTP idempotente para recusas. Perda da resposta após commit não autoriza reproduzir segredo nem repetir efeito; 08/10 definem a recuperação pública, e autorrevogação não permite recuperar pela sessão encerrada.

O índice para limpeza em `expires_at` e remoção em lotes não pode permitir apagar linha ainda válida ou linha bloqueada por operação em curso. Limpeza usa o mesmo lock da chave e um instante obtido **após** adquiri-lo; revalida expiração e remove somente `completed` vencido, em lotes. Em `READ COMMITTED`, resultado removido após vencimento deixa de ser recuperável pelo contrato temporal; uma operação que começou antes do vencimento mas aguardou lock reavalia o prazo atual e não recupera a linha vencida. Retenção após 24h e reaproveitamento da chave não prometem deduplicação fora do TTL. FK física de `requester_account_id` para `accounts(id)` usa `RESTRICT` na V1; exclusão/anonimização futura requer revisão e pseudonimização controlada.

## 10. Auditoria e evidência contingencial

### 10.1 `audit_events`

`id uuid PRIMARY KEY`, `event_type text NOT NULL`, `result text NOT NULL`, `occurred_at timestamptz NOT NULL`, `actor_kind text NULL`, `actor_reference text NULL`, `target_kind text NULL`, `target_reference text NULL`, `session_reference uuid NULL`, `technical_origin jsonb NULL`, `request_id text NOT NULL`, `correlation_id text NULL`, `metadata jsonb NOT NULL DEFAULT '{}'::jsonb`. Ator/alvo são referências **lógicas**, sem FKs. Checks: `(actor_kind IS NULL) = (actor_reference IS NULL)`, `(target_kind IS NULL) = (target_reference IS NULL)`, `length(btrim(request_id)) > 0`, `jsonb_typeof(metadata)='object'` e `technical_origin IS NULL OR jsonb_typeof(technical_origin)='object'`. Ator/alvo conhecidos e aplicáveis são obrigatórios segundo a operação, verificação do catálogo em 12; `session_reference` pode sobreviver à retenção/anonimização sem FK. Dados técnicos e `metadata` submetidos a allowlist, limites de tamanho e proibição de senha, token, cookie, segredo, verifier e digest. Índices adicionais estão em §12.

A tabela é append-only **no nível das operações normais da aplicação**: a role de runtime recebe INSERT/SELECT restrito e continua sem `UPDATE/DELETE`. Q19 introduz uma única exceção: uma role operacional de pseudonimização, separada do runtime e das permissões administrativas ordinárias, pode receber `UPDATE(actor_reference, target_reference)` e nenhuma outra coluna de `audit_events`. `session_reference` permanece fora do grant excepcional da V1. Essa autoridade não recebe `DELETE` e não pode alterar `id`, `event_type`, `result`, `occurred_at`, `actor_kind`, `target_kind`, `session_reference`, `technical_origin`, `request_id`, `correlation_id` ou `metadata`. A operação existe exclusivamente para substituir referência diretamente identificável após exclusão/anonimização por pseudônimo determinístico conforme 12 §16, usando o namespace textual reservado ali definido; é auditável e não autoriza edição genérica de `AuditEvent`.

Manutenção de retenção permanece em autoridade operacional específica e independente. Escrita administrativa ordinária só confirma com seu evento na mesma transação; leitura auditável insere evento durável **antes** de liberar a resposta. A Q19 não exige nova representação física: as colunas existentes comportam a especialização, sem nova tabela, coluna, constraint, trigger ou migration.

### 10.2 `containment_evidence`

`id uuid PRIMARY KEY`, `containment_type text NOT NULL`, `result text NOT NULL`, `occurred_at timestamptz NOT NULL`, `actor_kind text NULL`, `actor_reference text NULL`, `target_kind text NULL`, `target_reference text NULL`, `session_reference uuid NULL`, `request_id text NOT NULL`, `correlation_id text NULL`, `metadata jsonb NOT NULL DEFAULT '{}'::jsonb`, `reconciliation_state text NOT NULL CHECK(reconciliation_state IN ('pending','reconciled'))`, `reconciled_at timestamptz NULL`, `audit_event_id uuid NULL REFERENCES audit_events(id) ON DELETE RESTRICT`. Checks: pares kind/reference nulos juntos, `length(btrim(request_id)) > 0`, `jsonb_typeof(metadata)='object'` e `((reconciliation_state='pending' AND reconciled_at IS NULL AND audit_event_id IS NULL) OR (reconciliation_state='reconciled' AND reconciled_at IS NOT NULL AND audit_event_id IS NOT NULL))`. `UNIQUE(audit_event_id)` quando presente. Índices adicionais em §12. Os mesmos limites de minimização de `audit_events` se aplicam. Este registro é evidência especial de segurança, **não** evento editável de auditoria; apenas seu status e referência de reconciliação mudam por processo controlado. Reconciliação cria novo `audit_event` append-only e atualiza marcador/referência em uma transação, sem alterar evento anterior. Critérios, permissão, retenção, exportação e pseudonimização são de 12.

Somente contenção obrigatória de segurança pode usar essa rota. **Falha recuperável** é erro localizado da instrução/caminho normal de `audit_events` que deixe PostgreSQL conectado e gravável, permita `ROLLBACK TO SAVEPOINT` e não afete a escrita do efeito nem de `containment_evidence` (por exemplo erro de constraint específico do evento, cuja causa seja classificada e cuja evidência mínima permaneça válida). Antes da tentativa normal, criar `SAVEPOINT`; se ela falhar de forma recuperável, voltar ao savepoint, confirmar a transação ainda utilizável, inserir evidência mínima e somente então confirmar junto com a revogação. A tentativa de contingência não pode esconder dados obrigatórios inválidos nem uma violação de segurança.

Se não houver savepoint utilizável ou a primeira transação precisar ser abandonada, fazer rollback **sem efeito de contenção confirmado** e iniciar nova transação: adquirir novamente todos os locks, revalidar conta, sessão, autoridade, tempo, revogação ainda necessária e demais guardas, e gravar efeito + evidência no mesmo commit. Falha de conexão, commit incerto, banco não gravável, erro compartilhado pelas duas tabelas/rotas ou falha de `containment_evidence` não autorizam declarar revogação concluída ou evidência recuperável; operações dependentes falham fechadas e readiness é negativa. Resultado de commit ambíguo exige verificação durável antes de qualquer declaração ou retry, sem duplicar efeito.

A role de runtime recebe apenas INSERT/SELECT necessários em `audit_events` e INSERT em `containment_evidence`; atualização do estado de reconciliação cabe a role operacional separada e auditada em 12. O caminho contingencial deve ter seus próprios privilégios mínimos e validações de tipo, resultado, `request_id` e metadados, sem depender da inserção normal que falhou; a FK opcional `audit_event_id` permanece nula até reconciliação e não deve exigir evento normal na contenção. Testar falhas localizadas, comuns, de conexão e de commit em 13. Incompatibilidade permanente de schema exige correção operacional/readiness negativa; contingência não autoriza escrita administrativa ordinária sem auditoria normal. Reconciliação, retenção, acesso, pseudonimização e exportação permanecem em 12.

## 11. Isolamento, ordem de locks e SQL de referência

### 11.1 Estratégia transacional

**Proposta:** `READ COMMITTED`, com locks explícitos de linhas e serialização por guardas estáveis, mais unique/FK/check como proteção final. Não basta uma segunda leitura em `READ COMMITTED`: a leitura autorizadora e o efeito usam os bloqueios descritos. Timeout de lock/transação impede espera ilimitada; somente repetir uma transação inteira após erro transitório reconhecido, com limites e novo exame de autoridade. `23505` é conflito/idempotência conforme contexto; `40P01` deadlock, `40001` serialização e `55P03` indisponibilidade de lock podem exigir retry limitado da operação **antes de commit conhecido**. Erro de commit ambíguo não autoriza repetir geração/entrega de segredo ou efeito não idempotente; consultar registro durável de idempotência e aplicar 08/10. Não executar I/O externo, hash Argon2id ou espera de coletor enquanto se mantêm locks.

**Ordem global proposta** para operações que precisem de cada conjunto: (1) linha singleton `authorization_coordination` para operações que alteram/projetam autorização; (2) chave idempotente, incluindo inserção inicial/espera no índice único ou lock da linha existente; (3) para **cada** par ordenado `(dimension,subject_digest)` aplicável, criar/bloquear `rate_limit_subjects` antes do próximo e só depois criar/bloquear `login_failure_states` quando aplicável, conforme a escolha aprovada de 09; (4) `accounts` em UUID crescente; (5) `roles` e `capabilities` por tabela/ID sob coordenação; (6) `credentials`/`service_clients` e `service_credentials`; (7) `sessions` por ID; (8) `refresh_token_families` por ID; (9) `refresh_tokens` por ID; (10) escrita de vínculos, controle de abuso conforme algoritmo escolhido, auditoria e resultado. Quando um ramo não precisar de conjunto anterior, apenas o omite, sem adquirir conjunto anterior após conjunto posterior. Limpeza de rate limiting segue criação/lock ordenados de sujeitos antes de apagar ocorrências vencidas, conforme §8.1. Transação curta de recusa por limite/credencial/autoridade confirma apenas controles e auditoria obrigatórios; nunca confirma efeito de negócio. Para operação admitida, quota, efeito e auditoria confirmam juntos. Não usar rollback geral para descartar uma recusa que já consumiu quota. A sequência física do passo (3), seus fluxos e índices integram a definição aprovada de 07 v0.2.5, alinhada à escolha especializada aprovada em 09; permanecem dependentes de validação executável posterior. Testes de deadlock em 13 são obrigatórios antes de implementação.

Para evitar inversão, um pedido que pode exigir o singleton adquire-o **antes** de bloquear conta; login administrativo segue singleton → conta → sessão/família/membro. Login normal e renovação normal bloqueiam conta → sessão → família → membro; se sua emissão consulta autorização, também precisam do singleton antes da conta, para não emitir R/E inconsistente. Portanto, **toda emissão de token humano e toda alteração de autorização seguem singleton → conta**. Revogação sem consulta de catálogo pode operar conta → sessão/família, desde que nunca espere pelo singleton após bloquear a conta; quando exigir autoridade administrativa, singleton primeiro. Idempotência pertence a essa ordem antes de conta; a busca preliminar por chave não constitui guarda de autoridade. Operações de serviço usam `service_clients` → `service_credentials` e listas, separadas das linhas humanas. Rotação de chave e atualização de catálogo usam singleton e suas linhas, sem inverter a ordem.

### 11.2 Fluxos que exigem uma transação

| Fluxo | Leitura coordenada e efeito inseparável |
|---|---|
| Criação de conta | autoridade anterior, unicidade, conta + senha + papéis aprovados + versão + evento + resultado idempotente |
| Login humano | limites e bloqueio válidos, conta/credencial e contexto, teto global/subteto, eventual revogação antiga, sessão + família + membro + CSRF aplicável + auditoria |
| Renovação | controles, conta/sessão/família/membro e R/E coerentes, consumo + sucessor + `last_used_at` + `idle_expires_at` + evento obrigatório |
| Alteração própria de senha | senha atual comprovada, verificador novo, revogação das demais sessões/famílias, preservação da autora, consumo de membro e sucessor único na mesma família, auditoria (`IAS-DEC-058`) |
| Desabilitação administrativa de credencial — 10-Q01 | autoridade e guardas ordinárias, credential_status disabled, todas as sessões ativas da conta (normais/administrativas) com credential_disabled, famílias correspondentes e auditoria obrigatória no mesmo commit; account_status preservado; falha impede sucesso parcial |
| Substituição administrativa/comprometimento | autoridade e alvo, verificador/status, revogações correspondentes, último administrador se operação ordinária, auditoria normal; contingência somente em contenção obrigatória de segurança sob §10.2 |
| Mudança de autorização | autoridade do solicitante e todos os afetados, R/E antes/depois, invariante de administrador completo, limite do token, vínculos/catálogo, versões e revogações por perda, evento e idempotência |
| Troca de credencial de serviço | cliente e corrente, remoção do digest anterior e nova corrente sem sobreposição, evento |
| Contenção excepcional | efeito de segurança/revogação + `audit_events` ou `containment_evidence` na mesma transação |

SQL **ilustrativo, não uma transação executável completa** da rotação; pressupõe conta, sessão, família, membro e eventual coordenação de autorização já bloqueados e revalidados, inclusive expiração pelo mesmo instante `$6` obtido de `clock_timestamp()` após os locks. O exemplo omite auditoria, sessões, limites e commit, que continuam obrigatórios:

```sql
UPDATE refresh_tokens
SET consumed_at = $6, replaced_by = $3
WHERE id = $1 AND family_id = $2 AND consumed_at IS NULL
  AND expires_at > $6
RETURNING id;
-- exigir exatamente uma linha; zero/múltiplas ou erro => rollback integral
INSERT INTO refresh_tokens (id, family_id, digest, issued_at, expires_at)
VALUES ($3, $2, $4, $6, $5);
-- exigir exatamente uma linha; FK diferida, checks e unicidades validados no commit
```

O fluxo só confirma depois de atualizar `sessions.last_used_at`/`idle_expires_at`, efetuar auditoria e todas as outras guardas. `$5` deve ser estritamente posterior a `$6` e menor ou igual ao limite absoluto. Reavaliar os prazos sob locks perto da confirmação; se vencerem, rollback da rotação, sem entregar sucessor. O segredo opaco pode ser preparado antes da transação, mas somente seu digest entra no banco; a entrega do segredo/cookie ocorre **após** commit. Se a resposta se perder, não reconstruir nem reenviar segredo a partir do banco. O caminho de alteração própria de senha usa a mesma transição com a sessão autora preservada; sua recuperação HTTP depende de 08/10.

Não declarar sucesso para operação administrativa se o evento durável correspondente falhar; não liberar resultado de leitura auditável antes da inserção e commit do evento. Evitar SQL com `SKIP LOCKED` nos conjuntos de autoridade, último administrador ou teto de sessão, pois ignorar linha bloqueada pode confirmar decisão incompleta.

A rotação CSRF de refresh e alteração própria integra esses mesmos commits conforme §8.3; bootstrap usa a mesma coordenação da sessão e não renova a família. A ordem global de §11.1 permanece integralmente preservada.

### 11.3 Cenários concorrentes e falhas — obrigações de revisão

Em todas as linhas, `coord.` é `authorization_coordination` quando a operação emite/projeta autorização; a ordem detalhada permanece §11.1. Os cenários de abuso aplicam a escolha especializada aprovada em 09 §§3–5; tabelas, índices e locks concretos são proposta física deste 07 e ainda exigem validação executável. Nenhum cenário presume efeito confirmado depois de falha de escrita ou commit incerto. Uma recusa após admissão no controle de abuso confirma **apenas** contagem/auditoria obrigatórias, se PostgreSQL puder fazê-lo; nenhuma linha presume resultado HTTP de 08.

| Cenário | Ordem de locks e guarda reavaliada | Efeito durável / efeito rejeitado | Resultado esperado |
|---|---|---|---|
| Token ou sessão vence durante espera | Coord. → controle de abuso → conta → sessão/família/membro; capturar `clock_timestamp()` após a espera e comparar expirações, reavaliando perto da confirmação | Tentativa/auditoria aplicável; nenhuma emissão/renovação por membro ou sessão vencidos | Recusa segura, sem restaurar validade pelo instante de início da transação. |
| Duas tentativas trazem conta/IP em ordens inversas, com chaves ausentes | Ordenar pares binariamente; criar/bloquear cada sujeito antes do próximo, recriando se limpeza removeu a linha durante espera; depois `login_failure_states` | Cada requisição admitida grava uma ocorrência por dimensão; nenhuma admissão acima de qualquer teto | Ordem de criação e lock evita ciclo por inserções inversas; retry não substitui coordenação. |
| IP saturado e conta ainda abaixo do teto | Bloquear ambos os sujeitos; capturar T e avaliar conjuntamente antes de inserir | Nenhuma ocorrência em IP ou conta; auditoria do excesso aplicável; nenhum login | Origem já limitada não consome quota independente da conta. |
| Guarda posterior recusa após admissão de quota | Sujeitos → `login_failure_states` se aplicável → conta/guarda; todos os tetos passaram antes da inserção | Uma ocorrência por dimensão admitida e auditoria persistem; nenhum efeito de negócio | Recusa não desfaz quota já consumida; falha de persistência fecha o fluxo. |
| Administração recusada por falta de autoridade | Coord. → idempotência se exigida → sujeito de quota → conta/alvos; testar capacidade, autoridade e guardas atuais | Quota de 60/min e auditoria duráveis quando alcançadas; nenhuma mutação administrativa | Recusa, sem rollback que apague contagem; se auditoria/controle falhar, falha fechada. |
| Autoridade muda durante espera | Coord. antes de conta/alvos; reler autoridade atual após locks, inclusive versão e sessão | Tentativa/auditoria aplicável; mutação com poderes antigos rejeitada | Recusa se autoridade se perdeu antes da efetivação; operação já confirmada não retroage. |
| Duas operações disputam último administrador | Coord. → contas afetadas por UUID; calcular estado composto e predicado de administrador completo | No máximo uma alteração que preserve administrador completo; tentativa recusada auditada | A segunda reavalia estado confirmado e não remove o último. |
| Logins concorrentes chegam aos tetos total/administrativo | Coord. → sujeitos/`login_failure_states` → conta → sessões por ID → famílias/membros; contar ativas pelo instante pós-lock | Revogação da mais antiga necessária + sessão/família/membro novo + quota/auditoria no mesmo commit; nenhum excedente confirmado | `<=5` sessões totais e `<=2` administrativas, com desempate determinístico. |
| Duas renovações usam o mesmo membro | Coord. → quota → conta → sessão → família → membro; `consumed_at IS NULL` e prazos após locks | Uma consome e cria sucessor; outra não cria nem recebe segredo, mas registra tentativa/auditoria aplicáveis | Concorrência na janela de até 5 s recebe erro seguro; reutilização confirmada fora dela segue revogação de 10. |
| Renovação concorre com troca própria de senha ou revogação | Coord. → conta → sessão/família/membro; verificar verificador/aptidão, revogação e membro corrente novamente | Vencedora confirma seus efeitos completos; perdedora não cria cadeia/família paralela nem preserva sessão revogada | Troca própria mantém mesma sessão/família e sucessor único; renovação do predecessor consumido não reemite segredo. |
| Chave idempotente vence durante espera | Coord. → `INSERT ... ON CONFLICT DO NOTHING` → `SELECT ... FOR UPDATE` em comando posterior se houve conflito → demais locks; reler TTL e `clock_timestamp()` após espera | Se vencida, substituição transacional pode iniciar nova execução; se válida, apenas recuperação autorizada; nunca duplicar efeito na validade | Não recuperar registro vencido pelo instante antigo; conflito/replay e respostas ficam em 08. |
| Commit conclui e resposta se perde | Locks e guardas já concluídos; consultar registro durável com autoridade atual para eventual recuperação | Efeitos, auditoria e `completed` permanecem; não executar novamente nem reconstruir segredo | Cliente tem resultado ambíguo até contrato 08/10; autorrevogação impede replay pela sessão encerrada. |
| Auditoria normal falha, PostgreSQL gravável | Locks da contenção → savepoint anterior ao evento; rollback ao savepoint ou nova transação com todos os locks/guardas refeitos | Revogação + `containment_evidence` no mesmo commit; nenhum efeito sem evidência | Contenção pode confirmar somente após escrita durável; reconciliação em 12. |
| Limpeza concorre com criação/uso de sujeito | Limpeza e requisição seguem a mesma ordem de sujeitos; ambas revalidam T; quem aguardou recria/bloqueia linha removida | Nenhuma ocorrência ainda válida ou bloqueio ativo é apagado para admitir acima do teto | Limpeza não é bypass; falha em avaliar estado necessário fecha o fluxo. |
| Falha de escrita ou conexão antes de confirmar quota | Sujeitos bloqueados e teto avaliado não bastam sem persistência; abortar ou tratar commit incerto como desconhecido | Nenhuma quota, auditoria ou efeito de negócio é declarado confirmado por inferência | Operação dependente falha fechada; prontidão negativa quando estado não puder ser avaliado/persistido. |
| Commit da quota conclui e resposta se perde | Não repetir por inferência; consultar estado durável e contrato de operação quando aplicável | Ocorrências e auditoria confirmadas permanecem, inclusive se negócio foi recusado depois da quota | Reenvio pode ser nova tentativa segundo 08; não apagar consumo nem repetir efeito não idempotente. |
| PostgreSQL/conexão falha antes de confirmar contenção | Locks/guardas não bastam sem confirmação; commit incerto exige verificação durável posterior | Nenhum efeito/evidência pode ser declarado confirmado por inferência | Operações dependentes falham fechadas e readiness negativa; não prometer evidência ou revogação concluída. |

**Cenários documentais adicionais do pacote (evidência executável futura em 13):** desabilitação concorrente com login/refresh deve serializar pela conta/credencial/sessões e confirmar todas as revogações e auditoria ou falhar; nenhuma renovação posterior ao efeito pode contorná-lo. Terceira emissão CSRF descarta a primeira prova; na fronteira de 30 segundos a antecessora vence; logout/revogação/expiração bloqueiam corrente e antecessora; limpeza concorrente reavalia sob os mesmos locks. Falha antes do commit não entrega prova ou sucesso parcial; resposta perdida não restaura segredo.

## 12. Índices, capacidade e manutenção

**Já providos por PK/UQ, sem índice adicional equivalente:** `credentials(account_id,type)`, `refresh_token_families(session_id)`, `refresh_tokens(digest)`, `refresh_tokens(family_id,id)` para a FK composta, `refresh_tokens(replaced_by)` não nulo, `service_credentials(service_client_id)` corrente, `idempotency_records(requester_account_id,operation_key,key_digest)`, `rate_limit_subjects(dimension,subject_digest)` e as PKs associativas. A proposta não cria cópia de `(family_id,replaced_by)` apenas por causa da FK que aponta para `(family_id,id)`.

**Índices adicionais justificados por consulta/limpeza:** `sessions(account_id,created_at,id) WHERE revoked_at IS NULL` para teto/mais antiga; `sessions(account_id,category,created_at,id) WHERE revoked_at IS NULL` para subteto administrativo; `refresh_tokens(family_id,issued_at,id)` para retenção/cadeia; `account_roles(role_id,account_id)` e `role_capabilities(capability_id,role_id)` para afetados por alteração indireta; `rate_limit_attempts(dimension,subject_digest,occurred_at,id)` para consulta da janela móvel exata e `(occurred_at)` para limpeza; `login_failure_states(blocked_until)` para limpeza; `idempotency_records(expires_at)` para TTL; `audit_events(occurred_at,id)` e `(request_id,occurred_at)` para retenção/correlação; `containment_evidence(reconciliation_state,occurred_at,id)` e `(request_id,occurred_at)` para reconciliação/correlação. Q19 fecha a política de pseudonimização, mas **não cria automaticamente índices por ator/alvo**: a correção funcional usa as colunas existentes, e qualquer índice adicional depende de medição de seletividade/custo em 13 e de evolução formal de 07 se necessário. `session_reference` permanece fora do escopo de pseudonimização da V1. Índices de data/expiração não substituem guardas temporais. Validar planos, seletividade e custo de escrita com `EXPLAIN (ANALYZE, BUFFERS)` em ambiente de teste sem dados sensíveis reais; retirar índice adicional se medições não justificarem seu custo.

Auditabilidade e detecção de replay impõem retenção de membro consumido pelo período aprovado em 10/12. Limpeza de sessões/famílias/membros respeita FKs, ordem e janela de segurança; expiração lógica funciona antes de limpeza física. Políticas de auditoria partem de 365 dias; purga e retenção são especializadas em 12, e a pseudonimização foi definida por Q19/12 como atualização operacional excepcional das referências identificáveis. **V1 não exige particionamento inicial**: considerar partição temporal de auditoria apenas após estimativa de volume/retention e prova de unicidade, FKs e rollout; não prometer 100 RPS/300 RPS ou RPO/RTO sem teste. Autovacuum, cardinalidade global de sujeitos, contenção do estado de abuso, pool, limites de conexões e manutenção exigem detalhamento operacional em 09/11/12 e dimensionamento em 13. Os índices e a limpeza de `rate_limit_attempts` integram a definição física aprovada deste 07, ainda sem medição executável.

## 13. Migrations e evolução

Migrations versionadas com `golang-migrate/migrate` executam por comando separado do mesmo artefato, em uma instância/banco por vez; runtime não migra ao iniciar. Uma release verifica versão esperada e compatibilidade no readiness. O comando serializa execuções de migration, usa conta de DDL separada da role de runtime e verifica versão e estado `dirty` registrados pela ferramenta; integridade dos arquivos de migration é controlada no pipeline de release, sem atribuir à ferramenta checksum que ela não fornece automaticamente. Nenhuma réplica recebe tráfego que exija schema ainda ausente. `up` cria primeiro tabelas base, depois vínculos/índices/FKs, índices de segurança, role/grants, singleton de coordenação e seed verificado do catálogo reservado; bootstrap da primeira conta ocorre em comando **separado**, transacional e auditado. Migração e bootstrap não criam senha em log.

Mudanças compatíveis seguem expansão antes de contração. Adição de coluna/constraint em tabela povoada requer backfill em lotes, validação, deploy compatível N/N-1, só então `NOT NULL`/restrição e remoção posterior quando autorizada. **Novo valor de estado** exige primeiro ampliar leitura/escrita e constraints de modo compatível com N/N−1, verificar que a versão antiga não rejeita ou interpreta incorretamente o valor, e somente depois permitir sua gravação; se essa compatibilidade não existir, bloquear rollout misto e obter decisão/release coordenado antes de habilitar o novo valor. Índices grandes podem usar `CREATE INDEX CONCURRENTLY` em migration não transacional isolada, com procedimento de falha/limpeza específico. Nunca usar `DROP` automático de coluna com material ou auditoria sem retenção e revisão. Arquivo `down` só existe se puder reverter com dados e código compatíveis; quando não for seguro, registrar explicitamente rollback operacional para versão compatível/restore testado em vez de `down` destrutivo. Mudança em constraints de estados/catálogo requer aprovação conforme hierarquia e compatibilidade de versões.

Restore verifica versão de schema, integridade, referências externas a chaves e ausência de ressurreição de revogações/credenciais. Se não houver prova segura, invalida sessões conservadoramente; credenciais/chaves inconsistentes impedem prontidão. Procedimento e ensaio de RTO/RPO são de 11–13. Backup do banco não substitui backup/custódia do mecanismo de segredos.

## 14. Matriz de rastreabilidade

| Elemento ou garantia | Fonte normativa | Concretização em 07 |
|---|---|---|
| Isolamento por aplicação; domínio externo | DEC-001–004, 035, 053; 03 §4/19; 06 §4/9 | um banco por instância; sem `tenant_id`/FK de domínio |
| Contas e senhas | DEC-019–023; 03 §8; 04 §3–5 | `accounts`, `credentials`, unicidades, dimensões separadas |
| Papéis e cálculo R/E/A/D | DEC-024, 043–047, 052; 03 §9; 05 §3–9 | catálogos, vínculos compostos, coordenação e versão por conta |
| Último administrador, autoridade e descrição | DEC-045–049; 05 §7–11 | transação com visão anterior/resultante, sem versão em metadados |
| Sessão, renovação e troca de senha | DEC-005, 027–029, 044, 058; 03 §10; 04 §6–8 | PK/FK/unique, bloqueios, um membro não consumido, sucessor |
| Serviço e chave | DEC-031, 034, 057; 03 §11–12; 04 §10–11 | cliente/credencial separados, corrente única, público no banco |
| Abuso distribuído e falha fechada | DEC-033, 053–055; 03 §14; 04 §12; 06 §22; 09 §§3–5 aprovadas expressamente | estado autoritativo e bloqueio no PostgreSQL; janela móvel exata, admissão conjunta e proposta física de tabelas, índices, locks e fluxos em §8.1, sem fallback local |
| Idempotência | DEC-037, 049, 059; 03 §14.4; 05 §11 | registro durável com chave única e resultado minimizado |
| Auditoria e contenção | DEC-039, 050, 054, 060; 03 §13–14; 06 §23 | evento append-only e evidência em transação de contenção |
| Pseudonimização de auditoria | 12-Q12/Q19; 12 §16 | `UPDATE` operacional excepcional somente sobre referências identificáveis elegíveis; runtime normal sem `UPDATE/DELETE`; sem mudança física |
| Biblioteca e migrations | DEC-036, 042, 056–057; 06 §19/29 | `pgx/v5`, SQL explícito, migração versionada e UUIDv7 |

**Rastreabilidade do pacote atual:** 10-Q01 humana → §§4.2/11.2 (IAS-REQ-FUN-015, IAS-UC-CRED-003); 10-Q14/Q15/Q16 humanas → §§3.1/8.3 e 09 §§16.4–16.5; proposta técnica Q13 → §6.3 e 09 §18/10 §5. A incorporação escrita encerra a falta de sincronização; a revisão e aprovação documental coordenadas foram concluídas.

## 15. Decisões pendentes, riscos e gate

| Questão | Impacto concreto | Encaminhamento |
|---|---|---|
| Q46: `Credential.disabled` e sessões existentes | encerrada por 10-Q01; efeito transacional incorporado em §§4.2/11.2 | revisão global/aprovação coordenada de 01–10 concluída; não há nova escolha humana |
| Normalização de e-mail Unicode/collation | `UNIQUE(normalized_email)` precisa equivalência exata com Go | especificação e ensaio antes da migration inicial; contrato 08 e ameaça 09 |
| Rate limiting: escolha especializada e parcela física aprovadas documentalmente | 09 §§3–5 aprovadas expressamente; representação de §§3.1/8.1/11/12/14 sincronizada e aprovada em 07 v0.2.5, ainda sem validação executável | detalhes de chave/IP/retention/capacidade em 09/11/12 e ensaios em 13 antes de implementar |
| Chave protegida de sujeito e demais digests/fingerprints | HMAC de sujeito e preservação de quotas na rotação estão em 09 §4; parâmetros, coexistência segura, colisão, privacidade e fingerprints de outros fluxos ainda requerem detalhamento | restante de 09/11 antes de implementar; nenhuma rotação pode zerar estado ativo |
| Retenção de renovação, auditoria e idempotência após expiração | replay, custo e pseudonimização | 10/12, preservando TTL aprovado de idempotência |
| Q19 — pseudonimização em `audit_events` | decisão humana tomada; compatível com colunas atuais | sincronização normativa nesta v0.3.1-proposta aprovada; nenhuma migration física; revisão coordenada concluída |
| Perda de resposta após commit de renovação/troca de senha | banco não pode reemitir segredo que não guarda | 08/10; UX e recuperação explícitas |
| Entrega/ativação da credencial de serviço e chaves | sem transação com cofre/consumidor | 09/11; nunca permitir sobreposição implícita |
| Cardinalidade e tempo de locks em alterações globais | singleton pode limitar vazão | benchmark/concorrência em 13; revisão formal antes de mudar garantias |

**Risco de engenharia da escolha especializada:** a janela móvel exata de §8.1 preserva as ocorrências dentro do intervalo, com possível crescimento global e contenção por sujeito. A escolha foi aprovada em 09, mas a implementação depende de revisão física de 07, detalhamento operacional em 09/11/12 e testes de concorrência em 13. Nenhum campo `jsonb` é autorização para persistir dados fora de allowlist.

**Rastreabilidade do gate de elaboração:** 06 §37 **afirma** que a aprovação expressa de 06 v1.0.0 liberou historicamente a elaboração documental de 07; o commit `6bb0675` confirma o registro no repositório, não substitui a manifestação humana. 00 §14 e 06 §37 registraram posteriormente a exigência de revisão humana de 00–06 e autorização adicional após `IAS-DEC-056`–`IAS-DEC-060`. A mensagem do responsável **“REVISÃO HUMANA PRÉ-07 APROVADA. Faça o commit e push dessas alterações”**, disponível nesta conversa em 2026-09-22, é evidência primária da aprovação da revisão; o commit `7434fa0` comprova a alteração de repositório correspondente, não é por si prova da manifestação. Não foi localizada manifestação separada que autorizasse, antes de sua elaboração inicial, o 07 após essa sincronização; não se infere autorização retroativa. A manifestação então registrada aprovou expressamente a escolha especializada de 09 §§3–5 e a exceção limitada de sequência e autorizou aquela sincronização de 07; naquele momento, ela não aprovava o documento 07 completo nem autorizava implementação, SQL ou migrations. A aprovação integral da versão exata `0.3.1-proposta` ocorreu posteriormente, em 2026-09-28, conforme o estado atual abaixo.

**Estado atual:** **Aprovado**. A baseline anterior permanece historicamente aprovada em 2026-09-25. Esta versão exata `0.3.1-proposta`, que contém somente a sincronização normativa de Q19, recebeu GATE A na revisão independente final e foi aprovada por manifestação humana expressa em 2026-09-28. O sufixo `-proposta` é preservado no identificador de versão para rastreabilidade e não indica o estado vigente. Implementação continua não autorizada.

**Registro histórico: v0.2.5 aprovada definitivamente por manifestação humana expressa em 2026-09-23.** A escolha de algoritmo em 09 §§3–5 recebeu aprovação expressa e a parcela física de 07 foi sincronizada e incluída nesta aprovação documental. A ausência de evidência de autorização anterior à elaboração inicial continua registrada acima e não é sanada retroativamente. Detalhes operacionais em 09/11/12 e validação executável em 13 continuam necessários antes da implementação. **A aprovação documental de 07 não autoriza código, SQL ou execução de migrations; esses permanecem atos posteriores e distintos.**

**Critérios para aprovação documental de 07:** (1) cada entidade da V1 tem representação ou exclusão motivada, inclusive rate limiting após 09; (2) unicidades, FKs e checks não contradizem estados/ciclos; (3) operações concorrentes preservam autoridade, último administrador, tetos, renovação e auditoria; (4) nenhum estado crítico depende de réplica; (5) fronteiras com 08–12 e pendências são explícitas; (6) plano de migrations é reversível somente quando seguro; (7) não há alegação de execução; (8) a parcela física de rate limiting foi sincronizada com 09 §§3–5 e revisada documentalmente. A aprovação humana da v0.2.5 foi registrada expressamente em 2026-09-23; não é inferida pela autorização para redigir.

**Conferência final dos achados REV-07-09/10:** §7.2 restringe a unicidade aos digests presentes e exige geração operacional de segredo novo sem reter histórico; §9 usa `ON CONFLICT DO NOTHING`, nova instrução com snapshot e lock, e recuperação explícita para `23505`. A correção não altera 00–06 nem declara o protocolo testado em PostgreSQL.

**Validação documental histórica da versão 0.2.5:** correção final de rastreabilidade da versão aprovada de 09 e comparação pontual da parcela de rate limiting com decisões 00, requisitos 01, especializações 03/04/06 e 09 §§3–5 aprovadas expressamente, além de revisão dos cenários de §11.3. **Não realizados:** criação de banco, aplicação de DDL/migrations, `EXPLAIN`, testes de concorrência/segurança, carga, restauração e revisão independente. O esquema está **aprovado documentalmente na versão 0.2.5**; implementação e execução de migrations permanecem não autorizadas e dependem do fechamento dos pontos bloqueantes de seus módulos e dos gates posteriores.

**Validação documental desta v0.3.1-proposta, aprovada em 2026-09-28:** comparação da Q19 com §§3.1, 10.1, 10.2, 12, 14 e 15; confirmado que `actor_reference`/`target_reference` são `text`, `session_reference` é `uuid` e permanece fora do grant excepcional da V1, runtime normal não possui `UPDATE/DELETE` em `audit_events` e não há trigger/constraint que exija alteração física para a exceção. Não foram executados DDL, migration, `EXPLAIN`, testes de concorrência, carga ou segurança. A necessidade de índice adicional para pseudonimização/consulta permanece questão de medição, não requisito físico introduzido por Q19.
