# 12 --- Observabilidade, auditoria e retenção

**Projeto:** Identity and Access Server --- IAS\
**Versão:** 0.3.2-proposta\
**Estado:** Aprovado\
**Data:** 2026-09-28\
**Data de aprovação documental:** 2026-09-28\
**Origem:** baseline aprovada 00--11 + `rodada-de-decisoes-12.md`
atualizada com Q19\
**Autorização:** documento aprovado; **não autoriza implementação**

------------------------------------------------------------------------

## 0. Histórico desta revisão

  ------------------------------------------------------------------------------
  Versão             Data         Estado              Alteração
  ------------------ ------------ ------------------- --------------------------
  `0.1.0-proposta`   2026-09-28   superada            primeira consolidação
                                                      proposta Q01--Q18

  `0.2.0-proposta`   2026-09-28   revisada            incorporou
                                  independentemente   IAS-12-REV-001--006 e
                                                      008--014; manteve
                                                      pseudonimização como gate
                                                      humano

  `0.3.0-proposta`   2026-09-28   revisada            incorporou Q19,
                                  independentemente   sincronização normativa de
                                                      07, REV2-001--004, ajuste
                                                      de
                                                      `abuse_protection_state` e
                                                      pré-checagem
                                                      `02--11 → event_type`;
                                                      revisão final encontrou
                                                      IAS-12-FINAL-001--005

  `0.3.1-proposta`   2026-09-28   proposta para       corrige
                                  revisão             IAS-12-FINAL-001--005:
                                  independente final  completa o catálogo com
                                                      recovery,
                                                      `ServiceCredential` e
                                                      descarte de
                                                      `SigningKey prepared`;
                                                      fecha o lifecycle
                                                      normativo do material de
                                                      pseudonimização; corrige o
                                                      contrato de métricas;
                                                      atualiza rastreabilidade
  ------------------------------------------------------------------------------

### Correção posterior à revisão da v0.3.1

**v0.3.2-proposta --- 2026-09-28:** corrige IAS-12-FINAL3-001--002:
cobertura do cutover/retirada de HMAC de abuso/idempotência e matriz
normativa `required | conditional | not_applicable` dos metadados dos
eventos adicionados nas revisões finais. A revisão independente final focada/de regressão concluiu GATE A e a versão exata foi aprovada por manifestação humana expressa em 2026-09-28. ---

A segunda revisão independente da v0.2.0 concluiu **REQUER AJUSTES E UMA
DECISÃO HUMANA ANTES DA APROVAÇÃO FINAL**. Os ajustes obrigatórios foram
registrados como IAS-12-REV2-001--004 e a decisão humana pendente foi
formalizada como 12-Q19.

A Q19 aprovou a atualização operacional excepcional e controlada de
referências identificáveis no próprio `audit_events`. A análise de
impacto em `07-esquema-do-banco.md` concluiu **Caso B**: sincronização
normativa pontual, sem nova tabela, coluna, índice, constraint ou
migration.

A revisão independente final da v0.3.0 manteve REV2-001--004 e Q19 como
resolvidos, considerou `07` tecnicamente apto e identificou cinco
correções delimitadas em `12`: IAS-12-FINAL-001--005. Esta
v0.3.1-proposta corrige somente esses achados e a rastreabilidade
diretamente afetada, sem reabrir Q01--Q19, sem alterar o schema físico
de 07 e sem autorizar implementação.

A revisão independente seguinte confirmou IAS-12-FINAL-001--005 como
resolvidos e identificou IAS-12-FINAL3-001--002. Esta v0.3.2-proposta
corrige somente essas duas lacunas: cobertura auditável do
cutover/retirada dos HMACs de abuso/idempotência exigida por 11 e matriz
inequívoca de obrigatoriedade dos metadados dos eventos adicionados nas
revisões finais. O 07 permanece inalterado.

## 1. Finalidade e limite

Este documento especializa a baseline aprovada do IAS para:

-   auditoria durável;
-   acesso operacional à auditoria;
-   consulta e exportação;
-   retenção e purga;
-   pseudonimização relacionada à auditoria;
-   reconciliação de `containment_evidence`;
-   logs estruturados;
-   métricas;
-   tracing;
-   sinais mínimos alertáveis.

O documento preserva a fronteira fundamental do IAS:

``` text
IAS
→ identidade, credenciais, autenticação, sessões, papéis,
  capacidades, reautenticação, segurança e auditoria genérica

Aplicação consumidora
→ domínio, propriedade de recursos, vínculos, estados
  e autorização contextual
```

Observabilidade e auditoria do IAS não constituem mecanismo para
registrar perfil completo, dados de domínio ou eventos de negócio da
aplicação consumidora.

Este documento não cria:

-   nova API pública;
-   novo papel;
-   nova capability;
-   novo `ServiceClient`;
-   novo mecanismo de credencial;
-   novo estado funcional;
-   nova infraestrutura obrigatória;
-   SIEM, webhook, e-mail, Slack, PagerDuty ou outro canal externo;
-   autorização de implementação.

Quando uma especialização aqui descrita exigir alteração de decisão
canônica, requisito consolidado, schema aprovado, contrato público,
estado, autorização, arquitetura ou segurança, o tópico correspondente
fica bloqueado até sincronização formal do documento competente.

------------------------------------------------------------------------

## 2. Hierarquia, fontes e classificação das definições

A precedência aplicável é:

1.  `00-decisoes-canônicas.md`;
2.  `01-requisitos-consolidados.md`;
3.  documento especializado pertinente;
4.  backlog;
5.  plano mestre;
6.  README;
7.  documento-base histórico.

Foram consideradas as baselines vigentes de 00--11 e a rodada revisada
do documento 12.

As definições deste documento são classificadas em três grupos:

### 2.1 Derivação

Detalhe obtido diretamente de decisões, requisitos, operações, entidades
ou contratos já aprovados. A derivação não cria escolha normativa nova.

### 2.2 Especialização normativa do documento 12

Escolha necessária para tornar operacional uma delegação já aprovada ao
documento 12, sem alterar a arquitetura, o schema, o contrato público ou
outra fonte superior.

Essas especializações são normativas nesta versão, aprovada por manifestação
humana expressa em 2026-09-28.

### 2.3 Parâmetro operacional/configurável

Valor dependente de ambiente, carga ou política operacional que não
possui um único valor universal dedutível da baseline. Deve permanecer
dentro dos limites aprovados e não pode relaxar invariantes de
segurança.

------------------------------------------------------------------------

## 3. Princípios gerais

1.  PostgreSQL permanece a fonte compartilhada autoritativa para
    auditoria obrigatória e `containment_evidence`.
2.  Logs, métricas e traces são sinais operacionais; não substituem
    evidência durável.
3.  `request_id` recebido ou gerado deve ser propagado para correlação.
4.  Nenhum mecanismo de observabilidade pode registrar senha, token
    completo, cookie, segredo, verifier, digest de credencial ou outro
    material proibido.
5.  Dados pessoais e identificadores devem ser minimizados.
6.  Cardinalidade de métricas e atributos de tracing deve ser
    controlada.
7.  Indisponibilidade de collector, dashboard ou backend externo de
    observabilidade não bloqueia a operação funcional quando a evidência
    obrigatória já foi duravelmente preservada no IAS.
8.  Acesso à auditoria é restrito e auditado.
9.  Auditoria não incorpora regras ou dados de domínio.
10. Nenhuma telemetria externa substitui a coordenação transacional
    obrigatória definida nos documentos superiores.

------------------------------------------------------------------------

# Parte I --- Auditoria

## 4. Modelo de `AuditEvent`

`AuditEvent` representa evidência durável de eventos relevantes de
autenticação, sessão, credencial, conta, autorização, administração,
configuração sensível, chaves e demais operações genericamente
pertencentes ao IAS.

A representação física permanece a definida em `07-esquema-do-banco.md`:

``` text
audit_events
```

O evento é append-only no nível da aplicação.

### 4.1 Envelope semântico obrigatório

Todo evento possui:

  ---------------------------------------------------------------------
  Campo                              Regra
  ---------------------------------- ----------------------------------
  `event_type`                       Tipo semântico fechado do evento.

  `result`                           Resultado fechado: `success`,
                                     `denied` ou `failure`.

  `occurred_at`                      Instante UTC do evento.

  `request_id`                       Correlação da requisição/operação.

  `actor_reference`                  Obrigatório quando houver ator
                                     conhecido e aplicável.

  `target_reference`                 Obrigatório quando houver alvo
                                     conhecido e aplicável.

  `session_reference`                Condicional quando houver sessão
                                     aplicável.

  `technical_origin`                 Origem técnica minimizada e
                                     allowlisted.

  `metadata`                         Metadados permitidos pelo contrato
                                     do `event_type`.
  ---------------------------------------------------------------------

Os pares `actor_kind`/`actor_reference` e
`target_kind`/`target_reference` obedecem ao schema físico aprovado.

Ausência legítima é representada como ausência/nulidade permitida pelo
contrato do evento. Não se inventam referências como `"unknown"`,
`"system"` ou UUID artificial apenas para satisfazer preenchimento.

------------------------------------------------------------------------

## 5. Catálogo fechado de `event_type`

A V1 usa catálogo fechado de eventos semânticos.

As famílias derivadas da baseline são:

  ---------------------------------------------------------------------
  Família                            Cobertura mínima
  ---------------------------------- ----------------------------------
  `authentication`                   tentativas e resultados de
                                     autenticação humana e de serviço
                                     pertencentes à V1

  `session`                          criação, renovação, logout,
                                     revogação, expiração quando houver
                                     efeito auditável e eventos de
                                     segurança de sessão

  `credential`                       criação/substituição/desativação e
                                     operações de credencial aprovadas

  `account`                          operações administrativas
                                     aprovadas sobre conta

  `authorization`                    alterações estruturais de
                                     papéis/capacidades e recusas
                                     relevantes quando exigidas pela
                                     baseline

  `administration`                   operações administrativas
                                     privilegiadas aprovadas

  `configuration`                    alterações sensíveis de
                                     configuração e operações de
                                     provisionamento que produzam
                                     efeito

  `key`                              operações aprovadas de ciclo de
                                     vida de chaves

  `security`                         abuso, bloqueios, replay,
                                     contenção e eventos genéricos de
                                     segurança aprovados

  `audit`                            consulta, exportação, purga e
                                     demais operações lógicas sobre
                                     evidência de auditoria

  `containment`                      reconciliação e acesso operacional
                                     a `containment_evidence`

  `operations`                       backup/restore, migrations e
                                     outras operações que a baseline já
                                     determine como auditáveis
  ---------------------------------------------------------------------

O **nome exato de cada `event_type` concreto** deverá ser mantido em
catálogo normativo fechado na versão aprovada deste documento. A
construção desse catálogo deve mapear exclusivamente operações
existentes em 02--11; não cria funcionalidades novas.

### 5.1 Regra de nomenclatura

A nomenclatura deve:

-   ser estável;
-   descrever o fato semântico;
-   não incorporar resultado ao nome quando `result` já expressa o
    desfecho;
-   não carregar IDs ou dados variáveis;
-   não depender do domínio da aplicação consumidora;
-   não ser configurável livremente pela aplicação.

------------------------------------------------------------------------

## 6. Taxonomia de resultado

Valores permitidos:

``` text
success
denied
failure
```

Semântica:

  ---------------------------------------------------------------------
  Resultado                          Semântica
  ---------------------------------- ----------------------------------
  `success`                          operação ou efeito concluído
                                     conforme esperado

  `denied`                           IAS recusou deliberadamente a
                                     operação por política,
                                     autorização, estado, limite ou
                                     controle de segurança

  `failure`                          operação não pôde ser concluída
                                     por falha técnica ou operacional
  ---------------------------------------------------------------------

Não fazem parte da V1:

``` text
partial
cancelled
unknown
```

Cada `event_type` deve declarar quais resultados são semanticamente
válidos.

------------------------------------------------------------------------

## 7. Contrato por evento

Cada `event_type` possui matriz própria:

``` text
required
conditional
not_applicable
```

A matriz abrange pelo menos:

-   ator;
-   alvo;
-   sessão;
-   `technical_origin`;
-   chaves permitidas de `metadata`;
-   resultados válidos.

Uma implementação não pode usar `metadata` para contornar campo
estrutural conhecido nem para armazenar conteúdo arbitrário.

------------------------------------------------------------------------

## 8. `metadata` e `technical_origin`

### 8.1 `metadata`

`metadata` segue allowlist específica por `event_type`.

É proibido:

-   aceitar chave não documentada;
-   armazenar payload completo por conveniência;
-   registrar dados de domínio;
-   registrar senha;
-   registrar token completo;
-   registrar cookie;
-   registrar segredo;
-   registrar verifier;
-   registrar digest de credencial;
-   registrar corpo sensível;
-   duplicar perfil de conta.

Cada chave deverá possuir:

``` text
nome
tipo
finalidade
obrigatoriedade
limite de tamanho
regra de minimização
```

### 8.2 `technical_origin`

`technical_origin` contém somente atributos técnicos necessários à
investigação e correlação.

A estrutura também é fechada e minimizada. Não é um recipiente livre
para headers, payloads ou contexto de aplicação.

### 8.3 Limites

Os limites concretos de tamanho de `metadata`, `technical_origin` e
campos textuais adicionais são **especializações normativas do documento
12**. Eles estão definidos e justificados nesta versão aprovada e não são
apresentados como números determinados pelos documentos superiores.

------------------------------------------------------------------------

## 9. Auditoria do acesso à auditoria

Consulta, exportação, purga e reconciliação de evidências são operações
auditáveis.

A unidade de auditoria é a **operação lógica iniciada pelo ator**, não
cada linha lida.

Paginação ou processamento em lotes não cria automaticamente um novo
evento por linha. O contrato da operação deve permitir correlacionar seu
início, resultado e escopo lógico.

### 9.1 Não recursão

A escrita interna do `AuditEvent` que registra o acesso à auditoria não
gera recursivamente novo evento apenas por escrever esse registro.

Uma consulta operacional posterior ao evento criado é novamente uma
operação auditável normal.

### 9.2 Leitura antes da entrega

Quando uma consulta é classificada como auditável pela baseline, os
dados somente podem ser entregues após a evidência obrigatória
correspondente ter sido preservada conforme as garantias transacionais
superiores.

------------------------------------------------------------------------

## 9.3 Catálogo normativo fechado de `event_type`

O catálogo abaixo deriva dos casos de uso e operações já aprovados.
Configuração não pode criar tipos adicionais.

  -------------------------------------------------------------------------------------------------------
  `event_type`                            Origem            Resultados   Ator       Alvo       Sessão
                                                            válidos                            
  --------------------------------------- ----------------- ------------ ---------- ---------- ----------
  `authentication.password`               AUTH-001          success,     cond.      cond.      cond.
                                                            denied,                            
                                                            failure                            

  `authentication.blocked`                AUTH-001/09       denied       cond.      cond.      n/a

  `authentication.block_recovered`        AUTH-001          success      cond.      cond.      n/a

  `authentication.service`                INT-004           success,     cond.      required   n/a
                                                            denied,                            
                                                            failure                            

  `session.refresh`                       AUTH-002          success,     cond.      cond.      required
                                                            denied,                            
                                                            failure                            

  `session.refresh_reuse`                 AUTH-002/09/10    denied       cond.      cond.      required

  `session.logout`                        AUTH-003          success,     required   required   required
                                                            failure                            

  `credential.password_change`            CRED-001          success,     required   required   required
                                                            denied,                            
                                                            failure                            

  `credential.replace`                    CRED-002          success,     required   required   cond.
                                                            denied,                            
                                                            failure                            

  `credential.disable`                    CRED-003          success,     required   required   cond.
                                                            denied,                            
                                                            failure                            

  `credential.mark_compromised`           CRED-003          success,     required   required   cond.
                                                            denied,                            
                                                            failure                            

  `account.create`                        ACCT-001          success,     required   cond.      required
                                                            denied,                            
                                                            failure                            

  `account.read`                          ACCT-002          success,     required   required   required
                                                            denied,                            
                                                            failure                            

  `account.disable`                       ACCT-004          success,     required   required   required
                                                            denied,                            
                                                            failure                            

  `session.read`                          SESS-001          success,     required   required   required
                                                            denied,                            
                                                            failure                            

  `session.revoke`                        SESS-002          success,     required   required   required
                                                            denied,                            
                                                            failure                            

  `session.revoke_all`                    SESS-003          success,     required   required   required
                                                            denied,                            
                                                            failure                            

  `role.create`                           AUTHZ-001         success,     required   cond.      required
                                                            denied,                            
                                                            failure                            

  `role.read`                             AUTHZ-001/009     success,     required   cond.      required
                                                            denied,                            
                                                            failure                            

  `role.deactivate`                       AUTHZ-001         success,     required   required   required
                                                            denied,                            
                                                            failure                            

  `role.update_description`               AUTHZ-007         success,     required   required   required
                                                            denied,                            
                                                            failure                            

  `capability.create`                     AUTHZ-002         success,     required   cond.      required
                                                            denied,                            
                                                            failure                            

  `capability.read`                       AUTHZ-002/010     success,     required   cond.      required
                                                            denied,                            
                                                            failure                            

  `capability.deactivate`                 AUTHZ-002         success,     required   required   required
                                                            denied,                            
                                                            failure                            

  `capability.update_description`         AUTHZ-008         success,     required   required   required
                                                            denied,                            
                                                            failure                            

  `account_role.assign`                   AUTHZ-005         success,     required   required   required
                                                            denied,                            
                                                            failure                            

  `account_role.remove`                   AUTHZ-006         success,     required   required   required
                                                            denied,                            
                                                            failure                            

  `role_capability.assign`                AUTHZ-003         success,     required   required   required
                                                            denied,                            
                                                            failure                            

  `role_capability.remove`                AUTHZ-004         success,     required   required   required
                                                            denied,                            
                                                            failure                            

  `key.generate`                          INT-001/OPS-005   success,     required   cond.      cond.
                                                            denied,                            
                                                            failure                            

  `key.activate`                          INT-001/OPS-005   success,     required   required   cond.
                                                            denied,                            
                                                            failure                            

  `key.replace`                           INT-001/OPS-005   success,     required   required   cond.
                                                            denied,                            
                                                            failure                            

  `key.retire`                            INT-001/OPS-005   success,     required   required   cond.
                                                            denied,                            
                                                            failure                            

  `key.hmac_cutover`                      11 §4.5/§17       success,     required   cond.      n/a
                                                            denied,                            
                                                            failure                            

  `administration.recovery`               DEC-061/11        success,     required   cond.      n/a
                                                            denied,                            
                                                            failure                            

  `service_credential.replace`            11 §4.5.4/§11     success,     required   required   n/a
                                                            denied,                            
                                                            failure                            

  `key.prepared_discard`                  OPS-005/11        success,     required   required   n/a
                                                            denied,                            
                                                            failure                            

  `configuration.change`                  OPS-001           success,     required   cond.      cond.
                                                            denied,                            
                                                            failure                            

  `migration.execute`                     OPS-002           success,     required   cond.      n/a
                                                            failure                            

  `bootstrap.execute`                     OPS-003           success,     required   cond.      n/a
                                                            denied,                            
                                                            failure                            

  `bootstrap.initial_admin_provision`     OPS-004           success,     required   cond.      n/a
                                                            denied,                            
                                                            failure                            

  `bootstrap.initial_grant`               OPS-010           success,     required   required   n/a
                                                            denied,                            
                                                            failure                            

  `rollout.admin_capabilities_activate`   OPS-011           success,     required   cond.      n/a
                                                            denied,                            
                                                            failure                            

  `backup.execute`                        OPS-008           success,     required   cond.      n/a
                                                            denied,                            
                                                            failure                            

  `backup.access`                         OPS-008           success,     required   required   n/a
                                                            denied,                            
                                                            failure                            

  `restore.execute`                       OPS-009           success,     required   cond.      n/a
                                                            denied,                            
                                                            failure                            

  `security.rate_limit_exceeded`          AUTH/09           denied       cond.      cond.      cond.

  `security.lockout`                      AUTH/09           denied       cond.      cond.      n/a

  `security.replay_detected`              AUTH-002/09/10    denied       cond.      cond.      required

  `security.containment`                  DEC-050/060       success,     cond.      cond.      cond.
                                                            failure                            

  `audit.query`                           12-Q05/Q06        success,     required   cond.      cond.
                                                            denied,                            
                                                            failure                            

  `audit.export`                          12-Q05/Q08        success,     required   cond.      cond.
                                                            denied,                            
                                                            failure                            

  `audit.purge`                           12-Q05/Q11        success,     required   cond.      n/a
                                                            denied,                            
                                                            failure                            

  `audit.pseudonymize`                    12-Q19            success,     required   cond.      cond.
                                                            denied,                            
                                                            failure                            

  `containment.query`                     12-Q05/Q13        success,     required   cond.      cond.
                                                            denied,                            
                                                            failure                            

  `containment.reconcile`                 12-Q13/Q14        success,     required   required   cond.
                                                            denied,                            
                                                            failure                            
  -------------------------------------------------------------------------------------------------------

JWKS/health ordinários, validação local no consumidor e decisões
exclusivamente de domínio não geram `AuditEvent` por requisição.

O evento `key.hmac_cutover` representa exclusivamente o cutover/retirada
operacional de material HMAC das finalidades `abuse_subject` e
`idempotency`, incluindo a obrigação de preservar o estado dependente
conforme 11 §4.5. Ele não representa `SigningKey`, autenticação de
serviço nem substituição de `ServiceCredential`. A finalidade HMAC de
`ServiceCredential` continua produzindo `service_credential.replace`,
pois sua rotação exige substituição explícita da credencial e não
recálculo do digest.

Os três eventos acrescentados pela revisão final anterior possuem
semântica fechada:

-   `administration.recovery` representa a operação excepcional de
    recovery administrativo de `IAS-DEC-061`/11 §13, nas duas
    modalidades aprovadas; não representa bootstrap, primeira concessão
    nem administração ordinária;
-   `service_credential.replace` representa a substituição/cutover de
    `ServiceCredential`, inclusive quando exigida pela rotação do HMAC
    dessa finalidade; não representa `authentication.service`;
-   `key.prepared_discard` representa abandono/remoção controlada de uma
    `SigningKey` ainda em `prepared`, sem ativação e sem retirar a chave
    ativa; não equivale a `key.retire`, que se aplica ao lifecycle
    posterior.

Para esses eventos, `actor_reference` identifica a autoridade
operacional conhecida conforme o mecanismo aprovado. O alvo é
obrigatório quando já existe e pode ser referenciado sem inventar
identidade: conta administrativa para a modalidade de recovery sobre
conta existente, `ServiceClient`/credencial corrente conforme o contrato
operacional de substituição e `SigningKey` preparada para descarte. Em
recovery que cria nova conta, o alvo pode ser ausente antes da criação e
deve ser registrado no sucesso quando a referência já existir. Nenhum
desses eventos exige `session_reference`.

### 9.4 Allowlist normativa de `metadata`

  ---------------------------------------------------------------------
  Classe                       Chaves permitidas
  ---------------------------- ----------------------------------------
  autenticação                 `auth_context`, `block_reason`,
                               `rate_limit_dimension`

  sessão                       `revocation_reason`, `scope`,
                               `family_action`, `replay_classification`

  credencial                   `credential_action`, `reason`,
                               `sessions_revoked`,
                               `service_credential_action`,
                               `rotation_context`

  conta                        `account_action`, `roles_changed_count`,
                               `sessions_revoked`

  autorização                  `role_reference`, `capability_key`,
                               `affected_accounts_count`,
                               `authorization_version_changed`

  chave                        `key_purpose`, `key_id_public`,
                               `rotation_action`,
                               `prepared_discard_reason_class`,
                               `hmac_purpose`, `hmac_action`,
                               `dependent_state_preserved`

  recovery                     `recovery_mode`,
                               `sessions_revoked_count`,
                               `authorization_version_changed`

  configuração                 `configuration_key`, `change_class`

  migration                    `migration_version`, `direction`

  bootstrap/rollout            `bootstrap_phase`, `catalog_version`,
                               `affected_accounts_count`

  backup/restore               `backup_reference`, `backup_version`,
                               `restore_mode`

  segurança                    `security_reason`,
                               `rate_limit_dimension`,
                               `window_seconds`, `containment_type`

  auditoria                    `filter_class`, `window_seconds`,
                               `record_count`, `export_format`,
                               `artifact_digest_sha256`

  reconciliação                `containment_type`, `correlation_id`,
                               `reconciliation_outcome`
  ---------------------------------------------------------------------

Para os eventos acrescentados nas revisões finais, a obrigatoriedade de
`metadata` é normativa e não fica para 13 decidir.

  ----------------------------------------------------------------------------------------------------------------------------------------------------------------
  `event_type`                   Chave                             `success`     `denied`         `failure`        Regra
  ------------------------------ --------------------------------- ------------- ---------------- ---------------- -----------------------------------------------
  `key.hmac_cutover`             `hmac_purpose`                    required      required         required         `abuse_subject | idempotency`

  `key.hmac_cutover`             `hmac_action`                     required      required         required         `cutover | retire`

  `key.hmac_cutover`             `dependent_state_preserved`       required      not_applicable   conditional      booleano; em `success` deve ser `true`; em
                                                                                                                   `failure`, presente quando a verificação foi
                                                                                                                   executada

  `administration.recovery`      `recovery_mode`                   required      required         required         `existing_account | new_account`

  `administration.recovery`      `sessions_revoked_count`          conditional   not_applicable   not_applicable   inteiro não negativo; obrigatório no `success`
                                                                                                                   quando a modalidade/estado anterior puder
                                                                                                                   possuir sessões administrativas a revogar

  `administration.recovery`      `authorization_version_changed`   required      not_applicable   not_applicable   booleano; registra se o `success` alterou
                                                                                                                   `authorization_version`

  `service_credential.replace`   `service_credential_action`       required      required         required         valor único `replace`

  `service_credential.replace`   `rotation_context`                required      required         required         `ordinary | service_credential_hmac_rotation`

  `key.prepared_discard`         `prepared_discard_reason_class`   required      required         required         classificação operacional fechada; sem texto
                                                                                                                   livre, segredo, material privado ou motivo de
                                                                                                                   domínio
  ----------------------------------------------------------------------------------------------------------------------------------------------------------------

Regras adicionais:

-   `dependent_state_preserved=false` não admite `success`; se a
    preservação exigida não puder ser demonstrada, o cutover/retirada
    não é confirmado;
-   `sessions_revoked_count` não identifica sessões individualmente;
-   `authorization_version_changed` apenas registra efeito permitido
    pelo recovery; não autoriza alteração por conveniência;
-   chaves `not_applicable` devem estar ausentes;
-   chaves `conditional` devem estar presentes exatamente quando sua
    condição declarada se verificar;
-   não usar `unknown`, `system`, identificador sintético ou texto livre
    para preencher ausência.

As chaves herdam os limites globais de tamanho e minimização abaixo.

Limites normativos:

-   `metadata`: máximo **4 KiB** serializado;
-   `technical_origin`: máximo **1 KiB** serializado;
-   string livre permitida: máximo **256 bytes UTF-8**, salvo limite
    físico menor;
-   arrays e objetos aninhados em `metadata`: proibidos na V1;
-   chave desconhecida: rejeitada;
-   `technical_origin`: somente `source_class`, `network_class`,
    `component`, `protocol`, com vocabulários fechados;
-   IP bruto, User-Agent completo, headers arbitrários e payloads são
    proibidos.

# Parte II --- Acesso, consulta e exportação

## 10. Autoridade operacional

O acesso operacional à auditoria é mediado pelo IAS.

Deve existir autoridade explicitamente reconhecida pelo mecanismo
operacional aprovado, aplicando:

-   menor privilégio;
-   separação entre consulta, exportação, purga e reconciliação quando
    aplicável;
-   auditoria obrigatória;
-   minimização de dados.

Esta seção define **fronteira de autoridade**, não sua representação
física ou pública.

Não se pode inferir daqui:

-   novo papel humano;
-   nova capability;
-   novo `ServiceClient`;
-   nova credencial;
-   nova rota HTTP;
-   nova API administrativa.

Se qualquer desses elementos se mostrar necessário, o tópico deve
retornar ao documento competente antes de implementação.

A role operacional de PostgreSQL prevista para manutenção não constitui
autorização genérica para operadores humanos executarem consultas
arbitrárias.

------------------------------------------------------------------------

## 11. Modelo de consulta

A consulta utiliza filtros fechados e documentados.

Filtros elegíveis, conforme aplicabilidade do evento:

-   intervalo temporal;
-   `event_type`;
-   `result`;
-   `actor_reference`;
-   `target_reference`;
-   `session_reference`;
-   `request_id`;
-   identificadores técnicos explicitamente autorizados.

É proibido:

-   SQL fornecido pelo operador;
-   expressão arbitrária;
-   filtro livre sobre `metadata`;
-   full-text search genérico sobre conteúdo auditado;
-   parâmetro desconhecido tratado silenciosamente.

Parâmetro ou filtro não reconhecido é rejeitado; não é ignorado,
convertido em filtro livre nem aplicado sobre `metadata`.

### 11.1 Ordenação, cursor e paginação

A especialização normativa da V1 é:

``` text
ORDER BY occurred_at DESC, id DESC

cursor
→ token opaco que representa exclusivamente o par (occurred_at, id)
  da última linha entregue

continuidade
→ WHERE (occurred_at, id) < (:occurred_at, :id)

OFFSET
→ proibido como mecanismo de continuidade
```

O cursor não concede autoridade, não transporta filtro arbitrário e deve
ser validado contra a mesma seleção lógica da operação. Um cursor
inválido, malformado ou incompatível com os filtros da operação é
rejeitado.

Registros inseridos concorrentemente após o início da paginação podem
aparecer em uma consulta lógica posterior, mas não deslocam
retroativamente o cursor já emitido. Registros com a mesma marca
temporal permanecem totalmente ordenados por `id`.

### 11.2 Limites normativos da consulta interativa

Os valores abaixo são **especializações normativas do documento 12**,
não valores derivados inevitavelmente de 00--11:

``` text
page size padrão
→ 100 registros

page size máximo
→ 500 registros

janela temporal máxima por consulta interativa
→ 31 dias

volume máximo por operação lógica interativa
→ 10.000 registros entregues
```

A janela temporal deve ser informada de forma inequívoca. A
implementação pode adotar página menor ou interromper antes do máximo
quando necessário à segurança/capacidade, mas não pode ampliar
silenciosamente esses limites.

Ao exceder qualquer limite:

-   a consulta não é convertida em operação irrestrita;
-   o IAS rejeita a solicitação ou encerra a operação no limite
    documentado, deixando explícito que o conjunto não foi integralmente
    entregue;
-   volume maior deve usar a operação privilegiada de exportação,
    sujeita ao contrato de §12.

Os limites classificam-se como controles de segurança e capacidade.
Ajustes futuros acima dos máximos requerem evolução documental; valores
efetivos abaixo dos máximos podem ser parâmetros operacionais quando não
alterarem a semântica do contrato.

------------------------------------------------------------------------

## 12. Exportação

Exportação é operação privilegiada distinta da consulta interativa.

Ela:

-   usa o mesmo modelo fechado de seleção;
-   aplica minimização;
-   é auditada;
-   respeita limites de volume;
-   não reconstrói dados que o IAS deliberadamente não registra;
-   não inclui segredos ou material proibido;
-   não inclui dados de domínio.

A V1 não inclui pipeline externo automático.

### 12.1 Contrato normativo do artefato

A especialização normativa da V1 é:

``` text
formato
→ JSON Lines (JSONL)

encoding
→ UTF-8

timestamp
→ UTC em representação inequívoca compatível com RFC 3339

ordenação
→ occurred_at DESC, id DESC

integridade
→ SHA-256 calculado sobre os bytes exatos do artefato final

artifact_digest_sha256
→ digest hexadecimal minúsculo de 64 caracteres do artefato final completo
```

Cada linha representa um registro exportável já minimizado segundo o
contrato do `event_type`. Não há envelope que permita chaves arbitrárias
fora do catálogo aprovado.

### 12.2 Limites, batching e volume

A exportação processa registros em lotes internos de no máximo **500**
registros, usando a mesma continuidade por `(occurred_at, id)` de §11.1.

Uma operação de exportação V1 pode conter no máximo **100.000
registros** ou **256 MiB** de artefato final, prevalecendo o primeiro
limite atingido. Esses valores são especializações normativas do
documento 12.

Se a seleção exceder um desses limites, o IAS não apresenta o artefato
parcial como completo. A operação termina como não concluída para aquele
escopo e deve exigir divisão explícita do intervalo/filtros em operações
independentes. A V1 não cria multipart externo, bucket, fila ou pipeline
para contornar o limite.

### 12.3 Falha parcial e atomicidade lógica

Falha antes da conclusão do artefato invalida o resultado temporário. O
digest somente é considerado válido depois que o artefato final completo
foi fechado.

Não existe semântica de sucesso parcial. Se algum lote falhar:

-   o artefato temporário não é promovido como exportação completa;
-   o resultado lógico é `failure`;
-   retry posterior reinicia ou retoma apenas por mecanismo interno que
    preserve exatamente filtros, ordenação, minimização e digest final,
    sem duplicar nem omitir linhas.

A implementação não precisa manter um estado persistente novo para
retry.

### 12.4 Proteção e ciclo de vida do artefato temporário

Enquanto estiver sob responsabilidade do IAS, o artefato temporário:

-   recebe acesso restrito à autoridade de exportação;
-   não é gravado em diretório ou localização pública;
-   não pode conter segredo/material proibido;
-   é removido após entrega confirmada ou após falha/cancelamento;
-   possui vida máxima de **24 horas**; esse prazo é limite de limpeza,
    não autorização para retenção adicional da auditoria;
-   não se torna nova fonte autoritativa de auditoria.

A especificação não cria endpoint de download, bucket, e-mail, SIEM,
webhook, fila, broker ou integração externa.

### 12.5 Auditoria, retenção e pseudonimização

A operação lógica de exportação gera `audit.export` conforme §9.3.

A seleção observa o estado persistido no momento em que cada página/lote
é lido. Se uma referência já estiver pseudonimizada, somente o
pseudônimo persistido pode ser exportado; a exportação não mantém
mapping nem tenta reconstruir a identidade original.

Retenção e purge continuam governando a elegibilidade dos registros no
PostgreSQL. O artefato temporário não prolonga a retenção da origem nem
impede purge futuro após a operação concluída.

------------------------------------------------------------------------

# Parte III --- Retenção, privacidade e purga

## 13. Política geral de retenção

Defaults superiores preservados:

``` text
auditoria de segurança = 365 dias
logs operacionais      = 30 dias
métricas agregadas     = 90 dias
```

Os defaults não são reabertos por este documento.

Cada categoria configurável deverá possuir:

``` text
minimum
default
maximum
```

Os valores de `minimum` e `maximum` que não estejam definidos nas fontes
superiores são **especializações normativas fundamentadas deste
documento**, e não valores inevitavelmente derivados.

Configuração fora da faixa aprovada é inválida.

------------------------------------------------------------------------

## 14. Categorias semânticas de retenção

  ------------------------------------------------------------------------------------------------------------
  Categoria                     Clock                Minimum    Default     Maximum Elegibilidade / exceções
  ----------------------------- ----------------- ---------- ---------- ----------- --------------------------
  `security_audit`              `occurred_at`          365 d      365 d       730 d prazo; pseudonimização
                                                                                    pode ocorrer antes por
                                                                                    exclusão/anonimização

  `operational_log`             timestamp                7 d       30 d        90 d não é evidência
                                                                                    autoritativa

  `aggregated_metric`           fechamento do           30 d       90 d       365 d labels pessoais continuam
                                ponto                                               proibidos

  `containment_evidence`        `reconciled_at`          n/a      365 d       730 d `pending` nunca é elegível
                                após                enquanto                        
                                reconciliação        pending                        

  `closed_session_state`        fechamento              30 d       30 d        30 d preservar enquanto puder
                                efetivo                                             produzir efeitos

  `consumed_refresh_evidence`   fechamento              30 d       30 d        30 d preservar replay detection
                                efetivo da                                          enquanto renovável
                                família                                             

  `idempotency_state`           `expires_at`             TTL        TTL         TTL somente após expiração e
                                                    aprovado   aprovado    aprovado ausência de
                                                                                    dependência/concorrência

  `abuse_protection_state`      ocorrência na          maior  janela ap   licável + r prazo que preserve
                                janela                janela       ária        meno gralmente todas as
                                                       ainda  margem op   eracional decisões a dependentes
                                                    necess à   aprovada   inte aind 
                                                     decisão                        
  ------------------------------------------------------------------------------------------------------------

### 14.1 Origem das faixas

`365/30/90` permanecem defaults superiores. Os pisos/tetos adicionais
acima são **especializações normativas aprovadas nesta versão**. Sua
finalidade é impedir redução da auditoria de segurança abaixo do default
aprovado e limitar retenção operacional desnecessária.

A aprovação desta versão aprovou essas faixas. Mudanças posteriores
exigem evolução documental/configuracional.

### 14.2 Independência

Estado operacional, auditoria, logs e métricas possuem retenções
independentes. A expiração de uma categoria não antecipa a de outra.

## 15. Purga

A purga é:

-   incremental;
-   determinística;
-   limitada em lotes;
-   concorrência-segura;
-   idempotente/retomável;
-   auditada;
-   executada sob menor privilégio;
-   específica por categoria.

Fluxo lógico:

``` text
identificar candidatos
→ confirmar elegibilidade
→ selecionar lote limitado
→ adquirir coordenação necessária
→ revalidar invariantes e tempo
→ remover somente elegíveis
→ registrar resultado
→ continuar de forma retomável
```

Expiração temporal não substitui revalidação de invariantes quando a
categoria possui dependências adicionais.

Falha não relaxa a elegibilidade nem autoriza remoção parcial insegura.

### 15.1 Backlog

Backlog de purga deve ser observável.

Tamanho de lote, frequência e scheduling são parâmetros
operacionais/configuráveis enquanto não alterarem invariantes,
capacidade ou segurança.

------------------------------------------------------------------------

## 16. Pseudonimização

Após exclusão ou anonimização, quando a correlação histórica continuar
necessária para finalidade legítima de segurança/auditoria, a evidência
preservada deve deixar de manter referência diretamente identificável e
conservar correlação pseudonimizada.

A Q19 especializa o mecanismo físico como **atualização operacional
excepcional e controlada das referências identificáveis no próprio
`audit_events`**.

A distinção normativa é:

``` text
operações normais do IAS
→ INSERT + SELECT restrito
→ UPDATE proibido
→ DELETE proibido

manutenção operacional autorizada
→ conforme política específica

pseudonimização
→ UPDATE excepcional e controlado
→ somente sobre referências identificáveis autorizadas
→ somente para cumprir a política de exclusão/anonimização
```

A exceção não transforma `AuditEvent` em registro genericamente editável
e não relaxa a política append-only das operações normais.

### 16.1 Gatilho e autoridade

O gatilho é a execução aprovada do processo de exclusão ou anonimização
de uma identidade quando:

1.  a referência diretamente identificável não pode permanecer; e
2.  a correlação histórica ainda é necessária para segurança/auditoria
    dentro da retenção aplicável.

A operação é executada por autoridade operacional separada do runtime
normal, com menor privilégio e permissão limitada às colunas elegíveis.
Não se infere novo papel humano, capability, `ServiceClient`, endpoint
ou API administrativa.

A role normal do IAS continua sem `UPDATE` ou `DELETE` em
`audit_events`.

### 16.2 Campos elegíveis e campos imutáveis

Podem ser atualizados exclusivamente na V1:

-   `actor_reference`, quando referenciar diretamente a identidade
    abrangida;
-   `target_reference`, quando referenciar diretamente a identidade
    abrangida.

`session_reference` não integra o escopo autorizado de pseudonimização
da V1. O fato de a coluna aceitar `uuid` não demonstra que um pseudônimo
derivado preservaria a semântica de referência à sessão. Qualquer
tratamento futuro desse campo exige demonstração documental específica
de necessidade, semântica e compatibilidade antes de ampliar o grant.

Não são alterados pela pseudonimização:

-   `id`;
-   `event_type`;
-   `result`;
-   `occurred_at`;
-   `actor_kind`;
-   `target_kind`;
-   `technical_origin`;
-   `request_id`;
-   `correlation_id`;
-   `metadata`.

`actor_kind` e `target_kind` preservam a classe semântica histórica. A
operação não pode usar `metadata` para guardar a referência original,
mapping ou material auxiliar reversível.

Um campo `*_reference` não se torna elegível apenas por seu nome. A
atualização depende de ele efetivamente constituir referência
identificável abrangida pela exclusão/anonimização.

### 16.3 Propriedades obrigatórias do pseudônimo

O pseudônimo deve ser:

-   determinístico para a mesma referência e mesma instância IAS;
-   isolado entre instâncias IAS;
-   não reversível a partir da própria auditoria;
-   distinto de e-mail, nome, UUID original ou outro identificador
    original;
-   compatível com o tipo físico `text` de `actor_reference` e
    `target_reference`;
-   estável pelo período em que a correlação histórica for necessária.

Na V1, a representação persistida usa o envelope textual normativo:

``` text
urn:ias:psn:v1:<valor-derivado>
```

O prefixo `urn:ias:psn:v1:` é namespace reservado exclusivamente para
referências já pseudonimizadas pelo IAS e não pode ser usado para
serializar referência original identificável. `<valor-derivado>` é opaco
para auditoria e consultas; sua sintaxe concreta deve ser validável sem
revelar segredo ou identificador original.

A derivação criptográfica concreta não é fixada por esta versão.
Qualquer implementação deve usar mecanismo criptograficamente adequado e
segredo operacional protegido fora de `audit_events`. O envelope
`urn:ias:psn:v1:` não identifica nem substitui a escolha do algoritmo
criptográfico.

É proibido armazenar no evento:

-   chave criptográfica;
-   salt secreto;
-   pepper;
-   identificador original;
-   mapping reversível;
-   segredo operacional.

#### 16.3.1 Lifecycle do material de derivação

As propriedades de determinismo e estabilidade são normativas e
prevalecem sobre conveniência operacional. Enquanto existir evidência
diretamente identificável que ainda possa precisar ser pseudonimizada,
ou enquanto a correlação histórica aprovada depender da capacidade de
produzir o mesmo pseudônimo para a mesma referência, o material de
derivação necessário deve:

-   permanecer protegido, íntegro, disponível e recuperável pelo
    mecanismo de segredos aprovado para a instância;
-   permanecer isolado por instância e finalidade;
-   ser incluído na recuperação coerente da instância quando sua
    ausência quebraria a estabilidade exigida;
-   não ser substituído, rotacionado ou descartado de forma que a mesma
    referência passe a produzir pseudônimo diferente durante a janela de
    dependência;
-   não ser recuperado de `audit_events`, logs, métricas, traces ou
    artefatos exportados.

Rotação ou substituição somente é admissível quando for demonstrado,
antes da efetivação, que a propriedade:

``` text
mesma referência + mesma instância
→ mesmo pseudônimo normativo
```

permanece verdadeira para todo o conjunto ainda dependente. Se essa
prova não for possível, a troca não pode ser efetivada enquanto a
dependência existir.

Perda, comprometimento, indisponibilidade ou inventário ambíguo do
material necessário não autorizam gerar novo domínio de pseudônimos. A
pseudonimização afetada falha fechada e a operação dependente não pode
declarar correlação preservada.

Restore deve reconciliar o material de derivação com a identidade da
instância e com o conjunto de evidências restaurado antes de executar
nova pseudonimização. Restore que traga material incompatível ou deixe
dúvida sobre qual domínio de derivação produziu os pseudônimos
existentes mantém a operação bloqueada até reconciliação segura; não se
reescrevem pseudônimos já persistidos por inferência.

Este documento fecha as propriedades normativas do lifecycle, mas **não
cria campo novo no schema de configuração de 11**. A representação da
referência ao material em manifesto/procedimento operacional e sua
custódia concreta devem usar ou sincronizar formalmente o mecanismo de
provisionamento de segredos de 11 antes da implementação. Essa
sincronização não pode introduzir segredo em `audit_events` nem
transformar memória local em fonte durável.

### 16.4 Idempotência e registros já pseudonimizados

O processamento é idempotente. Antes de atualizar uma linha, o processo
deve distinguir referência original elegível de referência já
pseudonimizada.

Executar novamente a mesma operação sobre o mesmo conjunto:

-   não produz pseudônimo diferente;
-   não altera novamente campo já pseudonimizado;
-   não cria cadeia de pseudônimos;
-   não altera o significado histórico do evento.

Uma referência já pseudonimizada é reconhecida exclusivamente pelo
namespace reservado `urn:ias:psn:v1:` definido em §16.3. O processo não
precisa consultar mapping reversível, memória local ou tentar inferir
criptograficamente se um valor já foi processado.

Valores originais identificáveis não podem ser persistidos nesse
namespace. Se uma fonte externa puder produzir literalmente esse
prefixo, a serialização da referência original deve preservar distinção
inequívoca antes da gravação em auditoria; não é permitido tratar
ambiguidade como pseudonimização concluída. Se essa propriedade não
puder ser satisfeita com o schema vigente, a implementação fica
bloqueada até evolução documental; não pode inventar coluna auxiliar
silenciosamente.

### 16.5 Atomicidade, concorrência, restart e múltiplas réplicas

Cada lote de pseudonimização deve executar em transação PostgreSQL
limitada e revalidar a elegibilidade das linhas sob coordenação adequada
antes do `UPDATE`.

A seleção de lotes é determinística, usando `occurred_at` e `id` como
ordem de continuidade. Concorrência entre workers/réplicas deve garantir
que a mesma linha não receba derivações conflitantes.

Falha ou restart não relaxa critérios. O processo pode ser retomado a
partir do estado persistido dos próprios registros, preservando
idempotência; não depende de memória local de uma réplica para decidir
se uma linha já foi processada.

A operação não exige nova tabela de coordenação. Qualquer mecanismo de
lock adotado deve usar capacidades já aprovadas do PostgreSQL sem
ampliar schema silenciosamente.

### 16.6 Auditoria da própria pseudonimização

Cada operação lógica de pseudonimização gera `audit.pseudonymize`.

Para evitar recursão e reintrodução da identidade:

-   o evento da operação registra somente escopo minimizado, resultado,
    `request_id`, correlação e contagens permitidas;
-   não registra a referência original nem mapping original→pseudônimo;
-   a escrita do próprio evento de auditoria não gera novo evento
    recursivo;
-   o evento de pseudonimização também fica sujeito às mesmas regras de
    retenção e, se contiver referência elegível, ao mesmo contrato de
    pseudonimização.

### 16.7 Falha

Se um lote falhar antes do commit, nenhuma linha daquele lote é
considerada pseudonimizada. Retry posterior reavalia o estado atual.

Commit ambíguo exige verificação persistida antes de retry, de modo a
evitar dupla transformação. Falha de derivação, segredo indisponível,
material incompatível após rotação/restore ou condição que impeça provar
a representação correta faz o lote falhar fechado; não autoriza gerar
pseudônimo sob novo domínio, manter parcialmente referências antigas e
declarar sucesso, nem recalcular pseudônimos já persistidos por
inferência.

### 16.8 Retenção, purge, exportação e consultas históricas

Pseudonimização e retenção são independentes:

-   pseudonimizar não reinicia `occurred_at` nem estende retenção;
-   expirar retenção não é substituído por pseudonimização;
-   purge continua removendo apenas registros elegíveis segundo
    §§14--15;
-   registro ainda necessário à investigação pode ser pseudonimizado
    antes do fim de sua retenção.

Consulta e exportação retornam somente o valor atualmente persistido.
Depois da pseudonimização, não existe contrato para recuperar a
identidade original a partir do IAS.

Filtros por `actor_reference` e `target_reference` usam o valor
persistido. Uma operação que precise correlacionar eventos
pseudonimizados deve usar o pseudônimo determinístico correspondente,
sob a autoridade operacional apropriada; a API/consulta não oferece
serviço de reversão.

`session_reference` continua sendo consultada como referência de sessão
original conforme sua política própria e não participa da
pseudonimização da V1.

### 16.9 Compatibilidade com 07

A Q19 foi analisada contra o schema vigente de 07.

Resultado:

``` text
Caso B
→ exige sincronização normativa em 07
→ não exige mudança física do schema
```

As colunas elegíveis já existem e são atualizáveis pelo PostgreSQL. A
mudança necessária é limitar explicitamente uma autoridade operacional
de pseudonimização a `UPDATE` nessas referências, mantendo a role normal
sem `UPDATE/DELETE`.

Nenhuma nova tabela, coluna, constraint, trigger, índice ou migration é
autorizada por Q19. Índices adicionais para ator/alvo dependem de
medição futura de planos/capacidade e não são condição de correção da
pseudonimização. `session_reference` permanece fora do grant de
pseudonimização da V1.

------------------------------------------------------------------------

# Parte IV --- `containment_evidence`

## 17. Finalidade

`containment_evidence` é evidência especial para o caminho de
contingência de contenção obrigatória de segurança definido nas fontes
superiores.

Não substitui o fluxo normal de `audit_events`.

O schema vigente mantém:

``` text
reconciliation_state = pending | reconciled
reconciled_at
audit_event_id
```

------------------------------------------------------------------------

## 18. Reconciliação

A reconciliação é:

-   aditiva;
-   rastreável;
-   idempotente;
-   retomável;
-   auditada;
-   executada sob autoridade operacional apropriada.

Ela:

1.  lê a evidência original;
2.  produz o `AuditEvent` normal necessário;
3.  preserva o instante do incidente original;
4.  registra separadamente o instante da reconciliação;
5.  correlaciona evidência e evento;
6.  atualiza o marcador/referência de reconciliação conforme 07;
7.  não reexecuta a contenção de segurança original.

A evidência original não é reescrita para fingir que sempre pertenceu ao
caminho normal.

------------------------------------------------------------------------

## 19. Retry e falha de reconciliação

A máquina persistida permanece estritamente:

``` text
pending
reconciled
```

A expressão "estado operacional" não autoriza:

``` text
retrying
failed
dead
```

nem novas colunas como `retry_count`, `next_retry_at` ou `last_error`.

Tentativas, falhas e backoff pertencem ao protocolo operacional e à
telemetria enquanto não houver decisão/schema adicional.

Regras:

-   retry idempotente;
-   espera/backoff controlado;
-   sem loop agressivo;
-   falha persistente observável;
-   reinício seguro;
-   nenhuma repetição da contenção original;
-   nenhuma perda da evidência por falha de reconciliação;
-   evidência `pending` de reconciliação obrigatória não é elegível para
    purga.

Se a operação futura exigir estado persistido adicional para retry, o
tópico retorna formalmente a 07.

------------------------------------------------------------------------

# Parte V --- Logs estruturados

## 20. Contrato de log

Logs operacionais são JSON estruturado.

Envelope mínimo:

  ---------------------------------------------------------------------
  Campo                              Semântica
  ---------------------------------- ----------------------------------
  `timestamp`                        instante UTC

  `level`                            severidade

  `component`                        componente IAS de baixa
                                     cardinalidade

  `operation`                        operação técnica estável

  `request_id`                       correlação quando houver
                                     requisição/operação
                                     correlacionável

  `outcome`                          resultado técnico operacional

  `context`                          campos técnicos allowlisted
  ---------------------------------------------------------------------

### 20.1 Severidade e `context`

Severidades normativas:

``` text
debug | info | warn | error
```

`debug` não autoriza conteúdo adicional e deve poder ser desabilitado em
produção.

`context` é mapa raso de escalares, máximo **2 KiB** serializado. Chaves
permitidas:

``` text
http_method
route_template
status_class
duration_ms
db_operation
db_outcome
rate_limit_class
retry_class
trace_sampled
worker_operation
```

URL completa com query string, body, headers arbitrários, e-mail, IDs de
conta/sessão/token, IP bruto e dados de domínio são proibidos em
`context`.

### 20.2 Proibições

Logs não contêm:

-   senha;
-   verifier;
-   pepper;
-   refresh token completo;
-   digest de refresh como observabilidade;
-   `client_secret`;
-   digest de credencial de serviço;
-   chave HMAC;
-   chave privada de assinatura;
-   access token completo;
-   service token completo;
-   cookie completo;
-   prova CSRF em texto claro;
-   corpo completo quando sensível;
-   dados de domínio;
-   stack trace ou SQL exposto a consumidores por meio de erro público.

### 20.3 Identificadores

Logs devem preferir `request_id` e contexto técnico minimizado a
identificadores pessoais.

`AuditEvent` é a fonte apropriada para ator/alvo quando a finalidade é
evidência de segurança.

------------------------------------------------------------------------

# Parte VI --- Métricas

## 21. Catálogo mínimo

A V1 deve expor métricas suficientes para:

-   latência;
-   volume;
-   erros;
-   autenticação;
-   renovação;
-   rate limiting;
-   pool PostgreSQL;
-   sinais operacionais necessários às condições alertáveis deste
    documento.

Famílias normativas:

  ---------------------------------------------------------------------
  Família                            Exemplos de fenômenos medidos
  ---------------------------------- ----------------------------------
  HTTP/operação                      volume, duração, classes de
                                     resultado

  autenticação                       tentativas, sucesso, recusa, falha

  renovação                          tentativas, sucesso, recusas de
                                     segurança/replay, falha

  rate limiting                      decisões, excessos e bloqueios
                                     relevantes

  PostgreSQL                         utilização do pool,
                                     espera/aquisição, falhas

  reconciliação                      evidências pendentes e falhas
                                     operacionais

  purga                              backlog, execução e falhas

  operações críticas                 falhas de operações
                                     administrativas/de segurança
                                     aprovadas
  ---------------------------------------------------------------------

Para as métricas do catálogo normativo mínimo de §21.0.1, **nome, tipo e
unidade são contratos fixados por este documento**. Métricas internas
adicionais podem permanecer detalhe de implementação, desde que não
alterem o catálogo normativo, não criem contrato público por inferência
e respeitem as regras de cardinalidade e minimização.

### 21.0.1 Catálogo normativo mínimo

  -------------------------------------------------------------------------------------------
  Métrica                                   Tipo        Unidade       Labels permitidos
  ----------------------------------------- ----------- ------------- -----------------------
  `ias_requests_total`                      counter     requests      `operation`, `result`,
                                                                      `status_class`

  `ias_request_duration_seconds`            histogram   seconds       `operation`, `result`

  `ias_auth_attempts_total`                 counter     attempts      `auth_context`,
                                                                      `result`

  `ias_refresh_attempts_total`              counter     attempts      `result`,
                                                                      `replay_class`

  `ias_rate_limit_decisions_total`          counter     decisions     `rate_limit_class`,
                                                                      `result`

  `ias_db_pool_in_use`                      gauge       connections   nenhum

  `ias_db_pool_wait_seconds`                histogram   seconds       nenhum

  `ias_db_operation_failures_total`         counter     failures      `db_operation`

  `ias_containment_pending`                 gauge       records       `containment_type`

  `ias_containment_reconciliation_total`    counter     attempts      `result`,
                                                                      `containment_type`

  `ias_purge_backlog`                       gauge       records       `retention_category`

  `ias_purge_runs_total`                    counter     runs          `retention_category`,
                                                                      `result`

  `ias_critical_operation_failures_total`   counter     failures      `operation`
  -------------------------------------------------------------------------------------------

Todos os valores de label pertencem a vocabulários fechados.

### 21.1 Labels

Labels devem ser de baixa cardinalidade e possuir finalidade explícita.

Podem ser usados, quando necessários:

-   `operation`;
-   `result`;
-   `method`;
-   `status_class`;
-   `component`.

`replica`, `pod`, `container`, identificador de processo ou
identificador efêmero de instância **não** fazem parte dos labels
normativos mínimos da V1. Se uma métrica interna precisar desse
detalhamento, ele permanece fora do contrato estável e deve demonstrar
cardinalidade finita e limitada antes do uso.

São proibidos como labels normativos:

-   `user_id`;
-   e-mail;
-   `session_id`;
-   `request_id`;
-   identificador de token;
-   IP individual;
-   `actor_reference`;
-   `target_reference`.

`request_id` pertence a logs/traces, não a labels de métricas.

### 21.2 Extensões internas

Métricas adicionais podem existir se:

-   obedecerem às mesmas regras de segurança;
-   não introduzirem dados de domínio;
-   não criarem dependência funcional;
-   não forem tratadas automaticamente como contrato estável da V1.

------------------------------------------------------------------------

# Parte VII --- Tracing

## 22. Catálogo mínimo normativo de tracing da V1

Devem ser instrumentáveis as operações essenciais já pertencentes à V1,
incluindo conforme aplicabilidade:

-   autenticação;
-   renovação;
-   logout/revogação;
-   validação/autorização relevante;
-   operações administrativas críticas;
-   operações críticas de credenciais;
-   operações de chaves;
-   reconciliação;
-   purga.

A lista acima é o **catálogo mínimo normativo de tracing da V1**.
Extensões internas controladas podem existir se não se tornarem
automaticamente contrato público, não alterarem segurança, não incluírem
dados proibidos e não criarem dependência funcional de collector.

### 22.1 Conteúdo do span

Spans podem conter:

-   nome estável da operação;
-   duração;
-   resultado técnico;
-   correlação permitida;
-   atributos técnicos de baixa cardinalidade.

Não podem conter conteúdo proibido pelos controles de segurança deste
documento.

Tracing não é segunda auditoria.

------------------------------------------------------------------------

## 23. Sampling

Sampling deve ser:

-   explícito;
-   controlado;
-   previsível;
-   configurável dentro da política operacional.

Operações críticas e erros podem receber tratamento mais conservador que
operações comuns.

Sampling nunca afeta:

-   `AuditEvent`;
-   `containment_evidence`;
-   decisão de segurança;
-   execução funcional;
-   métricas normativas.

A taxa concreta de sampling é parâmetro operacional, não valor universal
desta baseline, salvo futura decisão fundamentada.

------------------------------------------------------------------------

# Parte VIII --- Sinais alertáveis

## 24. Catálogo normativo mínimo de condições detectáveis

O conjunto abaixo é o mínimo obrigatório da V1; extensões internas não
se tornam automaticamente contrato estável:

  ---------------------------------------------------------------------
  Condição                           Fonte principal
  ---------------------------------- ----------------------------------
  readiness/availability degradada   health + métricas/logs

  crescimento anormal de erros       métricas + logs

  falha/degradação PostgreSQL ou     métricas + logs
  pool                               

  falhas de autenticação e abuso     métricas + auditoria/logs
                                     minimizados

  rate limiting/bloqueios relevantes métricas + auditoria

  falhas de renovação                métricas + logs/auditoria conforme
                                     evento

  replay/contenção relevante         auditoria + métricas/logs
                                     permitidos

  `containment_evidence` pendente de métricas
  forma relevante                    

  falha persistente de reconciliação métricas + logs

  backlog/falha de purga             métricas + logs

  falha em operação crítica          auditoria + métricas/logs
  administrativa/de segurança        

  problema operacional em            sinais correspondentes da operação
  rotação/chave/credencial já        
  aprovada                           
  ---------------------------------------------------------------------

### 24.1 Responsabilidade

``` text
IAS
→ produz sinais suficientes e semanticamente estáveis

infraestrutura / operador
→ observa
→ define thresholds ambientais permitidos
→ gera alertas
→ escolhe canais
→ envia notificações
```

### 24.2 Thresholds

Condições booleanas diretamente deriváveis podem ser normativas, por
exemplo readiness negativa.

Thresholds dependentes de carga, janela temporal ou ambiente são
parâmetros operacionais/configuráveis quando não houver valor superior
aprovado.

Este documento não inventa percentuais ou janelas universais sem
evidência.

------------------------------------------------------------------------

# Parte IX --- Retenção da telemetria e exportação externa

## 25. Logs e métricas

Defaults:

``` text
logs operacionais = 30 dias
métricas agregadas = 90 dias
```

Backend externo, dashboard e armazenamento externo não fazem parte do
IAS.

Se a infraestrutura copiar telemetria para sistema externo, a
responsabilidade por sua retenção externa não transforma esse sistema em
fonte autoritativa do IAS e deve respeitar a política organizacional
aplicável.

O IAS não depende desse backend para preservar evidência obrigatória.

------------------------------------------------------------------------

## 26. Traces

A baseline não estabelece retenção universal própria para backend
externo de traces.

A retenção de traces deve ser operacionalmente minimizada e compatível
com segurança, privacidade e capacidade.

Não se pode inferir dos 90 dias de métricas agregadas que spans
individuais devam ser preservados pelo mesmo período.

------------------------------------------------------------------------

# Parte X --- Segurança e privacidade

## 27. Minimização

Para qualquer sinal:

``` text
coletar somente o necessário
→ limitar cardinalidade
→ limitar tamanho
→ aplicar allowlist
→ impedir segredos
→ evitar dados de domínio
→ preservar finalidade
```

A conveniência de diagnóstico não autoriza ampliar a coleta.

------------------------------------------------------------------------

## 28. Separação entre evidência e diagnóstico

  ---------------------------------------------------------------------
  Mecanismo                          Finalidade
  ---------------------------------- ----------------------------------
  `AuditEvent`                       evidência durável de
                                     segurança/auditoria

  `containment_evidence`             evidência contingencial especial

  log                                diagnóstico operacional

  métrica                            agregação quantitativa

  trace                              correlação técnica de execução

  sinal alertável                    condição detectável a partir dos
                                     mecanismos anteriores
  ---------------------------------------------------------------------

Nenhum desses mecanismos deve ser usado como substituto informal do
outro para contornar retenção, segurança ou transação.

------------------------------------------------------------------------

# Parte XI --- Operação e falhas

## 29. Falha de collector externo

Falha de collector de logs, métricas ou traces:

-   não invalida `AuditEvent` já durável;
-   não substitui evidência;
-   não autoriza bloquear operação funcional apenas pela ausência de
    telemetria externa, salvo quando outra regra superior tornar a
    operação insegura;
-   deve ser operacionalmente observável quando possível.

------------------------------------------------------------------------

## 30. Falha do PostgreSQL

Quando PostgreSQL não puder confirmar escrita obrigatória:

-   não declarar auditoria durável;
-   não declarar `containment_evidence` durável;
-   não declarar efeito de contenção dependente como concluído quando a
    baseline exige coordenação;
-   operações dependentes falham fechadas;
-   readiness deve refletir a indisponibilidade conforme arquitetura
    aprovada.

Não existe fallback persistente alternativo na V1 para evidência
crítica.

------------------------------------------------------------------------

# Parte XII --- Rastreabilidade das decisões da rodada

## 31. Matriz Q01--Q19

  Questão   Incorporação
  --------- -----------------
  Q01       §§5--5.1
  Q02       §6
  Q03       §§4, 7
  Q04       §8
  Q05       §9
  Q06       §10
  Q07       §11
  Q08       §12
  Q09       §13
  Q10       §14
  Q11       §15
  Q12       §16
  Q13       §18
  Q14       §19
  Q15       §20
  Q16       §21
  Q17       §§22--23
  Q18       §24
  Q19       §§9.3, 16--16.9

Q19 é decisão humana posterior à rodada preparatória original. Ela
especializa o mecanismo físico de Q12 sem reabrir as demais decisões.

Q09 e Q18 permanecem com os controles apontados nas revisões
independentes:

-   pisos/tetos novos são especializações normativas fundamentadas, não
    números inevitavelmente derivados;
-   thresholds ambientais não são universalizados sem base
    normativa/evidência.

------------------------------------------------------------------------

## 32. Estado das especializações após a revisão independente final

Esta v0.3.2-proposta preserva os fechamentos anteriores e corrige
documentalmente:

-   Q19 e o contrato de pseudonimização;
-   REV2-001: ordenação total, cursor, paginação e limites de consulta;
-   REV2-002: formato, encoding, ordenação, limites, batching, digest,
    falha parcial, minimização e ciclo de vida da exportação;
-   REV2-003: catálogo mínimo normativo de tracing da V1;
-   REV2-004: remoção de `replica` e identificadores efêmeros dos labels
    normativos mínimos;
-   semântica de `abuse_protection_state`;
-   sincronização normativa de 07 sem mudança física;
-   catálogo concreto de `event_type`, incluindo `audit.pseudonymize`;
-   matriz de resultados/campos;
-   allowlists e limites de metadata/origem;
-   matriz/faixas de retenção;
-   limites de logs;
-   catálogo mínimo de métricas;
-   catálogo mínimo de sinais alertáveis;
-   IAS-12-FINAL-001: cobertura de recovery administrativo por
    `administration.recovery`;
-   IAS-12-FINAL-002: cobertura de substituição/cutover de
    `ServiceCredential` por `service_credential.replace`;
-   IAS-12-FINAL-003: cobertura inequívoca do descarte de `SigningKey`
    `prepared` por `key.prepared_discard`;
-   IAS-12-FINAL-004: lifecycle normativo do material de derivação da
    pseudonimização, incluindo rotação, perda, restore e
    indisponibilidade;
-   IAS-12-FINAL-005: coerência entre o contrato normativo de métricas e
    o catálogo que fixa nome, tipo e unidade;
-   IAS-12-FINAL3-001: cobertura inequívoca do cutover/retirada de HMAC
    de abuso/idempotência por `key.hmac_cutover`;
-   IAS-12-FINAL3-002: matriz normativa por chave e resultado para os
    metadados dos eventos adicionados nas revisões finais.

Permanecem parâmetros operacionais: batch real abaixo dos máximos,
frequência de purge, retry/backoff efêmero, sampling e thresholds
ambientais.

### 32.1 Resultado da matriz cruzada `02--11 → event_type`

A revisão independente final executou a matriz integral das operações
auditáveis de 02--11 contra o catálogo de §9.3. A cobertura dos casos de
uso de 02 foi confirmada, preservando as exclusões deliberadas de
JWKS/health ordinários, validação local do consumidor e decisões
exclusivamente de domínio.

A matriz revelou três lacunas especializadas pelo documento 11, agora
corrigidas:

  --------------------------------------------------------------------------
  Origem               Operação auditável     Cobertura normativa
  -------------------- ---------------------- ------------------------------
  `IAS-DEC-061` / 11   recovery               `administration.recovery`
  §13                  administrativo         
                       emergencial            

  11 §§4.5.4 e 11      substituição/cutover   `service_credential.replace`
                       de `ServiceCredential` 

  OPS-005 / 11 §§10.2  abandono/limpeza de    `key.prepared_discard`
  e 10.5               `SigningKey` ainda     
                       `prepared`             
                       cutover/retirada de \` 
                       HMAC de abuso/         
                       idempotência com       
                       preservação do estado  
                       dependente             
  --------------------------------------------------------------------------

A finalidade HMAC de `ServiceCredential` permanece coberta por
`service_credential.replace`; ela não é duplicada em `key.hmac_cutover`.

Os eventos existentes para autenticação de serviço e lifecycle normal de
`SigningKey` não são reutilizados de forma ambígua para essas operações:
`authentication.service` continua representando autenticação do cliente;
`key.retire` continua representando retirada no lifecycle posterior à
preparação.

A rastreabilidade inversa também deve permanecer verdadeira:

``` text
cada event_type
→ operação aprovada/origem documental
```

Nova operação auditável introduzida ou especializada por documento
posterior exige, antes de aprovação coordenada, verificação explícita
de:

``` text
operação auditável
→ event_type
→ resultados
→ ator/alvo/sessão
→ metadata permitida
→ retenção
→ teste correspondente em 13
```

Esta matriz é validação documental. Não constitui validação executável
da implementação.

## 33. Critérios de aceite documental

Para aprovação deste documento, foi demonstrado documentalmente que:

-   todas as operações auditáveis aprovadas em 02--11 estão cobertas
    pelo catálogo;
-   recovery administrativo, substituição de `ServiceCredential` e
    descarte de `SigningKey prepared` possuem eventos semanticamente
    distintos e rastreáveis;
-   cutover/retirada de HMAC de abuso/idempotência possui evento
    inequívoco, finalidade fechada e evidência de preservação do estado
    dependente;
-   metadados dos eventos adicionados nas revisões finais possuem matriz
    `required | conditional | not_applicable` por resultado;
-   o lifecycle do material de pseudonimização preserva determinismo e
    estabilidade através de rotação, perda, indisponibilidade e restore,
    ou falha fechado;
-   nenhum evento ou metadata incorpora domínio;
-   nenhum segredo/material proibido aparece nos contratos de
    observabilidade;
-   resultados possuem semântica inequívoca;
-   acesso à auditoria é restrito e auditável sem recursão;
-   consulta/exportação não criam API/autoridade por inferência;
-   retenções superiores permanecem preservadas;
-   purga não elimina estado ainda necessário;
-   pseudonimização preserva a semântica append-only das operações
    normais e somente usa o `UPDATE` excepcional autorizado por Q19;
-   reconciliação preserva `pending | reconciled`;
-   logs/métricas/traces permanecem não autoritativos;
-   cardinalidade é controlada sem labels normativos efêmeros;
-   sinais mínimos suportam operação da V1 sem incorporar canais
    externos;
-   não há afirmação de validação executável sem evidência.

------------------------------------------------------------------------

## 34. Testes e validação futura

O documento 13 deverá transformar os contratos aqui aprovados em
verificações, incluindo conforme escopo:

-   testes do catálogo e schemas de auditoria;

-   rejeição de metadata não permitida;

-   testes de ausência de segredos;

-   testes de atomicidade de auditoria obrigatória;

-   acesso auditável antes da entrega;

-   paginação determinística e estabilidade do cursor;

-   limites de consulta/exportação;

-   formato JSONL, digest e limpeza de artefato temporário;

-   retenção e elegibilidade;

-   purge concorrente e retomável;

-   pseudonimização idempotente, determinística, isolada por instância,
    concorrência-segura e não reversível a partir da auditoria;

-   preservação dos campos imutáveis durante pseudonimização;

-   garantia de que `session_reference` permaneça fora do escopo de
    pseudonimização da V1 e do grant excepcional;

-   reconhecimento inequívoco do namespace textual `urn:ias:psn:v1:` e
    idempotência sem mapping reversível;

-   reconciliação idempotente;

-   falha/retry de reconciliação;

-   estrutura de logs;

-   cardinalidade de métricas;

-   sampling sem impacto funcional;

-   indisponibilidade de collector;

-   sinais mínimos alertáveis;

-   falha de PostgreSQL e comportamento fail-closed.

-   eventos `administration.recovery`, `service_credential.replace`,
    `key.prepared_discard` e `key.hmac_cutover`, incluindo contratos de
    ator/alvo/sessão/resultados/metadata;

-   `key.hmac_cutover` para `abuse_subject` e `idempotency`, com recusa
    de `success` sem preservação demonstrada do estado dependente;

-   matriz de obrigatoriedade/ausência de metadata por `event_type` e
    `result`.

Nenhum desses testes é declarado executado por este documento.

------------------------------------------------------------------------

## 35. Riscos documentais e controles

  ---------------------------------------------------------------------
  Risco                              Controle
  ---------------------------------- ----------------------------------
  transformar logs em segunda        separação explícita de finalidade
  auditoria                          

  alta cardinalidade                 labels/atributos fechados; sem
                                     `replica`/IDs efêmeros no catálogo
                                     normativo

  vazamento de segredo               listas de proibição e allowlists

  criar API de auditoria por         §§10 e 12
  inferência                         

  inventar autoridade privilegiada   §§10 e 16.1

  ampliar `UPDATE` de auditoria além §§16--16.9 e sincronização pontual
  de Q19                             de 07

  tornar pseudonimização reversível  §§16.3--16.4

  ampliar estados de reconciliação   §19

  apagar evidência ainda necessária  §§14--15, 19

  tratar parâmetro ambiental como    §§2.3, 23, 24
  norma universal                    

  incorporar domínio                 §§1, 3, 27

  depender de collector externo      §§23, 29

  usar infraestrutura alternativa    §30
  para evidência crítica             
  ---------------------------------------------------------------------

------------------------------------------------------------------------

## 36. Dependências posteriores

Após aprovação deste documento:

-   `13-testes-e-validacao.md` deverá especificar evidência verificável;
-   `14-backlog-por-fases.md` deverá decompor implementação sem misturar
    fases;
-   `15-plano-mestre-de-implementacao.md` deverá ordenar execução, gates
    e dependências.

A aprovação documental de 12 não autoriza migrations, código, deploy ou
operação.

------------------------------------------------------------------------

## 37. Estado e gate

**Estado desta versão:** **Aprovado** — versão `0.3.2-proposta`, com o sufixo preservado para rastreabilidade.

A rodada Q01--Q19 está documentalmente consolidada. Q19 foi tomada após
a segunda revisão independente da v0.2.0-proposta e a sincronização
necessária de 07 foi classificada como normativa, sem mudança física de
schema.

Os achados REV2-001--004 e IAS-12-FINAL-001--005 permanecem
incorporados. A revisão independente da v0.3.1 identificou
IAS-12-FINAL3-001--002; esta v0.3.2-proposta incorpora as duas correções
sem reabrir Q01--Q19, sem alterar 07 e sem autorizar implementação.

**Gate atual:**

``` text
12 v0.1.0-proposta — revisada independentemente
→ 12 v0.2.0-proposta — segunda revisão independente concluída
→ Q19 — decisão humana tomada
→ REV2-001–004 — incorporados
→ 07 v0.3.1-proposta — sincronização normativa revisada, sem mudança física
→ 12 v0.3.0-proposta — revisão independente final concluída com FINAL-001–005
→ FINAL-001–005 — incorporados nesta v0.3.1-proposta
→ 12 v0.3.1-proposta — revisão independente concluída com FINAL3-001–002
→ FINAL3-001–002 — incorporados nesta v0.3.2-proposta
→ 12 v0.3.2-proposta — revisão independente final focada/de regressão concluída com GATE A
→ 07 v0.3.1-proposta + 12 v0.3.2-proposta — aprovação humana expressa concedida em 2026-09-28
→ baseline documental coordenada — APROVADA
→ elaboração documental de 13-testes-e-validacao.md — liberada
→ implementação — não autorizada
```
