# Identity and Access Server — IAS

## Registro da rodada de decisões — `08-contratos-da-api.md`

**Data:** 2026-09-23  
**Estado:** ciclo documental de 08 encerrado; 08 v0.2.1 aprovado documentalmente em 2026-09-23; Q01–Q34, R1–R6 e F1–F3 preservadas
**Versão do registro:** 1.2.1 — 2026-09-23  
**Escopo:** decisões especializadas necessárias para a elaboração de `08-contratos-da-api.md`  
**Base documental:** documento-base histórico; `00-decisoes-canônicas.md` a `07-esquema-do-banco.md`; parcela aprovada de `09-seguranca-e-ameacas.md` v0.1.1-parcial  
**Precedência aplicada:** `00` → `01` → documento especializado pertinente → documentos complementares → documento-base histórico

**Leitura histórica e gate vigente:** §§1–12 preservam integralmente os eventos e gates anteriores, inclusive estados propostos e pendências então abertas. A versão corrente de 08 é **0.2.1, aprovada documentalmente**; o gate vigente e o encerramento estão em §13. F1–F3 não integram retroativamente R1–R6; a aprovação final é um evento humano posterior.

---

## 1. Finalidade

Este registro preserva as decisões tomadas na rodada preparatória de `08-contratos-da-api.md`.

A rodada foi iniciada após a aprovação documental definitiva de `07-esquema-do-banco.md` v0.2.5 em 2026-09-23.

As questões `08-Q01` a `08-Q04` foram deliberadas individualmente pelo responsável pelo projeto.

Posteriormente, o responsável autorizou expressamente que as questões restantes, `08-Q05` a `08-Q34`, fossem resolvidas pela alternativa tecnicamente recomendada, desde que:

- fossem preservadas todas as decisões já aprovadas;
- não fossem inventados requisitos ou endpoints sem caso de uso;
- decisões pertencentes principalmente a `09`–`13` permanecessem nesses documentos;
- incompatibilidades normativas ou necessidade de alterar decisão canônica interrompessem a parcela afetada;
- cada decisão fosse registrada;
- eventuais promoções para `00-decisoes-canônicas.md` fossem apenas propostas, nunca executadas automaticamente.

Em 2026-09-23, após revisão independente de 08 v0.1.0, o responsável aprovou expressamente R1–R6. R6 autoriza a promoção canônica do orçamento JWT; essa autorização posterior substitui, somente nessa matéria, a reserva de mera proposta da rodada original. As decisões Q abaixo apresentam a redação vigente corrigida; §10 distingue a rodada posterior.

Nenhuma decisão deste registro autoriza implementação, código, SQL, migrations ou declaração de validação executável.

---

## 2. Resultado da rodada

As 34 questões necessárias ao contrato de API foram encerradas no nível necessário para permitir a elaboração de `08`.

Resultado histórico da rodada original Q01–Q34 (anterior a R1–R6):

```text
Q01–Q04  → aprovação humana individual
Q05–Q34  → aprovadas por delegação expressa da recomendação técnica
bloqueios normativos → 0
mudanças canônicas realizadas → 0
promoções canônicas propostas → 2
```

As dependências de `09`, `10`, `11`, `12` e `13` continuam válidas e não foram absorvidas por `08`.

---

# 3. Decisões

## 08-Q01 — Agrupamento superior das rotas

**Decisão:** agrupar por natureza da superfície.

Baseline:

```text
/v1/auth/*
/v1/admin/*
/v1/service/*
```

JWKS e health possuem tratamento próprio nas decisões Q24 e Q25.

**Racional:** reflete diretamente a separação arquitetural entre API humana, administrativa e de integração e reduz confusão de audiência.

**Estado:** aprovado individualmente.

---

## 08-Q02 — Métodos HTTP e comandos não CRUD

**Decisão:** recursos REST combinados com comandos explícitos para transições relevantes.

Regra:

```text
GET   → consulta
POST  → criação ou comando/transição explícita
PATCH → atualização parcial apenas de campos realmente editáveis
DELETE → não representa revogação, desativação ou transição que preserve a entidade
```

Estados não serão editáveis arbitrariamente por `PATCH`.

**Estado:** aprovado individualmente.

---

## 08-Q03 — Localização dos identificadores

**Decisão:** convenção híbrida orientada pela semântica.

```text
recurso principal → path
filtro, ordenação, cursor → query
dados da operação → body
identificadores secundários de uma relação → body
```

Não repetir no body o identificador principal já expresso inequivocamente no path.

**Estado:** aprovado individualmente.

---

## 08-Q04 — Respostas HTTP de sucesso

**Decisão:**

```text
201 Created
→ criação de recurso externamente identificável

200 OK
→ sucesso com representação ou resultado útil

204 No Content
→ comando concluído sem representação adicional
```

Usar `Location` quando o recurso criado possuir URI pública estável.

Login e refresh têm respostas próprias e não são classificados artificialmente como criação REST.

**Estado:** aprovado individualmente.

---

## 08-Q05 — Request de login e contexto

**Decisão:** usar `POST /v1/auth/login`.

Request JSON:

```json
{
  "email": "user@example.com",
  "password": "...",
  "context": "normal"
}
```

`context` é obrigatório e admite somente:

```text
normal
administrative
```

Não existe `remember_me`.

O cliente solicita o contexto; o IAS decide se ele pode ser estabelecido.

**Complemento pós-revisão:** 08-R2: login web exige Origin presente e permitido, rejeitando ausência/divergência; não exige access token nem prova CSRF pré-sessão. Após sucesso, cria sessão e entrega a prova; preservar resistência à enumeração.

**Estado:** decisão original por delegação; complemento expressamente aprovado pelo responsável.

---

## 08-Q06 — Resposta de login

**Decisão:** sucesso retorna `200 OK`.

Corpo mínimo:

```json
{
  "access_token": "...",
  "token_type": "Bearer",
  "expires_in": 600,
  "csrf_token": "...",
  "session": {
    "id": "...",
    "context": "normal",
    "idle_expires_at": "...",
    "absolute_expires_at": "..."
  }
}
```

O refresh token não aparece no JSON; é entregue exclusivamente em cookie protegido.

Tokens humanos devem possuir um discriminador contratual `token_use = "human"` além dos claims obrigatórios já aprovados. A audiência continua determinando se o token é normal ou administrativo; não se aceita capacidade contida no token como substituto de audiência/contexto correto.

Nenhuma senha, refresh token ou informação interna de credencial é retornada.

**Estado:** aprovado por delegação.

---

## 08-Q07 — Entrega de cookie e CSRF

**Decisão:**

- refresh token entregue somente por `Set-Cookie`;
- CSRF token entregue fora do cookie no campo `csrf_token` das respostas de login e refresh;
- header contratual para apresentação da prova: `X-CSRF-Token`;
- operações modificadoras autenticadas por cookie exigem `Origin` válido e prova CSRF;
- o IAS pode rotacionar a prova CSRF; quando isso ocorrer, a nova prova é devolvida na resposta aplicável;
- a semântica criptográfica/vinculação interna permanece em `09/10`.

**Complemento pós-revisão:** 08-R2: adicionar `POST /v1/auth/csrf`, com body `{"context":"normal"}` (enum `normal | administrative`), cookie correspondente e Origin presente/permitido, sem access token nem X-CSRF-Token prévio. `200` JSON somente `csrf_token`; não rotaciona refresh, não emite access token, não muda categoria nem revela sessão. Origin recusado: `403 origin_not_allowed`; cookie/sessão não utilizável: `401 authentication_failed` genérico. Criptografia, geração, digest e rotação interna permanecem em 09/10.

**Estado:** decisão original por delegação; complemento expressamente aprovado pelo responsável.

---

## 08-Q08 — Recusas de login e enumeração

**Decisão:** respostas de autenticação não distinguem publicamente:

- conta inexistente;
- senha incorreta;
- conta não apta;
- credencial não apta.

Esses casos usam:

```text
401 Unauthorized
code = authentication_failed
```

com detalhe humano genérico.

Rate limiting/bloqueio de abuso usa:

```text
429 Too Many Requests
code = rate_limited
```

sem afirmar a existência de conta.

`Retry-After` pode ser retornado quando a espera puder ser informada sem enfraquecer resistência à enumeração.

**Estado:** aprovado por delegação.

---

## 08-Q09 — Renovação

**Decisão:** usar `POST /v1/auth/refresh`.

O request não transporta refresh token no JSON. O contexto solicitado é informado explicitamente:

```json
{
  "context": "normal"
}
```

O IAS seleciona o cookie correspondente ao contexto, exige `Origin` e `X-CSRF-Token` válidos e ignora qualquer tentativa de fornecer refresh token no body.

Sucesso:

```text
200 OK
```

com novo access token, `expires_in`, prova CSRF aplicável e rotação do cookie via `Set-Cookie`.

Falhas gerais de sessão/refresh não utilizável:

```text
401
code = refresh_failed
```

Concorrência legítima reconhecida dentro da janela aprovada:

```text
409
code = refresh_conflict
```

sem reemitir o segredo anterior ou o sucessor já emitido.

A classificação interna completa de replay/reutilização permanece em `10`.

**Complemento pós-revisão:** 08-R2/R5: nova aba/browser reaberto com cookie persistente e sem artefatos em memória obtém prova por `POST /v1/auth/csrf` com contexto explícito e Origin permitido; então chama refresh com cookie/Origin/X-CSRF-Token. Sem resposta HTTP válida, resultado desconhecido: no máximo uma tentativa controlada com estado/cookie existente. Sem commit prévio, pode renovar normalmente; commit com predecessor consumido e concorrência legítima classificada por 10 retorna `409 refresh_conflict`, sem reemitir predecessor/sucessor. Sem artefato utilizável ou falha nessa única recuperação: limpar estado local e pedir login. Reuse suspeito/fora da janela segue 10 e falha contratual, retornando ao login. Nunca loop automático; coordenação multi-tab em 10.

**Estado:** decisão original por delegação; complemento expressamente aprovado pelo responsável.

---

## 08-Q10 — Logout e repetição

**Decisão:** usar `POST /v1/auth/logout`.

Request identifica o contexto:

```json
{
  "context": "normal"
}
```

A requisição exige as proteções de cookie/Origin/CSRF aplicáveis.

Sucesso:

```text
204 No Content
```

O IAS envia expiração do cookie correspondente.

Após envelope de segurança válido, logout repetido, sessão já revogada/expirada ou cookie já inutilizável deve convergir para `204`, evitando exposição desnecessária do estado anterior.

Falhas de Origin/CSRF/envelope não são convertidas em sucesso.

**Estado:** aprovado por delegação.

---

## 08-Q11 — Coexistência de sessão normal e administrativa

**Decisão:** sessões normal e administrativa usam cookies de refresh distintos e contextos explicitamente selecionados.

Regras:

- nomes de cookies distintos;
- ambos host-only, `HttpOnly`, `Secure`, `SameSite=Lax`;
- path restrito ao namespace `/v1/auth`;
- sessão normal usa cookie persistente;
- sessão administrativa usa cookie não persistente além da sessão do navegador;
- request de refresh/logout informa `context`;
- o IAS nunca escolhe silenciosamente uma sessão quando ambos os cookies existem;
- access token normal e administrativo possuem audiências distintas.

Os nomes físicos exatos dos cookies serão definidos em `08`, sem transformar o nome em segredo.

**Complemento pós-revisão:** 08-R2: contexto explícito também é obrigatório no bootstrap CSRF. Nunca escolher cookie por ordem ou presença. Access token permanece em memória, não em localStorage/sessionStorage. Bootstrap não torna cookie administrativo persistente.

**Estado:** decisão original por delegação; complemento expressamente aprovado pelo responsável.

---

## 08-Q12 — Alteração autenticada da própria senha

**Decisão:** comando explícito:

```text
POST /v1/auth/password/change
```

Request:

```json
{
  "current_password": "...",
  "new_password": "..."
}
```

Exige sessão humana atual, access token apropriado, refresh cookie da sessão autora, Origin/CSRF e senha atual válida.

`Idempotency-Key` é obrigatório.

Sucesso:

```text
200 OK
```

porque a operação precisa entregar novos artefatos observáveis para a sessão autora preservada:

- novo access token;
- nova prova CSRF quando aplicável;
- novo refresh cookie via `Set-Cookie`.

As demais sessões são revogadas conforme regra já aprovada.

Se o efeito tiver sido confirmado, mas o novo segredo não puder ser reapresentado após perda de resposta, aplica-se Q29; não se cria novo sucessor por inferência.

**Complemento pós-revisão:** 08-R5: falha de transporte é ambígua. Dentro do TTL, repetir mesmo endpoint/body/Idempotency-Key; sem commit, pode executar; com efeito confirmado e resultado seguro recuperável, replay. Com segredo irrecuperável: `409 idempotency_result_unrecoverable`; limpar estado local e solicitar login com a nova senha. Não reverter, reemitir segredo, criar segundo sucessor ou reabrir sessão; autoridade atual permanece obrigatória.

**Estado:** decisão original por delegação; complemento expressamente aprovado pelo responsável.

---

## 08-Q13 — Criação administrativa de conta

**Decisão:**

```text
POST /v1/admin/accounts
```

`Idempotency-Key` obrigatório.

Request admite:

```text
email
display_name opcional
initial_password
role_ids opcional
```

`creation_origin` e estados fixos da V1 não são controlados livremente pelo cliente.

Papéis iniciais acionam todas as guardas adicionais já aprovadas.

Sucesso:

```text
201 Created
Location: /v1/admin/accounts/{account_id}
```

O corpo devolve representação segura da conta criada.

A senha inicial nunca é devolvida depois da criação nem incluída em resultado idempotente.

**Estado:** aprovado por delegação.

---

## 08-Q14 — Consulta individual de conta

**Decisão:**

```text
GET /v1/admin/accounts/{account_id}
```

Não existe listagem/pesquisa geral de contas na V1.

Representação inclui somente dados pertencentes ao IAS necessários à consulta administrativa:

```text
id
email
display_name
creation_origin
account_status
verification_status
approval_status
must_change_password
credential_status corrente
authorization_version
papéis associados com estado
capacidades efetivas estruturais
created_at
updated_at
```

Nunca incluir:

```text
verifier
digest
senha
refresh token
cookie
segredo
perfil de domínio
```

A capacidade é verificada antes de procurar/revelar o alvo. Solicitante autorizado pode receber `404`; não autorizado recebe `403` sem confirmação de existência.

**Estado:** aprovado por delegação.

---

## 08-Q15 — Operações administrativas de credencial humana

**Decisão:** comandos explícitos por conta:

```text
POST /v1/admin/accounts/{account_id}/credentials/password/replace
POST /v1/admin/accounts/{account_id}/credentials/password/disable
POST /v1/admin/accounts/{account_id}/credentials/password/mark-compromised
```

`replace` recebe `new_password` e exige `Idempotency-Key`.

Sucesso dos comandos:

```text
204 No Content
```

Repetição de `disable` sobre credencial já `disabled` e de `mark-compromised` sobre credencial já `compromised` converge para sucesso sem repetir efeitos de autorização/sessão.

Transição não permitida pelo modelo retorna `409 credential_state_conflict`.

O efeito de `credential_status = disabled` sobre sessões já existentes continua pertencendo a `10` e não é inventado em `08`.

**Estado:** aprovado por delegação.

---

## 08-Q16 — Contrato de Role

**Decisão:**

```text
POST  /v1/admin/roles
GET   /v1/admin/roles/{role_id}
GET   /v1/admin/roles
PATCH /v1/admin/roles/{role_id}
POST  /v1/admin/roles/{role_id}/deactivate
```

Criação exige `Idempotency-Key`.

`PATCH` aceita somente `description`.

`name` é imutável.

Criação pode receber `capability_ids` opcionais, acionando as guardas da criação composta já aprovadas.

Desativação é comando explícito e não exclusão.

**Estado:** aprovado por delegação.

---

## 08-Q17 — Contrato de Capability

**Decisão:**

```text
POST  /v1/admin/capabilities
GET   /v1/admin/capabilities/{capability_id}
GET   /v1/admin/capabilities
PATCH /v1/admin/capabilities/{capability_id}
POST  /v1/admin/capabilities/{capability_id}/deactivate
```

Criação exige `Idempotency-Key`.

`PATCH` aceita somente `description`.

`key` é imutável.

Definições reservadas do produto são consultáveis, mas não criáveis, editáveis ou desativáveis localmente.

Não existe `DELETE`.

**Estado:** aprovado por delegação.

---

## 08-Q18 — Vínculo conta–papel

**Decisão:** comandos explícitos, mantendo `account_id` como recurso principal e `role_id` no body:

```text
POST /v1/admin/accounts/{account_id}/roles/assign
POST /v1/admin/accounts/{account_id}/roles/remove
```

Request:

```json
{
  "role_id": "..."
}
```

Sucesso:

```text
204 No Content
```

Atribuição já existente e remoção de vínculo já ausente são no-op idempotentes, desde que a requisição tenha autoridade para a operação e não dependa de revelar informação proibida.

As guardas de posse, autoridade, último administrador e efeitos indiretos continuam obrigatórias.

**Estado:** aprovado por delegação.

---

## 08-Q19 — Vínculo papel–capacidade

**Decisão:**

```text
POST /v1/admin/roles/{role_id}/capabilities/assign
POST /v1/admin/roles/{role_id}/capabilities/remove
```

Request:

```json
{
  "capability_id": "..."
}
```

Sucesso:

```text
204 No Content
```

Associação já existente e remoção já efetivada são no-op idempotentes quando as guardas atuais permitem a operação.

As exceções aprovadas para elementos inativos permanecem válidas.

**Estado:** aprovado por delegação.

---

## 08-Q20 — Paginação, listagens e sessões

**Decisão:** paginação exclusivamente por cursor opaco.

Parâmetros:

```text
cursor
limit
```

Baseline:

```text
limit padrão = 50
limit máximo = 100
```

Resposta:

```json
{
  "items": [],
  "next_cursor": null
}
```

Não retornar `total_count` por padrão.

Ordenação deve ser determinística:

- roles/capabilities: identificador lógico ordenável aplicável + ID como desempate;
- sessões: `created_at` + `id`.

Filtros somente quando explicitamente documentados, por campos estáveis e exatos; não existe linguagem de busca genérica.

Sessões administrativas:

```text
GET /v1/admin/accounts/{account_id}/sessions
POST /v1/admin/sessions/{session_id}/revoke
POST /v1/admin/accounts/{account_id}/sessions/revoke
```

Revogação por conta admite somente:

```text
all
normal
administrative
```

**Estado:** aprovado por delegação.

---

## 08-Q21 — Autenticação para emissão de token de serviço

**Decisão:**

```text
POST /v1/service/token
```

`client_id` e `client_secret` são apresentados por HTTP Basic Authentication sobre HTTPS.

O segredo:

- nunca vai em query string;
- nunca vai ao navegador;
- nunca é ecoado;
- nunca é registrado.

O body solicita explicitamente audiência e escopos:

```json
{
  "audience": "...",
  "scopes": ["..."]
}
```

A emissão não implementa OAuth/OIDC completo; o uso de Basic é somente o formato contratual de apresentação da credencial do `ServiceClient`.

**Estado:** aprovado por delegação.

---

## 08-Q22 — Catálogo de escopos de serviço da V1

**Decisão:** adotar catálogo mínimo e separado das capacidades humanas.

A V1 não criará endpoint de conta, autorização ou domínio para service clients apenas para justificar a existência do token de serviço.

08-R3: nenhum scope concreto é aprovado nesta correção. O mecanismo `POST /v1/service/token` permanece; operações internas protegidas concretas exigirão casos de uso e scopes expressamente aprovados. Não criar endpoint para exercitar o token.

Regras:

- escopos de serviço são namespace próprio;
- não reutilizam nem implicam capacidades `ias.*`;
- token de serviço não administra contas;
- novas integrações protegidas exigem caso de uso, endpoint e escopo explicitamente aprovados;
- nenhum escopo curinga;
- nenhum prefix matching;
- comparação exata.

A audiência deve corresponder à audiência de serviço configurada para a instância.

**Justificativa:** `IAS-UC-INT-004` tem como ator a aplicação consumidora; `IAS-UC-OPS-007`, o operador da instância/infraestrutura operacional. Credencial da aplicação não justifica acesso operacional. Conteúdo, autenticação e mecanismo de prontidão detalhada ficam em `11`.

**Estado:** corrigido por 08-R3, expressamente aprovado pelo responsável. Proposta de promoção de scope concreto cancelada; preservar o princípio vigente sem nova decisão canônica.

---

## 08-Q23 — Resposta e erros do token de serviço

**Decisão:** sucesso:

```text
200 OK
```

Corpo:

```json
{
  "access_token": "...",
  "token_type": "Bearer",
  "expires_in": 300,
  "audience": "...",
  "scopes": ["<scope explicitamente aprovado>"]
}
```

Token de serviço possui discriminador:

```text
token_use = "service"
```

e não contém `sid`, papéis ou capacidades humanas como forma de adquirir administração.

Credencial inválida/inativa:

```text
401
code = service_authentication_failed
```

Cliente autenticado solicitando audiência/escopo não permitido:

```text
403
code = service_authorization_denied
```

Rate limit:

```text
429
code = rate_limited
```

**Complemento pós-revisão:** 08-R3: o exemplo de scope é marcador de forma, não catálogo autorizado; nenhuma integração concreta é criada.

**Estado:** decisão original por delegação; complemento expressamente aprovado pelo responsável.

---

## 08-Q24 — JWKS

**Decisão:**

```text
GET /v1/jwks
```

Superfície pública e não autenticada.

Resposta:

```text
200 OK
Content-Type: application/json
Cache-Control: public, max-age=300, must-revalidate
ETag: ...
```

Conteúdo segue representação JWKS e contém somente material público de chaves publicáveis.

O IAS suporta revalidação condicional por `ETag`.

Consumidor deve atualizar JWKS diante de `kid` desconhecido mesmo antes do fim natural do cache, preservando o limite canônico máximo de cinco minutos.

Nenhuma chave privada, referência a segredo ou estado operacional interno é exposto.

**Complemento pós-revisão:** 08-R4: URI aprovada `/v1/jwks`; preservar If-None-Match/304, ETag, max-age=300, refresh em kid desconhecido, rotação ordinária e retirada emergencial de chave comprometida, somente material público e nenhum discovery OAuth/OIDC.

**Estado:** decisão original por delegação; complemento expressamente aprovado pelo responsável.

---

## 08-Q25 — Health e readiness

**Decisão:**

Superfícies públicas mínimas:

```text
GET /v1/health/live
GET /v1/health/ready
```

`live` responde somente se o processo está vivo.

`ready` responde:

```text
200 → apto a receber tráfego
503 → não apto
```

sem listar dependência específica, segredo, versão interna de schema ou causa sensível.

Prontidão detalhada continua exigida operacionalmente, mas conteúdo, autenticação e mecanismo de acesso pertencem a `11`; observabilidade e validação em `12/13`. Não há endpoint ou schema concreto de dependências nesta correção, nem associação à credencial da aplicação consumidora.

**Estado:** corrigido por 08-R3, expressamente aprovado pelo responsável.

---

## 08-Q26 — Operações obrigatoriamente idempotentes por chave

**Decisão:** `Idempotency-Key` obrigatório em:

```text
POST /v1/admin/accounts
POST /v1/admin/roles
POST /v1/admin/capabilities
POST /v1/admin/accounts/{id}/credentials/password/replace
POST /v1/auth/password/change
```

e em qualquer futura escrita explicitamente classificada como não naturalmente idempotente.

Não exigir chave em:

- GET;
- logout;
- comandos naturalmente convergentes de disable/deactivate/revoke;
- assign/remove de vínculo com semântica de no-op aprovada;
- login;
- refresh;
- emissão de token de serviço.

Formato:

```text
16 a 128 caracteres ASCII
[A-Za-z0-9._:-]
```

A chave é opaca, não é credencial e deve ser única por operação lógica dentro da janela de retenção.

**Estado:** aprovado por delegação.

---

## 08-Q27 — Replay idempotente concluído

**Decisão:** mesma identidade solicitante, operação, chave e fingerprint, com resultado concluído e ainda recuperável:

- não executa novamente efeitos;
- revalida identidade/sessão/autorização atuais;
- retorna o mesmo status HTTP e a mesma representação segura armazenada ou reconstruível por referência;
- inclui:

```text
Idempotency-Replayed: true
```

Não reemitir senha, refresh token, segredo de serviço ou qualquer segredo não persistível.

**Estado:** aprovado por delegação.

---

## 08-Q28 — Conflitos de idempotência

**Decisão:**

Mesma chave e payload/fingerprint diferente:

```text
409
code = idempotency_key_conflict
```

Registro ainda em processamento:

```text
409
code = idempotency_in_progress
```

com `Retry-After` curto quando seguro.

08-R1: TTL de 24 horas encerra a garantia idempotente. Conflitos acima se aplicam durante a validade. A partir de `expires_at`, resultado anterior não é recuperável pelo contrato e a mesma chave pode iniciar nova operação lógica. Se a linha expirada existir: lock da chave → confirmar `expires_at <= instante atual` → substituir/remover conforme `07` §9 → criar nova reserva → executar nova operação. Reavaliar prazo após espera por lock. Se já purgada, comportamento público equivalente.

Não há deduplicação garantida após 24 horas; cliente não deve contar com recuperação da operação anterior após TTL. Cleanup físico não muda essa semântica. Fingerprint permanece em `09`; persistência e TTL seguem `IAS-DEC-059` e `07`, sem alteração de `07` ou promoção para `00`.

**Estado:** corrigido por 08-R1, expressamente aprovado pelo responsável.

---

## 08-Q29 — Resposta perdida após commit

**Decisão:** mecanismo principal de recuperação é repetir **a mesma requisição** no mesmo endpoint com a mesma `Idempotency-Key`.

Não criar endpoint genérico adicional de consulta de resultado na V1.

Se o efeito confirmado tiver resultado recuperável e a autoridade atual continuar válida, aplica-se Q27.

Quando o efeito foi confirmado, mas o resultado exigiria reemitir segredo não recuperável, retornar:

```text
409
code = idempotency_result_unrecoverable
```

com indicação segura de que a operação foi confirmada, sem revelar segredo.

O IAS não:

- desfaz commit confirmado;
- reexecuta o efeito;
- recria sessão;
- gera segundo sucessor de refresh;
- reemite senha ou segredo por inferência.

Recuperação continua sujeita à identidade, sessão e autorização atuais aprovadas em `IAS-DEC-049`.

**Complemento pós-revisão:** 08-R5: timeout não implica rollback nem commit. Para senha própria, aplicar Q12; refresh não tem Idempotency-Key e segue Q09, com no máximo uma tentativa de recuperação. `08` define comportamento externo e ação do cliente; classificação, janela, contenção, retenção e multi-tab pertencem a `10`.

**Estado:** decisão original por delegação; complemento expressamente aprovado pelo responsável.

---

## 08-Q30 — Estrutura dos erros Problem Details

**Decisão:** usar `application/problem+json`.

Campos base:

```text
type
title
status
detail
instance
```

Extensões IAS:

```text
code
request_id
errors        opcional
retryable     opcional
```

`code` é estável e legível por máquina.

`errors`, quando presente, é lista de:

```json
{
  "field": "email",
  "code": "invalid_format"
}
```

Não retornar:

- stack trace;
- SQL/constraint;
- nome de tabela;
- detalhes criptográficos;
- valor secreto/rejeitado;
- informação de existência proibida;
- estado interno não autorizado.

`detail` é mensagem segura para humanos e não deve ser usada pelo cliente como identificador lógico.

**Estado:** aprovado por delegação.

---

## 08-Q31 — Matriz base de status HTTP

**Decisão:**

| Situação | Status |
|---|---:|
| JSON malformado / request sintaticamente inválido | `400` |
| autenticação ausente/inválida | `401` |
| autenticação válida, mas operação/autoridade/Origin/CSRF negados | `403` |
| recurso inexistente após autorização para consultá-lo | `404` |
| conflito de estado, concorrência ou idempotência | `409` |
| payload sintaticamente válido, porém semanticamente inválido | `422` |
| rate limit / bloqueio de abuso contratualmente representado | `429` |
| dependência obrigatória indisponível / falha fechada | `503` |
| erro interno inesperado | `500` |

Regras adicionais:

- autorização é verificada antes de revelar inexistência quando aplicável;
- `Retry-After` é usado com `429` e com conflitos temporários quando houver espera segura conhecida;
- erros `500/503` não expõem infraestrutura interna;
- estados específicos devem usar `code` estável dentro do Problem Details.

**Estado:** aprovado por delegação.

---

## 08-Q32 — Headers contratuais

**Decisão:**

Headers IAS da V1:

```text
X-Request-ID
X-CSRF-Token
Idempotency-Key
Idempotency-Replayed
```

Headers HTTP padrão usados quando aplicáveis:

```text
Authorization
Location
Retry-After
ETag
If-None-Match
Cache-Control
Content-Type
```

`X-Request-ID`:

- pode ser recebido do chamador quando válido;
- caso ausente/inválido, IAS gera novo valor;
- é devolvido em toda resposta;
- tamanho máximo de 128 caracteres ASCII seguros;
- não é segredo nem fonte de autorização.

Não criar `X-Correlation-ID` público separado na V1. Correlação interna pode usar `request_id` e campos internos de observabilidade sem ampliar o contrato.

**Estado:** aprovado por delegação.

---

## 08-Q33 — Limites externos e representabilidade

**Decisão:**

Baseline contratual da V1:

```text
access token JWT compacto: máximo 4096 bytes
page limit padrão: 50
page limit máximo: 100
description: máximo 512 caracteres Unicode
display_name: máximo 200 caracteres Unicode
Idempotency-Key: máximo 128 caracteres
X-Request-ID: máximo 128 caracteres
cursor: máximo 2048 caracteres
body JSON por request: máximo 64 KiB, salvo limite menor explicitamente definido
```

Limites já aprovados de `Role.name` e `Capability.key` permanecem inalterados.

A API deve medir o JWT compacto final assinado antes de confirmar operação que altere autorização quando a mudança possa tornar a representação impossível.

Se qualquer token pertinente excederia 4096 bytes:

```text
409
code = authorization_not_representable
```

Não truncar papéis/capacidades.

Limites de senha continuam subordinados à política aprovada e ao detalhamento de segurança; este item não reduz o máximo já exigido nem redefine Argon2id.

**Estado:** aprovado por delegação.

**08-R6 — promoção expressamente aprovada e incorporada:** `IAS-DEC-052` agora fixa no máximo 4096 bytes ASCII de `base64url(header).base64url(payload).base64url(signature)`, incluindo header, claims, separadores, assinatura e codificação final; exclui `Bearer `, nome de Authorization, CRLF e demais headers. Aplica-se a tokens humanos e de serviço. Calcular representação pertinente antes do commit, rejeitar com `409 authorization_not_representable`, nunca truncar papéis, capacidades ou claims obrigatórios. 01/05 sincronizados; limites operacionais HTTP em 11; 13 valida o valor (emissão próxima/acima do teto, login, refresh, mudanças de autorização, proxies e ausência de truncamento), não o escolhe. Não aprova implementação.

---

## 08-Q34 — Compatibilidade dentro de `/v1`

**Decisão:** política de evolução compatível:

### Responses

Dentro da mesma major:

- novos campos opcionais podem ser adicionados;
- clientes devem ignorar campos de response desconhecidos;
- campo existente não pode ser removido, renomeado, mudar tipo ou mudar semântica incompatível;
- novos códigos de erro podem ser adicionados; clientes devem possuir fallback por status/família;
- campos Problem Details adicionais devem ser ignoráveis.

### Requests

- campos desconhecidos são rejeitados;
- novos campos opcionais podem ser adicionados quando sua ausência preserva a semântica anterior;
- novo campo obrigatório exige nova major ou estratégia de compatibilidade formal.

### Enums

- enums são fechados por padrão;
- novo valor em enum fechado é mudança potencialmente incompatível;
- um enum somente pode evoluir aditivamente na mesma major quando for declarado explicitamente extensível no OpenAPI/contrato e clientes forem obrigados a tolerar valores desconhecidos.

### Rotas e operações

- rota ou operação existente não é removida dentro da major;
- semântica de sucesso/efeito não pode ser alterada incompatibilmente;
- depreciação deve ser registrada no OpenAPI e nas notas de release;
- remoção ocorre somente em nova major.

### OpenAPI

O OpenAPI publicado para a release é o contrato verificável da versão.

**Estado:** aprovado por delegação.

---

# 4. Dependências preservadas

As decisões acima não encerram os seguintes owners:

| Dependência | Documento principal |
|---|---|
| efeito de `credential_status = disabled` sobre sessões existentes | `10` |
| classificação interna completa de refresh replay/reuse | `10` |
| retenção da cadeia de refresh tokens | `10/12` |
| mecanismo criptográfico da prova CSRF | `09/10` |
| trusted proxies, IP efetivo e spoofing | `09/11` |
| fingerprint criptográfico da idempotência | `09` |
| custódia e hardening de chaves | `09/11` |
| provisionamento/rotação de service credentials | `09/11` |
| catálogo/schema/retention de auditoria | `12` |
| evidências executáveis de carga, concorrência e falhas | `13` |

`08` deverá apenas documentar a fronteira externa correspondente.

---

# 5. Resultado das promoções após revisão

## P-08-001 — Proposta cancelada

08-R3 cancela a promoção de scope concreto e sua associação à prontidão operacional. Permanece o princípio de scopes explícitos separados de capacidades humanas; nenhuma nova decisão canônica é necessária.

## P-08-002 — Promoção expressamente aprovada

08-R6, aprovada pelo responsável em 2026-09-23, promove o limite de 4096 bytes e sua medição em `IAS-DEC-052`, com sincronização em `IAS-REQ-FUN-071` e 05 §11.2. Não constitui aprovação de implementação nem aprovação final de 08.

---

# 6. Decisões que não exigem promoção canônica

As demais escolhas são especializações de contrato coerentes com decisões superiores já existentes, incluindo:

- estrutura de rotas;
- métodos HTTP;
- formatos de request/response;
- códigos HTTP;
- paginação;
- headers;
- Problem Details;
- semântica HTTP da idempotência;
- cookies distintos por contexto;
- rotas de JWKS e health;
- compatibilidade detalhada dentro da major.

Elas podem permanecer normativas em `08`, salvo decisão posterior de governança em contrário.

---

# 7. Matriz consolidada

| ID | Tema | Decisão resumida | Origem da decisão | Estado | Documentos impactados | Promoção para 00? |
|---|---|---|---|---|---|---|
| Q01 | namespaces | `/v1/auth`, `/v1/admin`, `/v1/service` | aprovação individual | fechada | 08 | não |
| Q02 | métodos | REST + comandos explícitos | aprovação individual | fechada | 08 | não |
| Q03 | IDs | path/query/body por semântica | aprovação individual | fechada | 08 | não |
| Q04 | sucesso HTTP | 201/200/204 por categoria | aprovação individual | fechada | 08 | não |
| Q05 | login request | email/senha/contexto | delegação | fechada | 08 | não |
| Q06 | login response | token + sessão + CSRF, cookie separado | delegação | fechada | 08/10 | não |
| Q07 | CSRF | response + `X-CSRF-Token` | delegação | fechada | 08/09/10 | não |
| Q08 | login errors | 401 genérico; 429 abuso | delegação | fechada | 08/09 | não |
| Q09 | refresh | POST + contexto + cookie + CSRF | delegação | fechada | 08/10 | não |
| Q10 | logout | 204 convergente após envelope válido | delegação | fechada | 08/10 | não |
| Q11 | contextos | cookies distintos e seleção explícita | delegação | fechada | 08/10 | não |
| Q12 | senha própria | comando + Idempotency-Key + novos artefatos | delegação | fechada | 08/10 | não |
| Q13 | criar conta | 201 + Location + chave | delegação | fechada | 08 | não |
| Q14 | consultar conta | individual, minimizada, autorização antes de revelar | delegação | fechada | 08 | não |
| Q15 | credencial admin | replace/disable/compromised explícitos | delegação | fechada | 08/10 | não |
| Q16 | roles | CRUD permitido + deactivate | delegação | fechada | 08 | não |
| Q17 | capabilities | CRUD permitido + deactivate | delegação | fechada | 08 | não |
| Q18 | account-role | assign/remove idempotentes | delegação | fechada | 08 | não |
| Q19 | role-capability | assign/remove idempotentes | delegação | fechada | 08 | não |
| Q20 | paginação | cursor, 50/100, sem total por padrão | delegação | fechada | 08 | não |
| Q21 | service auth | Basic + body audiência/escopos | delegação | fechada | 08/09 | não |
| Q22 | service scopes | sem scope concreto; atores separados | delegação corrigida por R3 | fechada | 08/11 | proposta cancelada |
| Q23 | service response | bearer 5 min, `token_use=service` | delegação | fechada | 08/09 | não |
| Q24 | JWKS | `/v1/jwks`, cache 5 min | delegação | fechada | 08/09/11 | não |
| Q25 | health | live/ready públicos mínimos; detalhado protegido | delegação | fechada | 08/11/12/13 | não |
| Q26 | matriz idempotência | chave obrigatória nas cinco escritas definidas | delegação | fechada | 08 | não |
| Q27 | replay | mesma resposta segura sem repetir efeito | delegação | fechada | 08 | não |
| Q28 | conflitos | 409 para conflito/in-progress na validade; nova operação após TTL (R1) | delegação | fechada | 08/09 | não |
| Q29 | resposta perdida | retry do mesmo endpoint/chave; sem endpoint genérico | delegação | fechada | 08/10 | não |
| Q30 | Problem Details | campos base + code/request_id/errors/retryable | delegação | fechada | 08 | não |
| Q31 | status HTTP | matriz 400/401/403/404/409/422/429/503/500 | delegação | fechada | 08/09 | não |
| Q32 | headers | request ID, CSRF, idempotência e padrões HTTP | delegação | fechada | 08 | não |
| Q33 | limites | JWS final 4096 bytes ASCII; demais limites preservados | delegação + R6 expressa | fechada | 00/01/05/08; validação futura 13 | sim, incorporada |
| Q34 | compatibilidade | responses aditivos, requests estritos, enums fechados | delegação | fechada | 08/11/13 | não |

---

# 8. Gate de continuidade

Critério da rodada:

```text
todas as decisões necessárias a 08 devem estar:
- determinadas por fonte anterior;
- explicitamente decididas;
- derivadas inequivocamente;
- ou corretamente delegadas a documento posterior.
```

Resultado após esta rodada:

```text
08 está pronto para elaboração?
SIM, documentalmente.
```

Condições:

1. P-08-001 foi cancelada por R3 e P-08-002 foi expressamente aprovada e incorporada por R6; conferir a sincronização antes da aprovação final de 08;
2. `08` deve registrar explicitamente suas dependências de `09`–`13`;
3. a redação de `08` não pode declarar como resolvidas as semânticas internas ainda pertencentes a `10`;
4. nenhuma validação executável foi realizada;
5. 08 v0.2.0 permanece proposta para nova revisão técnica humana/independente; aprovação final exige ato humano posterior.

---

# 9. Declaração de encerramento da rodada

A rodada de decisões preparatória de `08-contratos-da-api.md` está encerrada.

Não restam lacunas contratuais conhecidas que exijam nova decisão durante a primeira redação de `08`, além das dependências conscientemente delegadas aos documentos posteriores.

Após R1–R6, P-08-001 está cancelada e P-08-002 incorporada a `00`, com sincronização de `01/05`. O encerramento da rodada não aprova `08`.

Nenhuma implementação está autorizada por este registro.

# 10. Rodada pós-revisão independente — 08-R1–R6

**Data:** 2026-09-23. **Autoridade:** todas as seis decisões foram expressamente aprovadas pelo responsável no pedido de correção controlada de 08 v0.1.0. São posteriores à rodada Q01–Q34, cuja origem individual/delegada continua registrada. Somente R6 autoriza promoção canônica; as demais especializam/corrigem 08. Nenhuma autoriza implementação.

| Mudança | Fonte normativa conferida | Decisão humana | Arquivos afetados |
|---|---|---|---|
| TTL encerra garantia; cleanup não muda resultado | DEC-059; 07 §9 | R1; corrige Q28 | 08 §§26–28, 31, 46; este registro |
| Bootstrap CSRF, Origin no login, contexto explícito | Fronteira web e sessões de 00–06; mecanismo futuro 09/10 | R2; corrige Q05/Q07/Q09/Q11 | 08 §§5, 10–14, 34, 44–46; este registro |
| Separar serviço de operação/readiness detalhada | 02 INT-004 e OPS-007; modelo 05 | R3; corrige Q22/Q25, exemplos Q21/Q23 | 08 §§5, 13, 23, 25, 41–45, 48; este registro |
| URI pública JWKS e cache preservado | DEC-031 | R4; corrige Q24 | 08 §§5, 13, 24, 42, 48; este registro |
| Resultado ambíguo, retry limitado, senha irrecuperável | DEC-049/058/059; 04; 06; 07 §§6/9/11 | R5; corrige Q09/Q12/Q29 | 08 §§14, 27–28, 34, 46; este registro |
| 4096 bytes ASCII do JWS final, humanos/serviço | DEC-052; REQ-FUN-071; 05 §11.2 | R6; corrige Q33 e aprova promoção | 00 v4.3.0; 01 v2.3.0; 05 v1.2.0; 08 §§32, 42–44, 46; este registro |
| Remissões, schemas e respostas por operação | Q01–Q34 corrigidas, representações existentes e 03/04/07 | Correções derivadas expressamente solicitadas, sem nova decisão material | 08 §§6.9, 9.4, 31, 34 |

Histórico: versão 1.1.0 incorpora R1–R6 e corrige a redação vigente das Q afetadas; a rodada original de 2026-09-23 não possuía versão explícita.

# 11. Relatório da correção documental controlada

## 11.1 Arquivos completos entregues e seções alteradas

Os próprios arquivos Markdown do projeto foram atualizados integralmente. Não foram entregues apenas patches e não foi criado artefato de implementação.

| Arquivo | Versão final e estado | Resumo e seções alteradas |
|---|---|---|
| `00-decisoes-canônicas.md` | 4.3.0, aprovado no escopo da promoção expressa | Metadados/histórico; `IAS-DEC-052`: limite numérico, medição do token completo, humanos/serviço, rejeição antes do commit, sem truncamento; 11/13 preservados |
| `01-requisitos-consolidados.md` | 2.3.0, aprovado no escopo da sincronização expressa | Metadados/histórico; `IAS-REQ-FUN-071`: substituída reserva do valor/método pela regra de DEC-052 |
| `05-modelo-de-autorizacao.md` | 1.2.0, aprovado no escopo da sincronização expressa | Metadados/histórico; §1; §11.2; critério AZ-017; encaminhamento Q47: orçamento já decidido, token completo e validação futura |
| `08-contratos-da-api.md` | 0.2.0, **proposto** | Metadados/histórico; §§2–3, 5, 6.9, 9.4, 10–11, 13–14 (novo §14.5), 23–28, 31–32, 34 (novos §§34.1–34.3), 41–46, 48–50: R1–R6, schemas, respostas, rastreabilidade e gate |
| Este registro, com sufixo `2026-09-23` | 1.1.0, rodadas registradas | Metadados; §§1–2; Q05/Q07/Q09/Q11/Q12/Q22–Q25/Q28/Q29/Q33; §§5, 7–9; novos §§10–11. Q01–Q34 distinguidas de R1–R6 |

A matriz mudança → fonte → decisão humana → arquivos está em §10. `02` não precisou de edição: seus atores foram preservados. O registro anterior sem sufixo e a análise histórica permanecem intactos.

## 11.2 Conferência cruzada efetuada

Antes da edição, foram localizados e conferidos título, versão e estado de 00–09 e o registro correto, além do documento-base `historico/IAS-arquitetura-proposta.md`. Todas as versões corresponderam às esperadas. A expressão “aprovado definitivamente” no cabeçalho de 07 v0.2.5 foi interpretada segundo seu histórico: aprovação documental, sem evidência executável.

| Parcela | Fontes confrontadas | Resultado documental |
|---|---|---|
| Instância, domínio, stack e autorização | 00/01; 02 atores; 03 entidades; 04 estados; 05 guardas; 06 arquitetura | Instância exclusiva, PostgreSQL, Go/net/http, ES256, validação local e fronteira de domínio preservados; nenhuma funcionalidade futura adicionada |
| TTL e limpeza | DEC-059; 06 §20; 07 §9 e cenário de espera por lock | Antes do vencimento: replay/conflito; após vencimento: nova operação permitida; linha expirada/purgada equivalentes; 07 intacto |
| Browser reaberto, login e contextos | DEC-032; 03/04 sessões; 06 fronteira web; R2 | 08 §§10–11/14.5 documentam cookie normal persistente → bootstrap com contexto/Origin → prova → refresh → access token em memória. Login exige Origin e não prova prévia |
| Refresh perdido | DEC-029/058; 04 renovação; 06 §19.1; 07 §§6/9/11; R5 | Resultado desconhecido; no máximo uma recuperação; sem sucessor reemitido; sem artefato utilizável, novo login; classificação interna permanece em 10 |
| Senha própria perdida | DEC-049/058/059; 04 efeitos; 06 transação; 07 idempotência | Mesmo endpoint/body/chave dentro da validade; replay seguro ou 409 de resultado irrecuperável; novo login com nova senha; autoridade atual preservada |
| JWT | DEC-052; REQ-FUN-071; 05 §11.2; R6 | Mesma regra de 4096 bytes ASCII do JWS compacto final; exclui Bearer/header/CRLF; sem truncamento; 13 valida e não escolhe |
| JWKS | DEC-031; 06 §18; R4 | `/v1/jwks`; somente material público; ETag/If-None-Match/304; max-age 300; atualização em kid desconhecido; rotação ordinária e retirada emergencial |
| Serviço e prontidão | DEC-034; 02 INT-004/OPS-007; 05 fronteira de serviço; R3 | POST service/token preservado; nenhum scope concreto fictício; prontidão detalhada pertence ao operador e depende de 11 |
| Abuso e auditoria | DEC-033/054/055/059/060; 07; somente 09 §§3–5 aprovados | Matriz HTTP preserva 429 nas operações administrativas/autenticação aplicáveis e falha fechada; não cria algoritmo ou quota nova; auditoria coordenada preservada |

## 11.3 Divergências adicionais e decisões necessárias

| Achado | Documentos/seções | Classificação e módulo | Impacto e tratamento |
|---|---|---|---|
| “Mesmo site” aparece como preferência em 08, embora seja exigência na fonte superior | 08 §35; 00 `IAS-DEC-032`; 06 §21 | Segurança / topologia web e CORS | A redação de 08 pode sugerir implantação fora do site permitido. Não foi alterada silenciosamente fora de R1–R6. Prevalece DEC-032; solicitar fechamento humano da correção dessa frase antes da aprovação de 08. Nenhuma topologia cross-site foi autorizada |
| Ausência versus null em metadados HTTP não tem decisão completa | 08 §§16/19/20 e §34.2; 03 atributos opcionais; 07 §§4–5 | Detalhe técnico / schemas de contas, papéis e capacidades | Nulabilidade física não define automaticamente request HTTP. Falta fechar null para limpeza de description, display_name e forma de representar ausência nos responses. Propriedades já determinadas foram explicitadas; essa parcela não foi completada por inferência |
| Limites e cardinalidade do conjunto de scopes não estão fechados | 08 §23/§34.2; 07 §7; Q21/Q22 corrigidas por R3 | Detalhe técnico com efeito de segurança / autenticação de serviço | Não presumir conjunto vazio como autorização irrestrita, nem inventar scope/integração. Comprimentos, cardinalidade e futuras operações concretas requerem fechamento especializado/aprovação explícita; mecanismo de autenticação permanece |

As lacunas de schemas acima não bloqueiam as correções R1–R6; impedem declarar o futuro OpenAPI integralmente fechado. Não houve divergência nova que exigisse alterar 07. A revisão final de 08 deve considerar esses achados.

## 11.4 Dependências ainda abertas

- `09/10`: mecanismo interno da prova CSRF, incluindo geração, digest, vínculo e rotação; política de senhas e fingerprint de idempotência no owner de segurança.
- `10`: classificação de concorrência/reuse, janela técnica, contenção, retenção e coordenação multi-tab; efeito de credencial disabled sobre sessões e catálogo de motivos de revogação.
- `11`: conteúdo, acesso e autenticação da prontidão detalhada; limites HTTP de proxy/server, provisionamento, credenciais e hardening operacional.
- `12`: schema, acesso e retenção de auditoria, preservada a coordenação já aprovada.
- `13`: validação executável de JWT próximo/acima de 4096 bytes, login, refresh, alterações de autorização, proxies/reverse proxies e ausência de truncamento; concorrência, falhas e conformidade futura.
- Responsável pelo contrato `08`: deliberações delimitadas em §11.3 e aprovação final humana posterior. Não foi criado nem completado qualquer documento 09–13.

## 11.5 Evidências das verificações realizadas

Verificações documentais locais em 2026-09-23:

1. Cópia de referência anterior à edição e hashes SHA-256 dos 15 documentos existentes. Comparação posterior: **somente os cinco arquivos autorizados alterados; dez arquivos intactos**, incluindo 02/03/04/06/07/09 e documento-base.
2. Busca literal em 08 e no registro corrigido: ausência do código de expiração removido, scope/rota de readiness de serviço, namespace antigo do JWKS e schema concreto das dependências operacionais removidas.
3. Catálogo de 08 contém **32 endpoints**, correspondentes às **32 linhas da matriz de responses** de §34.3; bootstrap incluído e endpoint operacional removido. Revisão da correspondência de método/seção/sucesso/segurança.
4. Conferência estrutural das remissões numéricas de 08, incluindo listas e intervalos: **82 destinos numéricos distintos identificados; nenhum destino inexistente**. Conferência textual dos destinos e das duas remissões solicitadas; corrigida também a remissão do catálogo de erros para a política de evolução (§33.5). Referências a outros documentos foram conferidas no seu contexto.
5. Parsing dos **36 exemplos JSON de 08** e **11 exemplos JSON do registro**: sintaxe válida. Fences balanceados e tabelas desses dois documentos com número consistente de colunas. Isso verifica exemplos documentais, não comportamento de software.
6. Comparação textual: **§38 de 08 integralmente preservado**, incluindo as 21 capacidades administrativas. Conferência dos diffs de 00/01/05: alterações limitadas ao orçamento, encaminhamentos correspondentes e metadados/histórico.
7. Presença dos schemas conceituais mínimos solicitados, com campos, presença/nulabilidade determinada, enums, limites conhecidos, respostas/headers/cookies e requisitos de segurança. Lacunas não decididas identificadas em §11.3, sem fingir completude.

Não foram executados testes de software, migrations, SQL, geração de OpenAPI, deploy, validação criptográfica ou validação de produção. Não existe evidência executável do IAS produzida nesta tarefa.

**Gate final:** 00/01/05 sincronizados com R6; registro sincronizado com R1–R6; 08 v0.2.0 continua **PROPOSTA**, disponível para nova revisão técnica humana/independente, com os achados adicionais explicitados. Aprovação final de 08 e aprovação integral de 09 não foram concedidas por esta correção.


# 12. Decisões finais após a revisão de 08 v0.2.0 — F1–F3

**Data:** 2026-09-23. **Aprovação humana:** as três decisões abaixo foram expressamente aprovadas pelo responsável pelo projeto em 2026-09-23. Correspondem a D1–D3 do pedido de correção final e são registradas como F1–F3 para distingui-las de Q01–Q34 e R1–R6. Não reabrem decisões anteriores nem autorizam implementação ou aprovação automática de 08.

**Histórico de versão:** registro 1.1.0 → 1.2.0; 08 v0.2.0 → v0.2.1. Os textos de §§1–11 permanecem como histórico, sem reescrever os achados antigos como se já estivessem resolvidos à época. A situação atual é a registrada abaixo.

## 12.1 F1 — Correção da topologia same-site

- **Problema/origem:** revisão final de 08 v0.2.0; §35 apresentava mesmo site como preferência, em divergência com `IAS-DEC-032` e 06 §21.
- **Decisão humana:** na V1, navegador e IAS devem operar no mesmo contexto de site, em origens HTTPS explicitamente permitidas. A V1 não suporta implantação web cross-site que exija `SameSite=None`.
- **Impacto documental:** correção da obrigação em 08 §35, com sincronização das remissões de §§3, 10–11, 44, 46, 49–50. Origens concretas continuam configuráveis por instância; hosts, reverse proxies, trusted proxies e configuração operacional permanecem nos owners especializados `09/11`.
- **Documentos afetados:** somente `08-contratos-da-api.md` e este registro.
- **Mudança canônica:** não. `IAS-DEC-032` não foi alterada; a redação especializada passa a refletir sua obrigação vigente.
- **Resultado:** achado de topologia de §11.3 encerrado documentalmente. Atributos dos cookies preservados.

## 12.2 F2 — Nullability e limpeza de metadados HTTP

- **Problema/origem:** lacuna contratual/OpenAPI identificada na revisão final de 08 v0.2.0 para `Account.display_name`, `Role.description` e `Capability.description`.
- **Decisão humana:** responses que definem esses campos mantêm sua presença estável (required e nullable): string quando há valor e `null` para ausência lógica, sem omissão do campo. Na criação, esses metadados são optional e nullable: omissão e `null` representam ausência de valor.
- **PATCH de description:** string atualiza; `null` limpa a descrição existente. Como é o único atributo editável dos dois PATCH previstos, `description` é required e nullable; body sem o campo, inclusive `{}`, é inválido (`422 validation_failed`), nunca “não alterar”.
- **String vazia:** `""` continua string, sujeita às validações já aprovadas; não equivale a null e não é convertida silenciosamente. Não se cria nova regra de conteúdo.
- **Impacto documental:** requests/responses em 08 §§16, 19–20; convenções e schemas em §§34.1–34.2; rastreabilidade, critérios e gate em §§44, 46, 49–50; pendência removida de §3. Limites de 200 caracteres para display_name e 512 para description quando string preservados.
- **Documentos afetados:** somente `08-contratos-da-api.md` e este registro.
- **Mudança canônica:** não. A nulabilidade física de 07 e as guardas de autorização de 05 permanecem intactas; a decisão fecha exclusivamente a representação/semântica HTTP.
- **Resultado:** achado de metadados de §11.3 encerrado documentalmente; `DescriptionPatchRequest` e representações conceituais sincronizados.

## 12.3 F3 — Estrutura genérica de scopes de serviço

- **Problema/origem:** lacuna estrutural de `ServiceTokenRequest.scopes` identificada na revisão final de 08 v0.2.0.
- **Decisão humana:** campo required, array não nulo, minItems 1, maxItems 32; itens string não nula e não vazia (minLength 1), maxLength 128 caracteres; comparação exata e case-sensitive; duplicatas inválidas (uniqueItems true); ordem sem significado semântico ou precedência de autorização.
- **Validação:** violação estrutural em JSON sintaticamente válido, inclusive duplicatas ou ausência de scopes, usa `422 validation_failed`, sem novo code. Scope solicitado desconhecido/não configurado ou não permitido ao `ServiceClient` continua usando `403 service_authorization_denied`, sem distinção pública desnecessária entre essas causas.
- **Ordem de resposta:** o servidor pode devolver scopes em ordem canônica; posição não concede autoridade.
- **Impacto documental:** 08 §§23.2/23.4, 32.2, 34.1–34.2 e encaminhamento de §41; rastreabilidade, critérios e gate em §§44, 46, 49–50; pendência removida de §3. A matriz de §34.3 já contém os códigos aplicáveis, preservados.
- **Documentos afetados:** somente `08-contratos-da-api.md` e este registro.
- **Catálogo concreto:** permanece delegado a `09/11`, assim como provisionamento, rotação/configuração de ServiceClient e aspectos operacionais/de segurança pertinentes. Não foi criado scope concreto, endpoint, wildcard, hierarquia, prefix matching, implicação ou derivação de capacidades humanas.
- **Mudança canônica:** não. Não altera persistência, sessão humana, audiência, orçamento JWT ou guardas de autenticação/autorização.
- **Resultado:** achado estrutural de scopes de §11.3 encerrado documentalmente; a estrutura não permanece em aberto, enquanto o catálogo concreto permanece delegado.

## 12.4 Gate vigente após F1–F3

As três pendências apontadas pela revisão final de 08 v0.2.0, registradas historicamente em §11.3, estão **encerradas documentalmente** por F1–F3. O encaminhamento para decisão sobre essas três matérias em §11.4 está satisfeito; as demais dependências reais de `09–13` permanecem.

`08-contratos-da-api.md` v0.2.1 está **PROPOSTO**, pronto para nova revisão final técnica independente e posterior apreciação/aprovação humana específica. F1–F3 não aprovam 08 automaticamente, não aprovam o restante de 09 e não autorizam código, handlers, SQL, migrations, OpenAPI final, deploy ou validação de software.

R1–R6 permanecem expressamente aprovadas e incorporadas. R6 já está promovida em `IAS-DEC-052`, com 00 v4.3.0, 01 v2.3.0 e 05 v1.2.0 sincronizados; esses arquivos não foram alterados nesta rodada. 07 v0.2.5 continua aprovado documentalmente; 09 v0.1.1-parcial mantém apenas sua parcela aprovada como normativa.


## 12.5 Conferência documental limitada desta rodada

Fontes consultadas antes da edição: documento-base histórico; 00 v4.3.0, 01 v2.3.0, 02–04 v2.1.1, 05 v1.2.0, 06 v1.1.1, 07 v0.2.5, 08 v0.2.0, 09 v0.1.1-parcial (somente a parcela aprovada como autoridade normativa) e este registro v1.1.0. Não foi identificada incompatibilidade que exigisse alterar fonte superior para aplicar F1–F3.

Verificações locais realizadas em 2026-09-23:

- Buscas textuais em todo 08 para topologia, null/ausência/limpeza, scopes, pendências e versões correntes; redação de preferência por same-site e reservas contratuais encerradas removidas.
- Conferência de criação, responses, dois PATCH e schemas: campos opcionais/nullable na criação, required/nullable nos responses definidos, description required/nullable nos PATCH, sem conversão de string vazia em null.
- Conferência de §23.2, §23.4, §32.2, §34.2 e §41: scopes com cardinalidade 1–32, itens de 1–128 caracteres, unicidade, comparação exata/case-sensitive e ordem sem semântica; 422 de validação e 403 de autorização preservados, sem novo código ou catálogo concreto.
- Confronto pontual com DEC-032, DEC-052, 07 e parcela aprovada de 09; comparação dos blocos de R1–R6 em 08: fronteira IAS/aplicação, tokens, catálogo de endpoints, autenticação/refresh, JWKS, idempotência e orçamento JWT preservados. Nenhuma alteração de persistência.
- Comparação literal do registro anterior: §§1–11 preservados integralmente. O bloco posterior F1–F3 e a nota de vigência distinguem os achados históricos de seu encerramento atual.
- Parsing dos 38 exemplos JSON de 08 e dos 11 exemplos do registro; conferência de fences e colunas de tabelas. São verificações dos documentos, não testes de software.
- Comparação SHA-256 com referência anterior à edição: somente 08 e este registro alterados; os outros 13 arquivos existentes permaneceram intactos, incluindo 00–07 e 09. Nenhum arquivo de implementação foi criado.

**Resultado:** as três decisões foram incorporadas sem mudança canônica ou inconsistência adicional identificada no escopo verificado. 08 v0.2.1 permanece proposto e aguarda nova revisão final e aprovação humana. Nenhum teste de software, migration, SQL, OpenAPI final ou deploy foi executado ou validado.


# 13. Aprovação final de 08-contratos-da-api.md

**Data:** 2026-09-23  
**Documento:** `08-contratos-da-api.md`  
**Versão aprovada:** 0.2.1  
**Estado:** aprovado documentalmente  
**Versão deste registro:** 1.2.1 — incremento editorial/histórico sobre 1.2.0, sem alteração de decisões anteriores.

## 13.1 Revisão final e ato humano de aprovação

O responsável informou que a revisão técnica independente final de 08 v0.2.1 concluiu **APTO PARA APROVAÇÃO DOCUMENTAL**, sem novos achados bloqueantes, regressões de contrato, divergências com fontes superiores, necessidade de nova rodada de decisões ou de alteração de `00–07` ou `09`. F1–F3 foram verificadas e consideradas corretamente incorporadas.

Após esse parecer, o responsável pelo projeto **aprovou expressamente `08-contratos-da-api.md` v0.2.1 como documento técnico em 2026-09-23**. Esta seção formaliza esse ato humano; não representa uma nova decisão técnica ou aprovação automática pelo executor.

Histórico decisório preservado:

```text
Q01–Q34 → rodada inicial
R1–R6 → correções pós-revisão
F1–F3 → fechamento das três últimas pendências
revisão técnica independente final → nenhum novo achado bloqueante
aprovação humana expressa → concedida em 2026-09-23
```

## 13.2 Gate final e limites da aprovação

```text
08-contratos-da-api.md v0.2.1
→ APROVADO DOCUMENTALMENTE

Ciclo documental de 08
→ ENCERRADO
```

Revisão cruzada, revisão independente, verificação de R1–R6 e F1–F3, correção dos achados e aprovação humana foram concluídas. Os critérios documentais foram satisfeitos e não há achado bloqueante conhecido no escopo do documento. Os gates de §§1–12 permanecem como histórico do processo concluído, não como solicitações de nova aprovação.

A aprovação estabelece o contrato HTTP externo documental da V1 do IAS. Não significa implementação concluída, OpenAPI gerado, handlers implementados, SQL escrito, migrations executadas, testes executados, segurança validada em runtime, deploy ou prontidão de produção. Nenhuma implementação é autorizada por essa aprovação.

09 v0.1.1-parcial permanece somente parcialmente aprovado; não há aprovação integral de 09. As dependências futuras continuam válidas e não invalidam o contrato aprovado:

| Documento | Encaminhamento preservado |
|---|---|
| 09 | segurança e ameaças — próxima etapa: conclusão documental |
| 10 | sessões, tokens e reautenticação, preservado o escopo vigente da V1 |
| 11 | provisionamento e configuração |
| 12 | observabilidade, auditoria e retenção |
| 13 | testes e validação |

Esta seção não declara esses documentos aprovados. O conteúdo técnico de 08 v0.2.1 e todas as decisões anteriores foram preservados; a versão de 08 não foi incrementada pela formalização da aprovação.
