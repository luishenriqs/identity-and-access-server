# Identity and Access Server — IAS

## 08 — Contratos da API

**Versão:** `0.4.1-proposta`  
**Data:** 2026-09-25  
**Status do documento:** Aprovado  
**Data de aprovação histórica anterior:** 2026-09-23  
**Documento anterior:** 07 v0.2.5 é a baseline histórica aprovada; 07 v0.3.0-proposta integra o pacote final sob o mesmo gate  
**Continuidade atual:** nova revisão global do pacote final 01–10, conforme `10` §14.4; o gate histórico para 09 permanece registrado em §49

**Registro da aprovação coordenada — 2026-09-25:** aprovado o conteúdo integral desta versão na baseline 01–10, sem alteração técnica. O identificador de versão revisado, inclusive o sufixo `-proposta`, é preservado para rastreabilidade e não indica o estado atual. Menções à proposta, à revisão ou à aprovação pendente nos registros anteriores documentam o ciclo encerrado; o estado vigente é **Aprovado**, conforme `10` §14.4. A aprovação abrange as especializações técnicas revisadas, sem reclassificá-las retroativamente como decisões humanas da rodada preparatória.

**Pacote final de sincronização — 2026-09-25:** Q01 foi incorporada em 01–09; Q07 em 08; CSRF e digest de refresh em 07/09. TTL de serviço e `expires_in` preservados. Esta versão está **Aprovada** por autorização expressa do responsável pelo projeto em 2026-09-25, após conclusão da revisão técnica independente com aprovação recomendada, conforme informado pelo responsável. A aprovação humana coordenada de 01–10 estabelece sua vigência documental conjunta; implementação não autorizada. Versões e evidências em `10` §§14.4–14.7.

**Registro histórico de REV-10-009/010 (2026-09-24; não descreve o pacote atual):** `0.3.0-proposta` é proposta, não aprovada. A versão anterior `0.2.1` e seus registros de aprovação permanecem históricos; não aprovam esta revisão. A sincronização de TTL de serviço está escrita no pacote 01 v2.4.0-proposta, 02 v2.2.0-proposta, 04 v2.2.0-proposta, 06 v1.2.0-proposta, 08 v0.3.0-proposta, 09 v1.1.0-proposta e 10 v0.3.0-proposta, subordinada a `00` v4.3.0, à consolidação proposta em `01` e a 10-Q02 humana. O fluxo obrigatório é: correção documental do pacote → revisão técnica do pacote completo → aprovação humana coordenada das versões alteradas → vigência conjunta. Até esse gate, as alterações não são baseline aprovada. Ver `10` §§14.4–14.6. As demais integrações de Q01, Q07, refresh e CSRF não são executadas nesta revisão; não há autorização de implementação.

### Histórico de versões

| Versão | Data | Síntese |
|---|---|---|
| `0.4.1-proposta` | 2026-09-25 | Parecer complementar: §§14.2/28.5 descrevem reapresentação de membro consumido na janela técnica, sem reconhecer legitimidade; rota, códigos, payloads, guardas e contenção preservados. Correção semântica contratual sob o mesmo gate coordenado. |
| `0.4.0-proposta` | 2026-09-25 | IAS-REV-GLOBAL-001–005: Q01 no contrato de disable e enum fechado Q07 na representação de sessão. Proposta sujeita a nova revisão global e aprovação humana coordenada; sem autorização de implementação. |
| `0.3.0-proposta` | 2026-09-24 | REV-10-009/010: TTL de serviço configurável de 1 a 10 min, padrão 5; expires_in inteiro em segundos de 60 a 600, padrão 300. Revisão semântica da restrição contratual, preservando estrutura da resposta e rotas. Proposta sujeita a revisão e aprovação humana coordenada; aprovação anterior não transferida. |
| 0.2.1 | 2026-09-23 | F1–F3 incorporadas: same-site obrigatório, nullability/limpeza de metadados HTTP e estrutura de scopes; R1–R6 preservadas. Revisão técnica independente final concluída, sem novos achados bloqueantes ou regressões de contrato. Expressamente aprovado documentalmente pelo responsável em 2026-09-23; conteúdo técnico e versão preservados, sem declaração de implementação. |
| 0.2.0 | 2026-09-23 | Correção documental R1–R6 expressamente aprovada; schemas, respostas e remissões explicitados. Documento permanece proposto, sem aprovação de implementação. |
| 0.1.0 | 2026-09-23 | Primeira versão completa proposta. |

---

## 1. Finalidade

Este documento define o contrato HTTP externo da V1 do Identity and Access Server — IAS.

Seu objetivo é transformar as decisões canônicas, requisitos, casos de uso, estados, modelo de autorização, arquitetura, esquema físico aprovado e rodada preparatória de decisões de API em uma especificação implementável e verificável.

Este documento estabelece:

- superfícies HTTP da V1;
- convenções de URI;
- métodos HTTP;
- autenticação exigida por superfície;
- headers contratuais;
- cookies contratuais;
- formatos JSON;
- requests e responses;
- status HTTP;
- códigos de erro estáveis;
- paginação;
- idempotência;
- comportamento após perda de resposta;
- representação de contas, papéis, capacidades e sessões;
- emissão de tokens humanos e de serviço;
- distribuição de JWKS;
- liveness e readiness;
- limites externos;
- compatibilidade dentro de `/v1`;
- critérios documentais de aceite do contrato.

O documento não autoriza implementação, SQL, migrations, deploy ou prontidão de produção.

---

## 2. Autoridade documental e fontes

A interpretação deste documento segue a precedência vigente do projeto:

```text
00-decisoes-canônicas.md
→ 01-requisitos-consolidados.md
→ documento especializado aplicável
→ backlog
→ plano mestre
→ README
→ documento-base histórico
```

Foram utilizados como fontes normativas e de contexto:

```text
historico/IAS-arquitetura-proposta.md
00-decisoes-canônicas.md
01-requisitos-consolidados.md
02-casos-de-uso-e-atores.md
03-entidades-e-relacionamentos.md
04-estados-e-transicoes.md
05-modelo-de-autorizacao.md
06-arquitetura-e-integracoes.md
07-esquema-do-banco.md
09-seguranca-e-ameacas.md — somente parcela já aprovada
historico/rodada-autorizacao-2026-09/rodada-de-decisoes-08.md
```

A rodada preparatória `08-Q01` a `08-Q34`, corrigida pelas decisões `08-R1` a `08-R6` expressamente aprovadas em 2026-09-23, é a fonte especializada imediata. Fontes conferidas antes da edição histórica de v0.2.1: 00 v4.2.1, 01 v2.2.1, 02–04 v2.1.1, 05–06 v1.1.1, 07 v0.2.5 aprovado documentalmente, 08 v0.1.0 proposto e 09 v0.1.1-parcial (somente §§3–5). Após R6, fontes então sincronizadas: 00 v4.3.0, 01 v2.3.0 e 05 v1.2.0.

Em caso de divergência entre este documento e decisão canônica vigente, prevalece a decisão canônica.

---

## 3. Estado e limites de aprovação

**Estado atual:** **Aprovado** em 2026-09-25 na baseline documental coordenada 01–10; vigência conjunta conforme `10` §14.4. Os registros de aprovações anteriores permanecem históricos; implementação não autorizada.

### Aprovação histórica de v0.2.1

A versão histórica `0.2.1` foi **aprovada documentalmente** por manifestação expressa do responsável pelo projeto em 2026-09-23, após parecer da revisão técnica independente final: **APTO PARA APROVAÇÃO DOCUMENTAL**.

O ciclo de elaboração/revisão foi concluído: revisão cruzada, revisão técnica independente, verificação de R1–R6 e F1–F3, correção dos achados e aprovação humana expressa. Não foram identificados novos achados bloqueantes, regressões de contrato, divergências com fontes superiores ou necessidade de nova rodada de decisões no escopo do documento.

As três pendências da revisão final de v0.2.0 foram encerradas documentalmente pelas decisões F1–F3, expressamente aprovadas pelo responsável em 2026-09-23 e registradas na seção 12 do registro da rodada: same-site obrigatório (§35), nullability/limpeza de metadados e estrutura de scopes (§34.2). R1–R6 permanecem incorporadas, sem reabertura; a aprovação dessas decisões não constituiu, por si, aprovação final de `08`. A aprovação documental final foi concedida posteriormente pelo ato humano específico registrado nesta seção.

A aprovação estabelece o contrato HTTP externo documental da V1 do IAS. Não aprova integralmente `09`, não autoriza implementação e não constitui evidência de que:

- endpoints foram implementados;
- OpenAPI foi gerado;
- migrations foram executadas;
- testes passaram;
- requisitos de segurança foram validados;
- performance foi medida;
- recuperação foi testada.

---

## 4. Fronteira de responsabilidade preservada

O contrato HTTP não altera a fronteira do produto.

### 4.1 Responsabilidade do IAS

O IAS é responsável por:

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

O IAS não cria endpoint para consultar ou decidir essas regras.

### 4.3 Composição da autorização

A autorização final continua sendo:

```text
sessão válida
AND conta habilitada
AND capacidade presente
AND política genérica satisfeita
AND regra de domínio satisfeita
```

O access token fornece somente a parcela estrutural pertencente ao IAS.

---

## 5. Superfícies HTTP da V1

A V1 organiza as rotas por natureza da superfície.

```text
/v1/auth/*
/v1/admin/*
/v1/service/*
/v1/jwks
/v1/health/*
```

### 5.1 `/v1/auth/*`

Destinada aos fluxos humanos:

- login;
- bootstrap CSRF;
- refresh;
- logout;
- alteração autenticada da própria senha.

Pode utilizar access token humano e, quando aplicável, cookie de renovação e proteção CSRF.

### 5.2 `/v1/admin/*`

Destinada à administração humana do IAS.

Exige access token humano de contexto administrativo e a capacidade estrutural específica da operação.

Identidade de serviço não concede acesso administrativo.

### 5.3 `/v1/service/*`

Destinada exclusivamente a comunicação servidor-servidor autenticada por `ServiceClient`.

Não é acessível ao navegador como fluxo normal de produto.

### 5.4 `/v1/jwks`

Destinada a material público não sensível de validação.

Endpoint público de JWKS na V1.

A existência deste endpoint não implica OpenID Connect, OAuth discovery ou metadata de provedor de identidade.

### 5.5 `/v1/health/*`

Destinada a liveness e readiness públicos minimizados.

Readiness detalhada é operacional: conteúdo, autenticação e mecanismo de acesso pertencem a `11`, sem uso implícito da credencial da aplicação consumidora.

---

## 6. Convenções HTTP globais

### 6.1 Protocolo

Produção exige HTTPS.

O contrato não define operação segura sobre HTTP claro.

### 6.2 Formato

Requests e responses de aplicação usam JSON.

```text
Content-Type: application/json
```

Erros estruturados usam:

```text
Content-Type: application/problem+json
```

JWKS usa:

```text
Content-Type: application/json
```

### 6.3 Nomes JSON

Campos JSON usam `snake_case`.

### 6.4 Timestamps

Timestamps externos usam UTC e representação RFC 3339.

Exemplo:

```text
2026-09-23T18:42:31Z
```

### 6.5 Identificadores

Identificadores externos são strings opacas.

O consumidor não deve inferir:

- UUIDv7;
- ordenação temporal;
- estrutura interna;
- shard;
- significado de bits.

### 6.6 Identificador principal

Regra:

```text
recurso principal
→ path
```

Exemplo:

```text
GET /v1/admin/accounts/{account_id}
```

### 6.7 Filtros e paginação

Regra:

```text
filtros
ordenação permitida
cursor
limit
→ query string
```

### 6.8 Dados da operação

Regra:

```text
dados de comando
atributos modificáveis
identificadores secundários da relação
→ request body
```

O identificador principal já presente no path não deve ser repetido no body.

### 6.9 Campos desconhecidos

Requests JSON rejeitam campos desconhecidos.

Responses podem evoluir aditivamente; clientes devem ignorar campos adicionais desconhecidos conforme §33.2.

---

## 7. Semântica dos métodos HTTP

### 7.1 `GET`

Usado para leitura.

`GET` não altera estado de negócio do IAS.

Auditoria obrigatória de leitura, quando aplicável, continua sendo efeito interno necessário antes da entrega da resposta.

### 7.2 `POST`

Usado para:

- criação de recurso;
- comando explícito;
- transição de estado;
- operação com efeitos compostos.

### 7.3 `PATCH`

Usado somente para atualização parcial de atributos explicitamente editáveis.

Na V1:

- `Role.description`;
- `Capability.description`.

`PATCH` não modifica arbitrariamente campos de estado.

### 7.4 `DELETE`

A V1 não usa `DELETE` como atalho para:

- revogar;
- desabilitar;
- comprometer;
- desativar;
- remover vínculo lógico que possua comando explícito.

Não existe exclusão administrativa física de contas, papéis ou capacidades na V1.

---

## 8. Semântica de sucesso

### 8.1 `201 Created`

Usado quando nova entidade externamente identificável é criada.

Quando houver URI pública estável:

```text
Location: <URI do recurso>
```

### 8.2 `200 OK`

Usado quando uma operação concluída devolve:

- recurso;
- representação atual;
- artefato;
- resultado útil.

### 8.3 `204 No Content`

Usado quando o comando foi concluído e nenhuma representação adicional é necessária.

Resposta `204` não possui body.

---

## 9. Headers contratuais

### 9.1 Headers IAS

A V1 define:

```text
X-Request-ID
X-CSRF-Token
Idempotency-Key
Idempotency-Replayed
```

### 9.2 Headers HTTP padrão utilizados

Quando aplicável:

```text
Authorization
Content-Type
Location
Retry-After
ETag
If-None-Match
Cache-Control
Set-Cookie
Cookie
```

### 9.3 `X-Request-ID`

O chamador pode enviar:

```text
X-Request-ID: <valor>
```

Regras:

- máximo de 128 caracteres ASCII seguros;
- não é credencial;
- não concede autorização;
- não pode transportar segredo;
- se ausente ou inválido, o IAS gera um valor;
- toda resposta devolve o `X-Request-ID` efetivamente utilizado.

Não existe `X-Correlation-ID` público separado na V1.

### 9.4 `Authorization`

Access tokens são apresentados como:

```text
Authorization: Bearer <access_token>
```

A emissão de token de serviço constitui exceção: a credencial de serviço é apresentada por HTTP Basic conforme §23.2.

---

## 10. Cookies de renovação

A V1 mantém cookies distintos para os contextos humano normal e administrativo. Navegador e IAS devem operar no mesmo contexto de site, em origens HTTPS explicitamente permitidas (§35). Os atributos dos cookies permanecem inalterados por F1.

### 10.1 Cookie normal

Nome contratual:

```text
__Secure-ias_normal_refresh
```

Atributos mínimos:

```text
HttpOnly
Secure
SameSite=Lax
Path=/v1/auth
```

O atributo `Domain` não é emitido, mantendo o cookie host-only.

O cookie normal é persistente conforme duração da sessão normal.

### 10.2 Cookie administrativo

Nome contratual:

```text
__Secure-ias_admin_refresh
```

Atributos mínimos:

```text
HttpOnly
Secure
SameSite=Lax
Path=/v1/auth
```

O atributo `Domain` não é emitido.

O cookie administrativo não deve persistir além da sessão do navegador.

### 10.3 Regras comuns

- refresh token nunca aparece em JSON;
- refresh token nunca aparece em URL;
- refresh token nunca é enviado à API consumidora;
- os dois cookies podem coexistir;
- coexistência não autoriza o servidor a escolher silenciosamente o contexto;
- bootstrap CSRF, refresh e logout exigem `context` explícito;
- alteração própria de senha seleciona sessão/contexto pelo access token da sessão autora e usa apenas o cookie correspondente, nunca pela ordem dos cookies.

Os detalhes criptográficos, família, reutilização e retenção permanecem em `10`.

---

## 11. Proteção CSRF e Origin no contrato

Refresh, logout e alteração própria de senha autenticados por cookie exigem:

```text
Origin presente e permitido
AND
X-CSRF-Token válido
```

O token CSRF é entregue fora do cookie.

Responses de login e refresh incluem:

```json
{
  "csrf_token": "..."
}
```

O cliente o apresenta em:

```text
X-CSRF-Token: <valor>
```

A prova CSRF é vinculada à sessão segundo mecanismo especializado de `09/10`.

`Referer` pode ser utilizado como defesa complementar, mas não substitui a regra contratual principal.

A lista exata de origens permitidas é configuração da instância, respeitando o mesmo contexto de site obrigatório de §35.

Login na topologia web V1 e bootstrap CSRF exigem `Origin` presente e permitido, mas não `X-CSRF-Token` prévio. Login ainda não possui sessão para vincular uma prova anterior; cria a sessão e entrega a prova após sucesso. Bootstrap usa o cookie do contexto explícito para obter nova prova (§14.5). Ausência ou divergência de Origin retorna `403 origin_not_allowed`, sem informar existência ou estado da conta/sessão. Geração, digest, vinculação e rotação interna da prova permanecem em `09/10`.

---

## 12. Access tokens humanos

### 12.1 Formato

Access token humano é JWT assinado via JWS com:

```text
alg = ES256
typ = at+jwt
kid = identificador da chave pública
```

O validador usa allowlist positiva de algoritmo.

### 12.2 Claims mínimos

Token humano contém pelo menos:

```text
iss
aud
sub
exp
iat
nbf
jti
sid
roles
capabilities
authorization_version
token_use
```

`token_use` possui valor:

```text
human
```

### 12.3 Contexto normal

Para contexto normal:

- `aud` deve corresponder à audiência configurada da API consumidora;
- `roles` contém apenas papéis que contribuem para a autorização normal;
- `capabilities` contém apenas capacidades estruturais efetivas da aplicação;
- arrays são ordenados e deduplicados.

### 12.4 Contexto administrativo

Para contexto administrativo:

- `aud` deve corresponder à audiência administrativa configurada do IAS;
- `roles` contém somente papéis que contribuem para a projeção administrativa;
- `capabilities` contém somente capacidades administrativas efetivas aplicáveis;
- uma sessão administrativa é distinta de sessão normal.

Um token de audiência normal não se torna administrativo por conter acidentalmente uma chave `ias.*`.

### 12.5 Duração

Duração padrão do access token humano:

```text
10 minutos
```

Clock skew máximo aceito:

```text
60 segundos
```

### 12.6 Conteúdo proibido

O token não contém:

- senha;
- refresh token;
- telefone;
- perfil de domínio;
- matrícula;
- pagamento;
- propriedade;
- endereço;
- segredo;
- hash;
- dados sensíveis sem necessidade.

---

## 13. Catálogo geral de endpoints

| Método | Rota | Autenticação principal | Finalidade |
|---|---|---|---|
| `POST` | `/v1/auth/login` | credencial humana + Origin presente e permitido | login |
| `POST` | `/v1/auth/csrf` | cookie do contexto explícito + Origin presente e permitido | bootstrap CSRF |
| `POST` | `/v1/auth/refresh` | cookie + Origin + CSRF | renovação |
| `POST` | `/v1/auth/logout` | cookie + Origin + CSRF | logout |
| `POST` | `/v1/auth/password/change` | token humano + cookie + Origin + CSRF | alterar própria senha |
| `POST` | `/v1/admin/accounts` | token administrativo | criar conta |
| `GET` | `/v1/admin/accounts/{account_id}` | token administrativo | consultar conta |
| `POST` | `/v1/admin/accounts/{account_id}/disable` | token administrativo | desabilitar conta |
| `POST` | `/v1/admin/accounts/{account_id}/credentials/password/replace` | token administrativo | substituir senha |
| `POST` | `/v1/admin/accounts/{account_id}/credentials/password/disable` | token administrativo | desabilitar credencial |
| `POST` | `/v1/admin/accounts/{account_id}/credentials/password/mark-compromised` | token administrativo | marcar comprometimento |
| `GET` | `/v1/admin/accounts/{account_id}/sessions` | token administrativo | listar sessões |
| `POST` | `/v1/admin/sessions/{session_id}/revoke` | token administrativo | revogar sessão |
| `POST` | `/v1/admin/accounts/{account_id}/sessions/revoke` | token administrativo | revogar sessões da conta |
| `POST` | `/v1/admin/roles` | token administrativo | criar papel |
| `GET` | `/v1/admin/roles` | token administrativo | listar papéis |
| `GET` | `/v1/admin/roles/{role_id}` | token administrativo | consultar papel |
| `PATCH` | `/v1/admin/roles/{role_id}` | token administrativo | alterar descrição |
| `POST` | `/v1/admin/roles/{role_id}/deactivate` | token administrativo | desativar papel |
| `POST` | `/v1/admin/capabilities` | token administrativo | criar capacidade |
| `GET` | `/v1/admin/capabilities` | token administrativo | listar capacidades |
| `GET` | `/v1/admin/capabilities/{capability_id}` | token administrativo | consultar capacidade |
| `PATCH` | `/v1/admin/capabilities/{capability_id}` | token administrativo | alterar descrição |
| `POST` | `/v1/admin/capabilities/{capability_id}/deactivate` | token administrativo | desativar capacidade |
| `POST` | `/v1/admin/accounts/{account_id}/roles/assign` | token administrativo | atribuir papel |
| `POST` | `/v1/admin/accounts/{account_id}/roles/remove` | token administrativo | remover papel |
| `POST` | `/v1/admin/roles/{role_id}/capabilities/assign` | token administrativo | associar capacidade |
| `POST` | `/v1/admin/roles/{role_id}/capabilities/remove` | token administrativo | remover capacidade |
| `POST` | `/v1/service/token` | credencial de serviço | emitir token de serviço |
| `GET` | `/v1/jwks` | pública | JWKS |
| `GET` | `/v1/health/live` | pública | liveness |
| `GET` | `/v1/health/ready` | pública | readiness minimizada |

Não existem na V1 endpoints públicos para:

- registro autônomo;
- convite;
- aprovação;
- recuperação de senha;
- verificação de e-mail;
- introspecção;
- reautenticação;
- MFA;
- provedores externos;
- busca geral de contas;
- exclusão física administrativa.

---

# 14. Autenticação humana

## 14.1 `POST /v1/auth/login`

### Objetivo

Autenticar por e-mail e senha e estabelecer sessão humana do contexto solicitado.

### Autenticação prévia

Não exige access token nem `X-CSRF-Token`. Na topologia web V1, exige `Origin` presente e permitido, com rejeição da ausência ou divergência (`403 origin_not_allowed`). Essa verificação não distingue existência de conta.

### Request

```json
{
  "email": "user@example.com",
  "password": "correct horse battery staple",
  "context": "normal"
}
```

Campos:

| Campo | Obrigatório | Regra |
|---|---:|---|
| `email` | sim | único identificador de login da V1 |
| `password` | sim | credencial em texto claro apenas durante a operação |
| `context` | sim | `normal` ou `administrative` |

Não existe `remember_me`.

### Processamento

O IAS:

1. aplica controles de abuso;
2. normaliza o e-mail conforme regra vigente;
3. valida credencial e aptidão da conta;
4. valida se o contexto solicitado pode ser estabelecido;
5. cria sessão distinta para o contexto;
6. cria família de renovação;
7. emite access token;
8. cria prova CSRF;
9. registra auditoria obrigatória;
10. somente depois entrega resposta.

### Sucesso

```text
200 OK
```

Exemplo:

```json
{
  "access_token": "<jwt>",
  "token_type": "Bearer",
  "expires_in": 600,
  "csrf_token": "<opaque>",
  "session": {
    "id": "<opaque_id>",
    "context": "normal",
    "idle_expires_at": "2026-10-23T18:42:31Z",
    "absolute_expires_at": "2026-12-22T18:42:31Z"
  }
}
```

Além do JSON, o IAS emite o cookie correspondente ao contexto.

### Falha resistente a enumeração

Casos como:

- conta inexistente;
- senha incorreta;
- conta não apta;
- credencial não apta;

retornam externamente a mesma classe:

```text
401 Unauthorized
code = authentication_failed
```

O detalhe humano é genérico.

### Rate limit

```text
429 Too Many Requests
code = rate_limited
```

`Retry-After` pode ser incluído quando isso não enfraquecer a resistência à enumeração.

---

## 14.2 `POST /v1/auth/refresh`

### Objetivo

Rotacionar o mecanismo de renovação e emitir novo access token sem nova senha.

### Request

```json
{
  "context": "normal"
}
```

Campos:

| Campo | Obrigatório | Regra |
|---|---:|---|
| `context` | sim | `normal` ou `administrative` |

O refresh token é lido exclusivamente do cookie correspondente.

### Proteções obrigatórias

```text
cookie válido
Origin permitido
X-CSRF-Token válido
```

### Sucesso

```text
200 OK
```

```json
{
  "access_token": "<jwt>",
  "token_type": "Bearer",
  "expires_in": 600,
  "csrf_token": "<opaque>",
  "session": {
    "id": "<opaque_id>",
    "context": "normal",
    "idle_expires_at": "2026-10-23T18:42:31Z",
    "absolute_expires_at": "2026-12-22T18:42:31Z"
  }
}
```

O IAS emite novo cookie quando houver rotação.

### Falha geral

```text
401 Unauthorized
code = refresh_failed
```

Não expor se a causa específica foi:

- sessão expirada;
- conta não apta;
- família revogada;
- membro inválido;
- estado de segurança incompatível.

### Reapresentação de membro consumido dentro da janela técnica

Quando o membro apresentado já estiver consumido, ainda for identificável e sua reapresentação satisfizer as demais guardas aplicáveis, o intervalo desde `consumed_at` determina a classificação técnica de `10` §6.2. Dentro da janela proposta de cinco segundos (`0 <= agora - consumed_at <= 5 segundos`), respeitado o máximo de `IAS-DEC-029`, retornar:

```text
409 Conflict
code = refresh_conflict
```

Essa classificação **não comprova legitimidade**: o IAS não distingue, apenas pelo intervalo, uma concorrência legítima de um atacante com os artefatos necessários que supere as demais guardas. Não emitir novo access token, cookie de refresh ou prova CSRF; não reemitir o predecessor nem o sucessor. Não revogar somente por essa reapresentação dentro da janela, preservando controles independentes de abuso e auditoria. Fora dela, reuse confirmado segue a contenção de `10` §6.2; não criar nova resposta pública nem dispensar falhas gerais/guardas de §14.2.

A classificação interna de reuse, janela de concorrência e contenção pertence a `10`. O comportamento externo após falha de transporte está em §28.5: resultado desconhecido e no máximo uma tentativa controlada de recuperação, sem loop automático.

---

## 14.3 `POST /v1/auth/logout`

### Objetivo

Encerrar a sessão humana do contexto explicitamente informado.

### Request

```json
{
  "context": "normal"
}
```

### Proteções

```text
cookie aplicável
Origin permitido
X-CSRF-Token válido
```

### Sucesso

```text
204 No Content
```

O IAS envia `Set-Cookie` expirando o cookie correspondente.

Após validação do envelope de segurança, logout repetido converge para `204` quando:

- a sessão já foi revogada;
- a sessão já expirou;
- o cookie já não referencia membro utilizável.

Isso não reabre nem recria sessão.

Falhas de Origin ou CSRF permanecem erro e não são mascaradas como sucesso.

---

## 14.4 `POST /v1/auth/password/change`

### Objetivo

Alterar a própria senha preservando somente a sessão autora conforme política já aprovada.

### Autenticação

Exige:

```text
access token humano da sessão autora
refresh cookie da sessão autora
Origin permitido
X-CSRF-Token válido
Idempotency-Key
```

### Request

```json
{
  "current_password": "...",
  "new_password": "..."
}
```

### Sucesso

```text
200 OK
```

```json
{
  "access_token": "<jwt>",
  "token_type": "Bearer",
  "expires_in": 600,
  "csrf_token": "<opaque>",
  "session": {
    "id": "<opaque_id>",
    "context": "normal",
    "idle_expires_at": "...",
    "absolute_expires_at": "..."
  }
}
```

A resposta inclui o novo cookie de renovação da sessão autora.

### Efeitos

A efetivação deve respeitar a transação já aprovada:

```text
novo verificador
+ mesma Session autora
+ mesma RefreshTokenFamily
+ membro corrente consumido
+ exatamente um sucessor
+ demais sessões revogadas conforme política
+ auditoria
```

### Resposta perdida

Falha de transporte deixa resultado desconhecido. Dentro do TTL, o cliente pode repetir mesmo endpoint, mesmo body e mesma `Idempotency-Key`, sujeito à autoridade atual. Se não houve commit, pode executar normalmente; se houve e o resultado seguro é recuperável, devolver replay. Se o efeito confirmou e o segredo é irrecuperável, `409 idempotency_result_unrecoverable`: limpar estado local e solicitar novo login com a nova senha, sem reverter efeito nem reemitir segredo (§28.4).

---

## 14.5 `POST /v1/auth/csrf`

### Objetivo e request

Recuperar a prova CSRF perdida da memória após nova aba ou reabertura do navegador, usando o refresh cookie persistente ainda existente.

```json
{"context": "normal"}
```

`CsrfBootstrapRequest` exige `context`, string não nula com enum fechado `normal | administrative`. Não há escolha implícita, mesmo com os dois cookies presentes. O navegador envia automaticamente o cookie correspondente de §10; exige `Origin` presente e permitido. Não exige access token, prova `X-CSRF-Token` prévia nem `Idempotency-Key`.

### Sucesso e limites

`200 OK`, `Content-Type: application/json`, schema `CsrfBootstrapResponse`:

```json
{"csrf_token": "<opaque>"}
```

Somente a prova é devolvida. Não rotaciona refresh token, não emite access token, não altera categoria de sessão nem retorna metadados sensíveis da sessão. Não emite novo cookie de refresh. Algoritmo, digest, geração, vinculação e rotação interna pertencem a `09/10`.

### Falhas

`403 origin_not_allowed` para Origin ausente/divergente. Cookie ausente, inválido ou contexto sem sessão utilizável retornam a mesma classe genérica `401 authentication_failed`, sem distinguir estado, existência de sessão ou causa interna. Requests inválidos e falhas de disponibilidade seguem a matriz específica de §34.3; não há `csrf_validation_failed` por falta de prova prévia neste endpoint.

### Fluxo completo

```text
nova aba / browser reaberto
→ nenhum access token ou prova CSRF em memória
→ POST /v1/auth/csrf
  Cookie: __Secure-ias_normal_refresh=<refresh persistente>
  Origin: origem permitida
  body: {"context":"normal"}
→ 200 {"csrf_token":"<opaque>"}
→ POST /v1/auth/refresh
  Cookie: __Secure-ias_normal_refresh=<refresh>
  Origin: origem permitida
  X-CSRF-Token: <prova obtida>
  body: {"context":"normal"}
→ novo access token em memória e cookie rotacionado
```

Para contexto administrativo, selecionar explicitamente `administrative` e seu cookie; o bootstrap não torna esse cookie persistente. Sem cookie/sessão utilizável, retornar ao login. Access token não é persistido em `localStorage` ou `sessionStorage`. Coordenação entre abas permanece em `10`.

---

# 15. Administração — regras comuns

Toda rota `/v1/admin/*` exige:

1. access token humano;
2. audiência administrativa correta;
3. sessão administrativa aplicável;
4. conta atualmente apta;
5. capacidade específica;
6. guardas de autoridade;
7. guardas de estado do alvo;
8. preservação do último administrador quando aplicável;
9. auditoria durável antes da resposta.

A presença de capacidade no token não substitui as validações atuais exigidas pelo modelo de autorização.

Para evitar oracle de existência:

```text
autorizar a operação
→ depois localizar/revelar o alvo
```

Quando o solicitante não possui autoridade, a API não confirma se o alvo existe.

---

# 16. Administração de contas

## 16.1 `POST /v1/admin/accounts`

### Capacidade

```text
ias.accounts.create
```

Papéis iniciais também exigem:

```text
ias.account_roles.assign
```

e todas as guardas de autoridade aplicáveis.

### Idempotência

Obrigatório:

```text
Idempotency-Key
```

### Request

```json
{
  "email": "user@example.com",
  "display_name": "User Example",
  "initial_password": "...",
  "role_ids": [
    "<role_id>"
  ]
}
```

`display_name` e `role_ids` são opcionais. Para `display_name`, omissão ou `null` na criação representam ausência lógica de valor; string existente segue as validações já aprovadas. Na `AccountRepresentation`, `display_name` é required e nullable: string quando há valor e `null` quando não há; não omitir o campo. String vazia (`""`) continua string e não é convertida silenciosamente em `null`.

O cliente não controla livremente:

- `creation_origin`;
- `account_status`;
- `verification_status`;
- `approval_status`;
- `must_change_password`;
- `authorization_version`.

Na V1, esses valores seguem a política já aprovada.

### Sucesso

```text
201 Created
Location: /v1/admin/accounts/{account_id}
```

Exemplo de response:

```json
{
  "id": "<account_id>",
  "email": "user@example.com",
  "display_name": "User Example",
  "creation_origin": "administrator",
  "account_status": "active",
  "verification_status": "not_required",
  "approval_status": "not_required",
  "must_change_password": false,
  "credential_status": "active",
  "authorization_version": 1,
  "roles": [
    {
      "id": "<role_id>",
      "name": "member",
      "status": "active"
    }
  ],
  "capabilities": [
    "courses.read"
  ],
  "created_at": "...",
  "updated_at": "..."
}
```

A senha inicial nunca é retornada.

---

## 16.2 `GET /v1/admin/accounts/{account_id}`

### Capacidade

```text
ias.accounts.read
```

### Sucesso

```text
200 OK
```

A representação segue `AccountRepresentation`.

Não existe endpoint de listagem geral ou pesquisa geral de contas na V1.

### `AccountRepresentation`

`display_name` sempre integra esta representação como `string | null`, inclusive nos responses de criação e consulta. A ausência lógica é `null`; o campo não é omitido.

```json
{
  "id": "<account_id>",
  "email": "user@example.com",
  "display_name": "User Example",
  "creation_origin": "administrator",
  "account_status": "active",
  "verification_status": "not_required",
  "approval_status": "not_required",
  "must_change_password": false,
  "credential_status": "active",
  "authorization_version": 3,
  "roles": [
    {
      "id": "<role_id>",
      "name": "member",
      "status": "active"
    }
  ],
  "capabilities": [
    "courses.read"
  ],
  "created_at": "...",
  "updated_at": "..."
}
```

A representação nunca contém:

- `normalized_email`;
- verifier;
- hash;
- refresh token;
- segredo;
- cookies;
- dados de domínio.

---

## 16.3 `POST /v1/admin/accounts/{account_id}/disable`

### Capacidade

```text
ias.accounts.disable
```

### Request

Sem body.

### Sucesso

```text
204 No Content
```

A desabilitação aplica os efeitos obrigatórios já definidos, incluindo revogações pertinentes.

Uma conta desabilitada não é excluída.

---

# 17. Administração de credenciais

## 17.1 Substituir senha

```text
POST /v1/admin/accounts/{account_id}/credentials/password/replace
```

### Capacidade

```text
ias.credentials.replace
```

### Idempotência

Obrigatório:

```text
Idempotency-Key
```

### Request

```json
{
  "new_password": "..."
}
```

### Sucesso

```text
204 No Content
```

A senha não é retornada.

A substituição revoga todas as sessões do alvo conforme decisão vigente.

---

## 17.2 Desabilitar credencial

```text
POST /v1/admin/accounts/{account_id}/credentials/password/disable
```

### Capacidade

```text
ias.credentials.disable
```

### Request

Sem body.

### Sucesso

```text
204 No Content
```

Repetição sobre credencial já `disabled` converge para sucesso quando a operação continua autorizada.

A decisão humana 10-Q01 encerrou Q46: a transição administrativa `active → disabled` da credencial de senha revoga todas as sessões ativas da conta, normais e administrativas, e suas `RefreshTokenFamily`, impede novos logins e refreshes e confirma credencial, revogações e auditoria obrigatória na mesma transação PostgreSQL. Não altera `account_status`; access tokens já emitidos podem continuar aceitos pela validação local da aplicação consumidora até `exp`. O estado e o motivo `credential_disabled` permanecem distintos de `compromised`/`credential_compromised`. Ver `10` §8.1; integração proposta sob o gate coordenado. Sucesso 204 confirma o efeito inteiro; falha de efeito obrigatório impede sucesso, usando somente as classes de erro já contratadas. A repetição autorizada converge sem reativar sessão ou família. Não se exige capacidade separada de revogação para este efeito obrigatório; permanecem autoridade, último administrador e demais guardas da operação ordinária.

---

## 17.3 Marcar credencial comprometida

```text
POST /v1/admin/accounts/{account_id}/credentials/password/mark-compromised
```

### Capacidade

```text
ias.credentials.mark_compromised
```

### Request

Sem body.

### Sucesso

```text
204 No Content
```

A contenção obrigatória já definida deve ser aplicada.

Repetição sobre estado já comprometido converge para sucesso quando as guardas continuam satisfeitas.

---

# 18. Administração de sessões

## 18.1 Listar sessões de uma conta

```text
GET /v1/admin/accounts/{account_id}/sessions
```

### Capacidade

```text
ias.sessions.read
```

### Query

```text
cursor=<opaque>
limit=<1..100>
```

### Sucesso

```text
200 OK
```

```json
{
  "items": [
    {
      "id": "<session_id>",
      "context": "normal",
      "created_at": "...",
      "last_used_at": "...",
      "idle_expires_at": "...",
      "absolute_expires_at": "...",
      "revoked_at": null,
      "revocation_reason": null
    }
  ],
  "next_cursor": null
}
```

A representação de sessão segue §34.2: revoked_at/revocation_reason são required e nullable, ambos nulos ou preenchidos; o enum fechado completo de onze motivos está definido nessa seção. O exemplo acima representa ausência de revogação; expiração temporal sozinha mantém o par nulo.

Dados técnicos de origem só podem ser expostos se já pertencentes à representação administrativa minimizada aprovada. Este documento não promove metadados operacionais adicionais.

### Ordenação

Determinística por:

```text
created_at
id
```

---

## 18.2 Revogar uma sessão

```text
POST /v1/admin/sessions/{session_id}/revoke
```

### Capacidade

```text
ias.sessions.revoke
```

### Request

Sem body.

### Sucesso

```text
204 No Content
```

Repetição após revogação já efetivada converge para sucesso quando não cria oracle proibido.

---

## 18.3 Revogar sessões por conta

```text
POST /v1/admin/accounts/{account_id}/sessions/revoke
```

### Capacidade

```text
ias.sessions.revoke_all
```

### Request

```json
{
  "scope": "all"
}
```

Valores admitidos:

```text
all
normal
administrative
```

### Sucesso

```text
204 No Content
```

---

# 19. Administração de papéis

## 19.1 `POST /v1/admin/roles`

### Capacidade

```text
ias.roles.create
```

Se `capability_ids` for informado, também exige:

```text
ias.role_capabilities.assign
```

### Idempotência

`Idempotency-Key` obrigatório.

### Request

```json
{
  "name": "content_manager",
  "description": "Gerencia conteúdo estrutural",
  "capability_ids": [
    "<capability_id>"
  ]
}
```

`description` e `capability_ids` são opcionais. Omitir `description` ou enviar `null` na criação representa ausência de valor. Nos responses de papel que incluem descrição (criação, consulta, listagem e PATCH), `description` é required e nullable: string quando há valor, `null` quando não há; nunca omitir por ausência lógica. String vazia não é convertida silenciosamente em `null`.

`name` deve satisfazer:

```text
[a-z][a-z0-9_]{0,63}
```

O nome é imutável após criação.

### Sucesso

```text
201 Created
Location: /v1/admin/roles/{role_id}
```

```json
{
  "id": "<role_id>",
  "name": "content_manager",
  "description": "Gerencia conteúdo estrutural",
  "status": "active",
  "capabilities": [
    {
      "id": "<capability_id>",
      "key": "content.read",
      "status": "active",
      "is_product_catalog": false
    }
  ],
  "created_at": "...",
  "updated_at": "..."
}
```

---

## 19.2 `GET /v1/admin/roles`

### Capacidade

```text
ias.roles.read
```

### Query

```text
cursor
limit
status
```

`status`, quando informado, admite:

```text
active
inactive
```

### Sucesso

```json
{
  "items": [
    {
      "id": "<role_id>",
      "name": "content_manager",
      "description": "...",
      "status": "active",
      "created_at": "...",
      "updated_at": "..."
    }
  ],
  "next_cursor": null
}
```

Não retorna titulares do papel.

---

## 19.3 `GET /v1/admin/roles/{role_id}`

### Capacidade

```text
ias.roles.read
```

### Sucesso

```text
200 OK
```

A resposta inclui as capacidades associadas ao papel.

---

## 19.4 `PATCH /v1/admin/roles/{role_id}`

### Capacidade

```text
ias.roles.update_description
```

### Request

Único campo editável:

```json
{
  "description": "Nova descrição"
}
```

`description` é obrigatório neste PATCH e aceita `string | null`. String atualiza a descrição; `null` limpa a descrição existente:

```json
{"description": null}
```

Body sem `description` (inclusive `{}`) é inválido: `422 validation_failed`, conforme a validação semântica já existente. Não significa “não alterar”. String vazia (`""`) continua string, sujeita às regras de validação aplicáveis, sem conversão silenciosa para `null`. O response mantém `description` presente e retorna `null` após limpeza. As guardas de autoridade e as restrições do catálogo reservado permanecem vigentes.


`name` e `status` não são editáveis por este endpoint.

### Sucesso

```text
200 OK
```

Retorna a representação atualizada do papel.

---

## 19.5 Desativar papel

```text
POST /v1/admin/roles/{role_id}/deactivate
```

### Capacidade

```text
ias.roles.deactivate
```

### Sucesso

```text
204 No Content
```

Não existe reativação na V1.

---

# 20. Administração de capacidades

## 20.1 `POST /v1/admin/capabilities`

### Capacidade

```text
ias.capabilities.create
```

### Idempotência

`Idempotency-Key` obrigatório.

### Request

```json
{
  "key": "courses.read",
  "description": "Permite a operação estrutural de leitura de cursos"
}
```

`description` é opcional na criação: omissão e `null` representam ausência de valor. Nos responses de capacidade que incluem descrição (criação, consulta, listagem e PATCH), `description` é required e nullable: string quando há valor e `null` quando não há, sem omitir o campo. String vazia não é convertida silenciosamente em `null`.

### Regra de chave

A chave:

- possui até 128 caracteres;
- usa segmentos iniciados por letra minúscula;
- usa letras minúsculas, números e `_` dentro de segmentos;
- separa segmentos por `.`;
- não é normalizada silenciosamente;
- é imutável;
- permanece única inclusive após desativação.

O primeiro segmento:

```text
ias
```

é reservado ao catálogo administrativo versionado do produto.

### Sucesso

```text
201 Created
Location: /v1/admin/capabilities/{capability_id}
```

---

## 20.2 `GET /v1/admin/capabilities`

### Capacidade

```text
ias.capabilities.read
```

### Query

```text
cursor
limit
status
```

`status` admite `active` ou `inactive`.

A listagem inclui definições reservadas do produto.

### Sucesso

```json
{
  "items": [
    {
      "id": "<capability_id>",
      "key": "ias.accounts.read",
      "description": "...",
      "status": "active",
      "is_product_catalog": true,
      "created_at": "...",
      "updated_at": "..."
    }
  ],
  "next_cursor": null
}
```

---

## 20.3 `GET /v1/admin/capabilities/{capability_id}`

### Capacidade

```text
ias.capabilities.read
```

### Sucesso

`200 OK` com representação completa da definição.

---

## 20.4 `PATCH /v1/admin/capabilities/{capability_id}`

### Capacidade

```text
ias.capabilities.update_description
```

### Request

```json
{
  "description": "Nova descrição"
}
```

`description` é obrigatório neste PATCH e aceita `string | null`. String atualiza a descrição; `null` limpa a descrição existente:

```json
{"description": null}
```

Body sem `description` (inclusive `{}`) é inválido: `422 validation_failed`, conforme a validação semântica já existente. Não significa “não alterar”. String vazia (`""`) continua string, sujeita às regras de validação aplicáveis, sem conversão silenciosa para `null`. O response mantém `description` presente e retorna `null` após limpeza. As guardas de autoridade e as restrições do catálogo reservado permanecem vigentes.


Não permite alterar:

- `key`;
- `status`;
- `is_product_catalog`.

Definições `is_product_catalog = true` não podem ser editadas localmente.

### Sucesso

```text
200 OK
```

---

## 20.5 Desativar capacidade

```text
POST /v1/admin/capabilities/{capability_id}/deactivate
```

### Capacidade

```text
ias.capabilities.deactivate
```

### Sucesso

```text
204 No Content
```

Capacidades reservadas do produto não podem ser desativadas localmente.

Não existe reativação na V1.

---

# 21. Vínculos estruturais

## 21.1 Atribuir papel à conta

```text
POST /v1/admin/accounts/{account_id}/roles/assign
```

### Capacidade

```text
ias.account_roles.assign
```

### Request

```json
{
  "role_id": "<role_id>"
}
```

### Sucesso

```text
204 No Content
```

Vínculo já existente é no-op idempotente quando todas as guardas atuais permitem a operação.

---

## 21.2 Remover papel da conta

```text
POST /v1/admin/accounts/{account_id}/roles/remove
```

### Capacidade

```text
ias.account_roles.remove
```

### Request

```json
{
  "role_id": "<role_id>"
}
```

### Sucesso

```text
204 No Content
```

Remoção já efetivada é no-op idempotente quando isso não viola regras de disclosure.

A proteção do último administrador permanece obrigatória.

---

## 21.3 Associar capacidade a papel

```text
POST /v1/admin/roles/{role_id}/capabilities/assign
```

### Capacidade

```text
ias.role_capabilities.assign
```

### Request

```json
{
  "capability_id": "<capability_id>"
}
```

### Sucesso

```text
204 No Content
```

---

## 21.4 Remover capacidade de papel

```text
POST /v1/admin/roles/{role_id}/capabilities/remove
```

### Capacidade

```text
ias.role_capabilities.remove
```

### Request

```json
{
  "capability_id": "<capability_id>"
}
```

### Sucesso

```text
204 No Content
```

As exceções aprovadas para remoção de vínculos envolvendo elementos inativos permanecem válidas.

---

# 22. Paginação

A V1 utiliza apenas paginação por cursor.

### 22.1 Query

```text
cursor=<opaque>
limit=<integer>
```

### 22.2 Limites

```text
limit padrão = 50
limit máximo = 100
```

### 22.3 Response

```json
{
  "items": [],
  "next_cursor": null
}
```

`next_cursor = null` indica fim da coleção.

### 22.4 `total_count`

A V1 não retorna `total_count` por padrão.

### 22.5 Cursor

Cursor é:

- opaco;
- no máximo 2048 caracteres;
- não deve ser interpretado pelo cliente;
- não é identificador de autorização.

### 22.6 Ordenação

Listagens possuem ordenação determinística definida pelo endpoint.

A V1 não expõe linguagem genérica de ordenação.

---

# 23. Autenticação de serviço

## 23.1 Princípios

`ServiceClient`:

- não é usuário humano;
- não possui sessão humana;
- não recebe capacidades administrativas `ias.*` por implicação;
- utiliza credencial exclusiva de servidor;
- recebe token curto de serviço;
- opera somente nos escopos e audiências explicitamente permitidos.

---

## 23.2 `POST /v1/service/token`

### Credencial

O cliente apresenta:

```text
Authorization: Basic base64(client_id:client_secret)
```

sobre HTTPS.

O segredo:

- não vai em query string;
- não vai no browser;
- não vai em log;
- não é devolvido.

### Request

```json
{
  "audience": "configured-service-audience",
  "scopes": [
    "<scope explicitamente aprovado>"
  ]
}
```

Os valores de audiência e scope acima são marcadores de forma, não novas integrações ou scopes autorizados. F3 fecha somente a estrutura de `ServiceTokenRequest.scopes`:

| Propriedade | Regra aprovada |
|---|---|
| Presença e tipo | required; array não nulo |
| Cardinalidade | minItems 1; maxItems 32 |
| Itens | string não nula, minLength 1; maxLength 128 caracteres |
| Comparação | exata e case-sensitive |
| Duplicatas | inválidas; uniqueItems true |
| Ordem | sem significado semântico ou precedência de autorização |

Campo ausente, array vazio, quantidade fora de 1–32, item nulo/não string/vazio/acima de 128 caracteres ou duplicatas são erros de validação do request: `422 validation_failed` quando o JSON é sintaticamente válido. Não criar novo code. Comparação case-sensitive não concede autorização a uma variante de caixa: o valor exato ainda deve ser conhecido/configurado e permitido ao cliente. O servidor pode devolver scopes em ordem canônica.

Catálogo concreto, provisionamento, rotação/configuração de `ServiceClient` e detalhes operacionais/de segurança continuam em `09/11`. Nenhum scope concreto, wildcard, hierarquia, prefix matching ou implicação é criado; capacidades humanas não se tornam scopes.

### Validação

O IAS verifica coordenadamente:

- `client_id`;
- credencial corrente;
- estado do cliente;
- audiência permitida;
- conjunto de escopos permitidos;
- controles de abuso.

### Sucesso

```text
200 OK
```

```json
{
  "access_token": "<jwt>",
  "token_type": "Bearer",
  "expires_in": 300,
  "audience": "configured-service-audience",
  "scopes": [
    "<scope explicitamente aprovado>"
  ]
}
```

**Semântica de `expires_in` — REV-10-010:** o exemplo usa a configuração padrão. O campo permanece inteiro e informa, em segundos, o TTL efetivamente emitido do token de serviço, coerente com sua expiração. A faixa permitida é **60 a 600 segundos, inclusive**; **300** corresponde ao padrão de cinco minutos, não a uma constante obrigatória. Exemplos: TTL de 1 minuto → `60`; 5 minutos → `300`; 10 minutos → `600`. Clock skew de validação não é somado a `expires_in` nem altera o TTL emitido.

Esta é uma **revisão semântica da restrição de um campo do contrato público** anteriormente descrito com duração fixa de cinco minutos, não apenas ajuste editorial. Rotas, campos, tipos, obrigatoriedade, nullability, códigos HTTP, claims e scopes permanecem iguais. Consumidores não podem pressupor `expires_in = 300`: devem interpretar o valor devolvido. A revisão técnica do pacote deve avaliar esse impacto; não se declara compatibilidade de consumidores existentes nem se dispensa `IAS-DEC-042`/§33 para eventual evolução de contrato implantado. A vigência depende da aprovação humana coordenada de `10` §14.4; esta correção documental não autoriza rollout.

### Erro de credencial

```text
401 Unauthorized
code = service_authentication_failed
```

### Audiência ou escopo não autorizado

Scope solicitado não conhecido/configurado ou não permitido ao `ServiceClient` usa a mesma resposta `403 service_authorization_denied`, sem revelar desnecessariamente qual dessas causas ocorreu. A ordem do array não altera essa decisão.

```text
403 Forbidden
code = service_authorization_denied
```

### Rate limit

```text
429 Too Many Requests
code = rate_limited
```

---

## 23.3 Token de serviço

Token de serviço é JWT JWS ES256.

Cabeçalho:

```text
typ = at+jwt
alg = ES256
kid = <key_id>
```

Claims mínimos:

```text
iss
aud
sub
exp
iat
nbf
jti
token_use
scopes
```

`sub` identifica o `ServiceClient`.

```text
token_use = service
```

Não contém:

```text
sid
roles
capabilities humanas
```

Duração configurável por instância, conforme 01 IAS-REQ-DEC-015/022 e 10-Q02, sujeita ao gate coordenado de 10 §14.4:

```text
Padrão: 5 minutos
Mínimo: 1 minuto
Máximo: 10 minutos
```

---

## 23.4 Escopos de serviço da V1

A V1 preserva o mecanismo `POST /v1/service/token`, conforme `IAS-UC-INT-004`, cujo ator é a aplicação consumidora. Operações internas protegidas concretas exigirão casos de uso, endpoints e scopes explicitamente aprovados. Esta correção não aprova scope concreto nem cria operação para exercitar o token.

Escopos são explícitos e separados das capacidades humanas: comparação exata e case-sensitive, nenhum wildcard, hierarquia, prefix matching ou implicação entre escopos. O request exige 1–32 strings não vazias de até 128 caracteres, sem duplicatas e sem significado de ordem (§23.2); catálogo concreto permanece delegado a `09/11`. Nenhuma capacidade `ias.*` funciona como escopo de serviço. A audiência deve ser permitida para o cliente.

A prontidão detalhada de `IAS-UC-OPS-007` pertence ao operador da instância/infraestrutura operacional; sua autenticação e mecanismo de acesso serão definidos em `11`. A credencial da aplicação não justifica esse acesso. A proposta de promoção de catálogo concreto foi cancelada por R3; não é necessária nova decisão canônica.

---

# 24. JWKS

## 24.1 Endpoint

```text
GET /v1/jwks
```

### Autenticação

Pública.

### Sucesso

```text
200 OK
Content-Type: application/json
Cache-Control: public, max-age=300, must-revalidate
ETag: "<etag>"
```

### Estrutura

```json
{
  "keys": [
    {
      "kty": "EC",
      "use": "sig",
      "alg": "ES256",
      "kid": "<key_id>",
      "crv": "P-256",
      "x": "<base64url>",
      "y": "<base64url>"
    }
  ]
}
```

A resposta contém somente material público.

### Revalidação

Se o cliente enviar:

```text
If-None-Match: "<etag>"
```

e a representação não tiver mudado, o IAS pode retornar:

```text
304 Not Modified
```

### Chave desconhecida

Consumidor que encontre `kid` desconhecido deve atualizar JWKS uma vez antes de rejeitar definitivamente o token, sem exceder o limite de cache aprovado.

Conforme `IAS-DEC-031`, rotação ordinária ocorre no máximo a cada 90 dias e mantém a chave anterior publicada por período superior à validade máxima do token mais clock skew. Rotação emergencial pode retirar chave comprometida imediatamente e exige atualização imediata dos consumidores. O cache máximo é de cinco minutos.

A rota não publica:

- chave privada;
- segredo;
- material de derivação;
- estado operacional interno.

---

# 25. Health e readiness

## 25.1 Liveness pública

```text
GET /v1/health/live
```

### Objetivo

Indicar apenas se o processo está vivo e consegue responder.

### Sucesso

```text
200 OK
```

```json
{
  "status": "live"
}
```

Não depende de todas as dependências estarem saudáveis.

---

## 25.2 Readiness pública

```text
GET /v1/health/ready
```

### Pronto

```text
200 OK
```

```json
{
  "status": "ready"
}
```

### Não pronto

```text
503 Service Unavailable
```

```json
{
  "status": "not_ready"
}
```

Não revela:

- nome de host;
- string de conexão;
- versão interna do schema;
- segredo;
- stack trace;
- causa sensível;
- topologia privada.

---

## 25.3 Readiness detalhada operacional

Continua exigida operacionalmente por `IAS-UC-OPS-007`, cujo ator é o operador da instância. Conteúdo, autenticação e mecanismo de acesso serão definidos em `11`, com observabilidade e validação em `12/13`. Não há rota nem schema de dependências detalhadas contratado aqui. Não usar a credencial da aplicação consumidora como autorização operacional. As duas respostas públicas de §§25.1–25.2 permanecem minimizadas.

---

# 26. Idempotência

## 26.1 Operações que exigem `Idempotency-Key`

Obrigatório em:

```text
POST /v1/admin/accounts
POST /v1/admin/roles
POST /v1/admin/capabilities
POST /v1/admin/accounts/{id}/credentials/password/replace
POST /v1/auth/password/change
```

Futura escrita não naturalmente idempotente também deverá declarar explicitamente essa exigência.

### Não exigem chave na V1

```text
GET
login
refresh
logout
emissão de token de serviço
disable convergente
deactivate convergente
revoke convergente
assign/remove com no-op aprovado
```

---

## 26.2 Formato da chave

```text
16 a 128 caracteres ASCII
```

Conjunto admitido:

```text
A-Z
a-z
0-9
.
_
:
-
```

Regex contratual:

```text
^[A-Za-z0-9._:-]{16,128}$
```

A chave:

- é opaca;
- não é credencial;
- não é autorização;
- não deve conter segredo;
- identifica a mesma operação lógica enquanto a janela estiver válida; após `expires_at`, pode iniciar nova operação (§26.7).

---

## 26.3 Replay concluído

Condições:

```text
mesmo solicitante lógico
AND mesma operação
AND mesma Idempotency-Key
AND mesmo fingerprint
AND registro ainda válido
AND autoridade atual suficiente
```

Resultado:

- efeito não é executado novamente;
- estado não é recriado;
- resposta segura é recuperada;
- response inclui:

```text
Idempotency-Replayed: true
```

A recuperação nunca reemite segredo que não possa ser recuperado de forma segura.

---

## 26.4 Mesma chave, request diferente

```text
409 Conflict
code = idempotency_key_conflict
```

---

## 26.5 Operação em processamento

```text
409 Conflict
code = idempotency_in_progress
```

Pode incluir `Retry-After` quando houver intervalo curto seguro.

---

## 26.6 Registro expirado ainda presente

Sob lock da mesma chave, confirmar `expires_at <= instante atual` e substituir/remover o registro conforme `07` §9; criar nova reserva e executar como nova operação. Reavaliar o instante após espera por lock, inclusive se a requisição começou antes do vencimento. Não rejeitar a chave apenas porque a linha expirada continua fisicamente presente.

## 26.7 TTL e garantia pública

O TTL de **24 horas** encerra a garantia idempotente. Antes de `expires_at`, a mesma operação/chave participa da janela: replay, conflito de fingerprint ou processamento conforme §§26.3–26.5. A partir de `expires_at`, o resultado anterior deixa de ser recuperável pelo contrato e a mesma chave pode iniciar nova operação lógica.

Se a linha já foi purgada, o resultado público deve ser equivalente ao tratamento da linha expirada ainda presente. Cleanup físico não muda a semântica pública. Não há garantia de deduplicação após 24 horas; o cliente não deve contar com recuperação da operação anterior após o TTL, nem tratar retry tardio como replay garantido. Esta regra especializa `IAS-DEC-059`, sem alterá-la.

---

# 27. Efetivação e entrega de resposta

O IAS diferencia:

```text
efeito confirmado
```

de:

```text
resposta entregue
```

Falha de transporte sem resposta HTTP válida deixa o resultado **desconhecido para o cliente**: timeout não significa rollback nem commit. Uma queda de conexão depois do commit não desfaz a transação.

O IAS não interpreta ausência de confirmação pelo cliente como ausência de efeito.

Para operações com idempotência persistente:

```text
cliente repete
→ mesmo endpoint
→ mesmo request
→ mesma Idempotency-Key
```

Não existe endpoint genérico de consulta de idempotência na V1.

---

# 28. Recuperação após perda de resposta

## 28.1 Resultado recuperável

Se a operação foi confirmada e sua representação segura puder ser reconstruída:

- revalidar identidade;
- revalidar sessão;
- revalidar autorização;
- não repetir efeitos;
- devolver resultado seguro.

## 28.2 Autoridade perdida

A existência da chave não substitui autoridade atual.

Se a sessão ou autoridade atual não permitir recuperar o resultado, a recuperação é negada conforme semântica de autenticação/autorização aplicável.

## 28.3 Segredo não recuperável

Quando houve commit, mas a resposta dependia de segredo não persistido/reemitível:

```text
409 Conflict
code = idempotency_result_unrecoverable
```

A resposta pode afirmar de forma segura que o efeito foi confirmado, mas não revela o segredo.

## 28.4 Alteração própria de senha

Dentro do TTL, repetir `POST /v1/auth/password/change` com mesmo body e mesma `Idempotency-Key`, sujeito à identidade, sessão e autoridade atuais (`IAS-DEC-049/058/059`). Se a primeira tentativa não confirmou, pode executar normalmente. Se confirmou e o resultado seguro é recuperável, devolver replay com `Idempotency-Replayed: true`.

Se o efeito confirmou, mas o novo segredo de renovação não é recuperável/reemitível, devolver `409 idempotency_result_unrecoverable`. A indicação segura de commit permite ao cliente limpar o estado local e solicitar novo login **com a nova senha**. Não reverter a alteração, reemitir segredo, criar segundo sucessor nem reabrir sessão. A chave não contorna autoridade perdida (§28.2). Após TTL não há recuperação garantida (§26.7).

## 28.5 Refresh e falha de transporte

Refresh comum não usa `Idempotency-Key`. Sem resposta HTTP válida, o resultado é desconhecido. O cliente pode realizar **no máximo uma tentativa controlada de recuperação**, usando o estado/cookie ainda existente e as proteções de §14.2; nunca um loop automático indefinido.

- Se a primeira tentativa não confirmou, o predecessor pode continuar utilizável e a recuperação pode renovar normalmente.
- Se confirmou e a resposta se perdeu, o predecessor pode estar consumido. Se a reapresentação do membro consumido ainda identificável ocorrer dentro da janela técnica contada de `consumed_at` e satisfizer as demais guardas aplicáveis, retornar `409 refresh_conflict` conforme §14.2/10 §6.2, sem afirmar legitimidade do solicitante; não reemitir o predecessor nem o sucessor, nem produzir novo access token, cookie de refresh ou CSRF.
- Sem novo cookie/artefato utilizável recebido pelo navegador, a sessão local não é recuperável por esse cliente: limpar estado local e solicitar novo login. Nova falha de transporte esgota a tentativa permitida.
- Reapresentação após a janela pode provocar a contenção de reuse confirmado conforme `10` §6.2; externamente, a falha compatível (`401 refresh_failed`) conduz ao login. A tentativa controlada não estende nem reabre a janela e não garante recuperação.

Limpar estado local significa descartar artefatos acessíveis ao cliente; não presume que JavaScript possa ler ou apagar cookie HttpOnly. `08` define resultado ambíguo, limite de retry, HTTP e ação do cliente. Classificação interna, janela técnica, contenção, retenção e coordenação multi-tab pertencem a `10`.

---

# 29. Problem Details

Erros HTTP estruturados usam:

```text
Content-Type: application/problem+json
```

### 29.1 Estrutura base

Exemplo:

```json
{
  "type": "urn:ias:problem:validation_failed",
  "title": "Validation failed",
  "status": 422,
  "detail": "One or more fields are invalid.",
  "instance": "/v1/admin/roles",
  "code": "validation_failed",
  "request_id": "01K...",
  "errors": [
    {
      "field": "name",
      "code": "invalid_format"
    }
  ],
  "retryable": false
}
```

### 29.2 Campos obrigatórios

```text
type
title
status
code
request_id
```

### 29.3 Campos opcionais

```text
detail
instance
errors
retryable
```

### 29.4 `type`

A V1 usa identificador estável:

```text
urn:ias:problem:{code}
```

### 29.5 `detail`

Destinado a humanos.

Clientes não devem usar `detail` para lógica.

### 29.6 Erros de campo

Forma:

```json
{
  "field": "email",
  "code": "invalid_format"
}
```

O campo `field` utiliza o caminho lógico do request.

### 29.7 Conteúdo proibido

Problem Details não inclui:

- stack trace;
- query SQL;
- constraint física;
- tabela;
- caminho de arquivo interno;
- segredo;
- senha;
- token;
- hash;
- detalhe criptográfico sensível;
- informação proibida sobre existência de conta.

---

# 30. Matriz base de status HTTP

| Situação | Status |
|---|---:|
| JSON malformado ou request sintaticamente inválido | `400 Bad Request` |
| autenticação ausente ou inválida | `401 Unauthorized` |
| autenticado, mas sem autoridade/capacidade | `403 Forbidden` |
| Origin/CSRF inválido | `403 Forbidden` |
| recurso inexistente após autorização para procurá-lo | `404 Not Found` |
| método não suportado para a rota | `405 Method Not Allowed` |
| media type incompatível quando body JSON é exigido | `415 Unsupported Media Type` |
| conflito de estado, concorrência ou idempotência | `409 Conflict` |
| request sintaticamente válido, semanticamente inválido | `422 Unprocessable Content` |
| limite de abuso excedido | `429 Too Many Requests` |
| dependência obrigatória indisponível/falha fechada | `503 Service Unavailable` |
| erro interno inesperado | `500 Internal Server Error` |

A autorização deve ser avaliada antes de revelar inexistência quando o modelo assim exige.

`Retry-After` é utilizado com `429` e pode ser utilizado em conflito transitório conhecido.

---

# 31. Catálogo inicial de códigos de erro

Este catálogo é contratual e pode crescer aditivamente conforme §33.5.

## 31.1 Request

```text
invalid_request
malformed_json
validation_failed
unsupported_media_type
```

## 31.2 Autenticação humana

```text
authentication_failed
refresh_failed
refresh_conflict
```

## 31.3 Segurança web

```text
origin_not_allowed
csrf_validation_failed
```

## 31.4 Autorização

```text
forbidden
authorization_not_representable
```

## 31.5 Recursos e estado

```text
not_found
account_state_conflict
credential_state_conflict
role_state_conflict
capability_state_conflict
session_state_conflict
```

## 31.6 Serviço

```text
service_authentication_failed
service_authorization_denied
```

## 31.7 Idempotência

```text
idempotency_key_conflict
idempotency_in_progress
idempotency_result_unrecoverable
```

## 31.8 Abuso e disponibilidade

```text
rate_limited
service_unavailable
internal_error
```

A matriz de §34.3 delimita os códigos por operação; o catálogo global não é uma lista aplicável indistintamente a qualquer endpoint.

---

# 32. Representabilidade e limites externos

## 32.1 Limite do access token

Na V1, todo access token JWT, humano ou de serviço, deve ter serialização compacta JWS final de no máximo **4096 bytes ASCII**: `base64url(header).base64url(payload).base64url(signature)`. A medição inclui header, claims, os dois separadores, assinatura e codificação compacta final; exclui `Bearer `, o nome do header `Authorization`, CRLF e demais headers HTTP. Antes do commit de qualquer alteração de autorização que possa exceder esse orçamento, calcular a representação final pertinente de todos os tokens afetados e rejeitar integralmente se `len(compact_jws) > 4096`. Nunca truncar papéis, capacidades ou claims obrigatórios. Revalidar também na emissão. Limites de headers de proxy/server pertencem a `11`; `13` valida executavelmente o valor, não o escolhe.

Violação: `409 Conflict`, `code = authorization_not_representable`. O limite já é normativo em `IAS-DEC-052`, promovido expressamente por 08-R6 e sincronizado em 01/05; não é candidato pendente. `13` deverá validar emissão próxima ao teto, rejeição acima dele, login, refresh, alterações de autorização, proxies/reverse proxies e ausência de truncamento, sem escolher outro valor.

---

## 32.2 Limites gerais

| Elemento | Limite V1 |
|---|---:|
| JWT compacto assinado | 4096 bytes |
| `limit` padrão | 50 |
| `limit` máximo | 100 |
| `description` | 512 caracteres Unicode |
| `display_name` | 200 caracteres Unicode |
| `Idempotency-Key` | 128 caracteres |
| `X-Request-ID` | 128 caracteres |
| cursor | 2048 caracteres |
| body JSON | 64 KiB, salvo limite menor específico |
| ServiceTokenRequest.scopes | 1–32 itens, sem duplicatas |
| item de scopes | 1–128 caracteres; comparação exata e case-sensitive |

Limites já estabelecidos em documentos superiores prevalecem.

### 32.3 Senhas

Este documento não substitui a política de senha.

O limite de body não deve ser interpretado como tamanho permitido de senha.

Política, Argon2id, parâmetros e proteções criptográficas permanecem em documentos especializados.

---

# 33. Compatibilidade dentro de `/v1`

## 33.1 Princípio

Mudança incompatível de API exige nova major.

```text
/v1
→ somente evolução compatível
```

## 33.2 Responses

Na mesma major:

- campo opcional novo pode ser adicionado;
- clientes devem ignorar campos adicionais desconhecidos;
- campo existente não pode ser removido;
- campo existente não pode mudar de tipo incompatível;
- significado de campo não pode mudar incompatibilmente.

## 33.3 Requests

Requests são estritos.

- campo desconhecido é rejeitado;
- campo opcional novo pode ser introduzido se sua ausência preservar comportamento anterior;
- campo obrigatório novo exige nova major ou transição formal compatível.

## 33.4 Enums

Enums são fechados por padrão.

Novo valor é potencialmente incompatível.

Somente enum explicitamente documentado como extensível pode receber novo valor aditivo dentro da mesma major.

Clientes de enum extensível devem possuir fallback para valor desconhecido.

Nenhum enum deste documento deve ser presumido extensível sem declaração explícita.

## 33.5 Códigos de erro

Novos `code` podem ser adicionados quando:

- o status HTTP existente continua semanticamente correto;
- o novo código não altera a garantia anterior.

Clientes devem possuir fallback por classe/status HTTP.

Código existente não muda de significado incompatível.

## 33.6 Rotas

Dentro de `/v1`:

- rota não é removida;
- método não é removido;
- efeito bem-sucedido não muda de natureza incompatível;
- precondição nova incompatível não é introduzida silenciosamente.

## 33.7 Depreciação

Depreciação deve ser registrada:

- no OpenAPI;
- em release notes;
- com caminho de migração quando aplicável.

Remoção exige nova major.

---

# 34. OpenAPI

A API V1 deve possuir contrato OpenAPI verificável.

O artefato OpenAPI é parte da release.

Esta versão não exige que o OpenAPI seja servido por endpoint HTTP do IAS.

O contrato OpenAPI deve refletir:

- rotas;
- métodos;
- parâmetros;
- headers;
- security schemes;
- schemas conceituais de §34.2, incluindo CsrfBootstrapRequest/CsrfBootstrapResponse;
- enums;
- status;
- Problem Details;
- paginação;
- Idempotency-Key;
- cookies;
- limites documentáveis;
- depreciações.

Divergência entre implementação e OpenAPI é falha de conformidade.

Geração automática não substitui revisão do contrato.

---

## 34.1 Convenções para transcrição

As tabelas abaixo estabilizam nomes conceituais e explicitam contratos existentes; não são um arquivo OpenAPI gerado. Campos não listados são rejeitados em requests (§6.9). Nos schemas, `required` significa presença obrigatória; `optional` permite ausência; `nullable` permite o valor JSON `null`. Ausência e `null` são formas distintas; apenas nos metadados opcionais de criação definidos por F2 ambas representam ausência lógica. No PATCH de descrição, presença é obrigatória e `null` limpa o valor. `required` não significa string não vazia: `minLength` só é definido quando existe fonte. Responses admitem campos adicionais conforme §33.2.

Todos os bodies presentes usam `application/json`; erros usam `ProblemDetails` em `application/problem+json`. `204` e `304` não têm body. A resposta negativa de readiness de §25.2 é `application/json` com `status=not_ready`, não Problem Details. Toda resposta tem `X-Request-ID` (§9.3). Parâmetros de path são strings opacas obrigatórias, sem impor formato UUID. `Origin` obrigatório nas operações web indicadas em §34.3; cookies obedecem a §10. Credenciais e provas não aparecem em query.

`date-time` significa string UTC RFC 3339 (§6.4); `email` usa o formato e normalização de e-mail já vigentes. Limites de senhas seguem a política superior e seu detalhamento em `09`, não o teto de body. Não se atribui `minLength`, `maxLength`, regex ou cardinalidade arbitrários a IDs, tokens opacos, senhas ou audiences. Para scopes, F3 fixa os limites estruturais de §23.2, sem definir catálogo concreto. Itens dependentes de `09–13` devem continuar identificados no futuro OpenAPI até deliberação do owner; não converter pendência em valor padrão.

## 34.2 Schemas conceituais

### Primitivos e limites já determinados

| Tipo/campo | Tipo JSON e restrições |
|---|---|
| Context | string, enum fechado `normal`, `administrative`; não nulo |
| OpaqueId | string opaca não nula; formato/comprimento não fixados aqui |
| RoleName | string, minLength 1, maxLength 64, pattern `^[a-z][a-z0-9_]{0,63}$` |
| CapabilityKey | string, minLength 1, maxLength 128, segmentos conforme §20.1 e documento `05`; não normalizar silenciosamente |
| description | string Unicode ou null; maxLength 512 quando string; nullable; presença conforme criação/PATCH/response abaixo |
| display_name | string Unicode ou null; maxLength 200 quando string; nullable; optional na criação e required no response de conta |
| Idempotency-Key | string ASCII, minLength 16, maxLength 128, pattern de §26.2 |
| access_token | string JWS, máximo 4096 bytes ASCII do token final, conforme §32.1 |
| cursor | string opaca, maxLength 2048; query optional, não nullable |
| limit | integer, optional em query, minimum 1, maximum 100, default 50 |
| status em query de papéis/capacidades | string optional, não nullable, enum `active`, `inactive` |

### Requests e artefatos humanos

| Schema | Campos required, não nulos | Campos optional | Restrições/fonte |
|---|---|---|---|
| LoginRequest | `email`: string/email; `password`: string; `context`: Context | nenhum | §14.1; Origin obrigatório, sem prova prévia |
| CsrfBootstrapRequest | `context`: Context | nenhum | §14.5; cookie selecionado explicitamente |
| CsrfBootstrapResponse | `csrf_token`: string opaca | nenhum | somente a prova, §14.5 |
| RefreshRequest | `context`: Context | nenhum | §14.2; cookie, Origin e prova |
| LogoutRequest | `context`: Context | nenhum | §14.3; resposta 204 sem schema JSON |
| PasswordChangeRequest | `current_password`: string; `new_password`: string | nenhum | §14.4; contexto vinculado à sessão autora do access token |
| AuthSessionRepresentation | `id`: OpaqueId; `context`: Context; `idle_expires_at`, `absolute_expires_at`: date-time | nenhum | objeto `session` de §14; não confundir com listagem administrativa |
| LoginResponse | `access_token`: string/JWS; `token_type`: string enum `Bearer`; `expires_in`: integer; `csrf_token`: string; `session`: AuthSessionRepresentation | nenhum | `expires_in` em segundos, 600 na duração padrão; cookie separado |
| RefreshResponse | mesmos campos de LoginResponse | nenhum | §14.2, rotação em Set-Cookie |
| PasswordChangeResponse | mesmos campos de LoginResponse | nenhum | §14.4, sucessor único; recuperação em §28.4 |

Os campos required acima não aceitam `null`. Para as respostas humanas desta subseção, duração padrão não autoriza inventar faixa configurável de `expires_in`; detalhamento de duração permanece subordinado a `10` e às decisões vigentes.

### Requests administrativos

| Schema | Campos required (não nulos salvo indicação) | Campos optional | Operações |
|---|---|---|---|
| AccountCreateRequest | `email`: string/email; `initial_password`: string | `display_name`: string ou null (nullable); `role_ids`: array de OpaqueId | §16.1 |
| PasswordReplaceRequest | `new_password`: string | nenhum | §17.1 |
| SessionsRevokeRequest | `scope`: string enum `all`, `normal`, `administrative` | nenhum | §18.3 |
| RoleCreateRequest | `name`: RoleName | `description`: string ou null (nullable); `capability_ids`: array de OpaqueId | §19.1 |
| CapabilityCreateRequest | `key`: CapabilityKey | `description`: string ou null (nullable) | §20.1 |
| DescriptionPatchRequest | `description`: string ou null (nullable) | nenhum | §§19.4, 20.4; string atualiza, null limpa; omissão inválida (422 validation_failed) |
| AccountRoleRequest | `role_id`: OpaqueId | nenhum | §§21.1–21.2 |
| RoleCapabilityRequest | `capability_id`: OpaqueId | nenhum | §§21.3–21.4 |

Comandos disable, mark-compromised, revoke individual e deactivate não têm body. GETs não têm body. Arrays de IDs contêm somente strings não nulas; limites de cardinalidade não foram aprovados. Ausência de `role_ids`/`capability_ids` não solicita vínculos iniciais; não se confunde com concessão irrestrita.

**Semântica F2 aprovada:** em criação, `display_name`/`description` opcionais podem ser omitidos ou enviados como `null`, ambos com ausência de valor. Nos dois PATCH, `description` é required e nullable: string atualiza; `null` limpa; omissão é inválida, nunca no-op. Nos responses que definem esses campos, são required e nullable: string para valor existente, `null` para ausência lógica, sem omissão. `""` não equivale a `null`; continua string sujeita à validação vigente, sem conversão silenciosa. Não se criam novas regras de conteúdo ou mínimo de comprimento para metadados. Os demais campos destes requests são não nulos.

### Representações administrativas

| Schema | Campos required e tipos já estabelecidos | Optional/nullable e limites |
|---|---|---|
| AccountRepresentation | `id`: OpaqueId; `email`: string/email; `creation_origin`: enum `administrator`; `account_status`: enum `active`, `disabled`; `verification_status`, `approval_status`: enum `not_required`; `must_change_password`: boolean, false na V1; `credential_status`: enum `active`, `disabled`, `compromised`; `authorization_version`: integer positivo; `roles`: array de AccountRoleRepresentation; `capabilities`: array de CapabilityKey; `created_at`, `updated_at`: date-time | `display_name`: required, string ou null (nullable), maxLength 200 quando string; sempre presente; ausência lógica = null (§16) |
| AccountRoleRepresentation | `id`: OpaqueId; `name`: RoleName; `status`: enum `active`, `inactive` | sem outros campos; projeção de §16 |
| RoleRepresentation | `id`: OpaqueId; `name`: RoleName; `status`: enum `active`, `inactive`; `capabilities`: array de RoleCapabilityRepresentation; `created_at`, `updated_at`: date-time | `description`: required, string ou null (nullable), maxLength 512 quando string; sempre presente; ausência lógica = null; §§19.1/19.3/19.4 |
| RoleListItem | mesmos campos de RoleRepresentation, exceto `capabilities`, que não integra esta projeção | `description` required e nullable como acima, inclusive na listagem; §19.2 não expõe titulares |
| RoleCapabilityRepresentation | `id`: OpaqueId; `key`: CapabilityKey; `status`: enum `active`, `inactive`; `is_product_catalog`: boolean | projeção de §19.1 |
| CapabilityRepresentation | `id`: OpaqueId; `key`: CapabilityKey; `status`: enum `active`, `inactive`; `is_product_catalog`: boolean; `created_at`, `updated_at`: date-time | `description`: required, string ou null (nullable), maxLength 512 quando string; sempre presente; ausência lógica = null; §§20.1–20.4 |
| SessionRepresentation | `id`: OpaqueId; `context`: Context; `created_at`, `last_used_at`, `idle_expires_at`, `absolute_expires_at`: date-time; `revoked_at`: date-time ou null; `revocation_reason`: string ou null | todos required; somente o par de revogação é nullable, ambos nulos ou ambos preenchidos; enum fechado de onze valores definido logo abaixo nesta §34.2 (10-Q07) (07 §6.1) |

Campos required não aceitam null, salvo `display_name`, `description` e o par de revogação, expressamente nullable nas representações correspondentes. Arrays podem ser vazios; não há paginação embutida não aprovada nas projeções. A tabela não cria campos nem autoriza expor metadados operacionais.

### Serviço, erros e páginas

| Schema | Required, tipos e restrições | Optional/nullable |
|---|---|---|
| ServiceTokenRequest | `audience`: string não vazia; `scopes`: required, array não nulo, minItems 1, maxItems 32, uniqueItems true; itens string não nula, minLength 1, maxLength 128; comparação exata e case-sensitive; duplicatas inválidas; ordem sem significado | nenhum; catálogo concreto, provisionamento e rotação/configuração de ServiceClient permanecem em `09/11`, sem integração inferida (§§23.2/23.4; 07 §7) |
| ServiceTokenResponse | `access_token`: string/JWS; `token_type`: enum `Bearer`; `expires_in`: integer em segundos, mínimo 60 e máximo 600 (inclusive), igual ao TTL efetivamente emitido; 300 na configuração padrão de cinco minutos; `audience`: string; `scopes`: array de strings | nenhum; não nulos; mesma autorização aprovada no request; ordem canônica permitida, sem precedência por posição ou scope fictício |
| ProblemDetails | `type`: string URI `urn:ias:problem:{code}`; `title`: string; `status`: integer correspondente ao HTTP; `code`: string; `request_id`: string | `detail`: string; `instance`: string URI-reference; `errors`: array de FieldError; `retryable`: boolean. Optional não significa nullable; nenhum aceita null (§29) |
| FieldError | `field`: string (caminho lógico); `code`: string | nenhum; não nulos; sem valor rejeitado (§29.6) |
| CursorPageSessions | `items`: array de SessionRepresentation; `next_cursor`: string opaca maxLength 2048 ou null | ambos required; somente next_cursor nullable |
| CursorPageRoles | `items`: array de RoleListItem; `next_cursor`: string opaca maxLength 2048 ou null | ambos required; somente next_cursor nullable |
| CursorPageCapabilities | `items`: array de CapabilityRepresentation; `next_cursor`: string opaca maxLength 2048 ou null | ambos required; somente next_cursor nullable |
| JwksRepresentation | `keys`: array dos objetos públicos de §24.1; campos string `kty=EC`, `use=sig`, `alg=ES256`, `kid`, `crv=P-256`, `x`, `y` | campos mostrados required, não nulos; nenhum material privado |
| LivenessResponse | `status`: string enum `live` | nenhum, não nulo |
| ReadinessResponse | `status`: string enum `ready` (200) ou `not_ready` (503) | nenhum, não nulo; sem dependências detalhadas |

### Headers e requisitos de segurança no OpenAPI futuro

Login usa credencial no body + Origin; bootstrap usa cookie do contexto + Origin. Refresh/logout usam cookie do contexto + Origin + X-CSRF-Token. Password change exige simultaneamente bearer humano da sessão autora, cookie correspondente, Origin, prova e Idempotency-Key. Rotas administrativas exigem bearer humano administrativo e as guardas/capacidades de §§15/38. Service token exige HTTP Basic; não usa bearer humano. JWKS/live/ready são públicos.

Requisitos simultâneos devem ser representados como AND, sem transformar bearer/cookie/CSRF em alternativas. Seleção do cookie por `context` e guardas atuais devem permanecer descritas mesmo se não expressáveis apenas por security schemes. Não haverá esquema de acesso operacional detalhado nesta versão; ele pertence a `11`.

`Location` é obrigatório nos três 201 de criação; `Set-Cookie` acompanha sucesso inicial de login/refresh/password change, e expiração do cookie no logout. Bootstrap não rotaciona cookie. Replay não reemite segredo (§28). `Idempotency-Replayed: true` acompanha replay seguro, `Retry-After` somente nas condições de §§26/36. JWKS usa Cache-Control/ETag e admite If-None-Match/304 (§24). Comprimentos dos headers IAS estão em §§9/26/32; não impor novos limites de transporte pertencentes a `11`.

#### Catálogo fechado de `SessionRepresentation.revocation_reason` — 10-Q07

Os campos `revoked_at` e `revocation_reason` são **required e nullable**: ambos null ou ambos preenchidos. Quando não nulo, `revocation_reason` é string com exatamente um dos valores abaixo; expiração temporal, por si só, não preenche nenhum deles.

| Valor | Evento correspondente |
|---|---|
| `logout` | logout da própria sessão |
| `administrative_revocation` | revogação administrativa por sessão ou conta |
| `account_disabled` | desabilitação da conta |
| `credential_disabled` | desabilitação administrativa da credencial; todas as sessões ativas da conta (§17.2) |
| `credential_compromised` | comprometimento confirmado da credencial (§17.3) |
| `password_changed` | demais sessões revogadas pela alteração própria; sessão autora preservada não recebe motivo |
| `password_replaced` | substituição administrativa de senha |
| `authorization_reduced` | perda efetiva de capacidade administrativa; somente sessões administrativas atingidas pela política de 05 |
| `session_limit_exceeded` | sessão retirada para respeitar teto global/subteto na admissão |
| `refresh_reuse_detected` | contenção de sessão/família por reuse confirmado após a janela técnica |
| `security_event` | evento de segurança expressamente definido e rastreado cuja política aprovada exija revogação, sem motivo mais específico |

`security_event` não é fallback genérico para evento futuro, falha desconhecida ou erro. Causa específica usa seu valor; nova causa sem mapeamento exige revisão de política e deste contrato antes de ampliar o enum. O catálogo é autocontido; sua origem humana e especialização estão em 10-Q07 e `10` §8.2. A incorporação contratual ainda depende do gate coordenado, sem criar rota, campo, status HTTP ou código de erro.


## 34.3 Responses e códigos por operação

Os grupos abaixo abreviam apenas códigos aplicáveis às condições indicadas; não incluem automaticamente todo o catálogo global:

- **J** — request com JSON: `400 malformed_json/invalid_request`, `415 unsupported_media_type`, `422 validation_failed`.
- **P** — path/query sintaticamente inválido: `400 invalid_request`; valor semanticamente inválido: `422 validation_failed`.
- **A** — rotas administrativas: `401 authentication_failed`, `403 forbidden`; `404 not_found` somente quando há alvo individual e após autorização. Listar catálogo não produz 404 por coleção vazia. `429 rate_limited` aplica o limite administrativo por conta já aprovado em `IAS-DEC-033` e `09` §§3–5.
- **I** — somente as cinco operações de §26.1, durante TTL: `409 idempotency_key_conflict/idempotency_in_progress`; replay mantém status e representação segura do sucesso. `idempotency_result_unrecoverable` está aplicado à senha própria, cujo sucesso depende de segredo não reemitível.
- **D** — falha de dependência obrigatória: `503 service_unavailable`; erro inesperado: `500 internal_error`. Não representa sucesso antes de auditoria obrigatória.

`405` refere-se a método não suportado pela rota e não ao método contratado de cada linha; não criar um code específico não decidido. `429 rate_limited` aplica-se aos controles de abuso já aprovados, indicados nas linhas de autenticação e no grupo A administrativo; esta tabela não cria quota adicional.

| Operação (seção) | Sucesso/schema/headers específicos | Falhas aplicáveis além de D |
|---|---|---|
| POST login (14.1) | 200 LoginResponse; Set-Cookie | J; 401 authentication_failed; 403 origin_not_allowed; 409 authorization_not_representable; 429 rate_limited |
| POST csrf (14.5) | 200 CsrfBootstrapResponse; sem Set-Cookie de refresh | J; 401 authentication_failed genérico; 403 origin_not_allowed |
| POST refresh (14.2) | 200 RefreshResponse; Set-Cookie | J; 401 refresh_failed; 403 origin_not_allowed/csrf_validation_failed; 409 refresh_conflict/authorization_not_representable; 429 rate_limited |
| POST logout (14.3) | 204, sem body; cookie expirado | J; 403 origin_not_allowed/csrf_validation_failed; convergência de §14.3 após envelope válido |
| POST password/change (14.4) | 200 PasswordChangeResponse; Set-Cookie | J, I; 401 authentication_failed; 403 forbidden/origin_not_allowed/csrf_validation_failed; 409 credential_state_conflict/authorization_not_representable/idempotency_result_unrecoverable |
| POST accounts (16.1) | 201 AccountRepresentation; Location | J, I, A sem 404 de conta nova; 404 not_found de papel inicial autorizado; 409 account_state_conflict/role_state_conflict/authorization_not_representable |
| GET account (16.2) | 200 AccountRepresentation | P, A |
| POST account disable (16.3) | 204 sem body | P, A; 409 account_state_conflict |
| POST password replace (17.1) | 204 sem body | J, P, A, I; 409 account_state_conflict/credential_state_conflict |
| POST password disable (17.2) | 204 sem body; confirma desabilitação, revogação de todas as sessões ativas/famílias e auditoria conforme 10-Q01/§17.2 | P, A; 409 account_state_conflict/credential_state_conflict |
| POST password mark-compromised (17.3) | 204 sem body | P, A; 409 account_state_conflict/credential_state_conflict |
| GET account sessions (18.1) | 200 CursorPageSessions | P, A; 404 somente da conta autorizada, não da coleção vazia |
| POST session revoke (18.2) | 204 sem body | P, A; 409 session_state_conflict; repetição conforme §18.2 |
| POST account sessions revoke (18.3) | 204 sem body | J, P, A; 409 account_state_conflict/session_state_conflict |
| POST roles (19.1) | 201 RoleRepresentation; Location | J, I, A sem 404 de papel novo; 404 not_found de capacidade inicial autorizada; 409 role_state_conflict/capability_state_conflict/authorization_not_representable |
| GET roles (19.2) | 200 CursorPageRoles | P, A sem 404 |
| GET role (19.3) | 200 RoleRepresentation | P, A |
| PATCH role (19.4) | 200 RoleRepresentation | J, P, A; 409 role_state_conflict |
| POST role deactivate (19.5) | 204 sem body | P, A; 409 role_state_conflict/authorization_not_representable |
| POST capabilities (20.1) | 201 CapabilityRepresentation; Location | J, I, A sem 404; 409 capability_state_conflict |
| GET capabilities (20.2) | 200 CursorPageCapabilities | P, A sem 404 |
| GET capability (20.3) | 200 CapabilityRepresentation | P, A |
| PATCH capability (20.4) | 200 CapabilityRepresentation | J, P, A; 409 capability_state_conflict |
| POST capability deactivate (20.5) | 204 sem body | P, A; 409 capability_state_conflict/authorization_not_representable |
| POST account roles assign (21.1) | 204 sem body | J, P, A; 409 account_state_conflict/role_state_conflict/authorization_not_representable |
| POST account roles remove (21.2) | 204 sem body | J, P, A; 409 account_state_conflict/role_state_conflict/authorization_not_representable |
| POST role capabilities assign (21.3) | 204 sem body | J, P, A; 409 role_state_conflict/capability_state_conflict/authorization_not_representable |
| POST role capabilities remove (21.4) | 204 sem body | J, P, A; 409 role_state_conflict/capability_state_conflict/authorization_not_representable |
| POST service/token (23.2) | 200 ServiceTokenResponse | J; 401 service_authentication_failed; 403 service_authorization_denied; 409 authorization_not_representable; 429 rate_limited |
| GET jwks (24.1) | 200 JwksRepresentation ou 304 sem body; ETag/Cache-Control | P somente se request inválido; sem erro de autenticação |
| GET health/live (25.1) | 200 LivenessResponse | 500 internal_error quando houver resposta HTTP de erro; não falha por dependência não usada |
| GET health/ready (25.2) | 200/503 ReadinessResponse | 500 internal_error se inesperado; 503 de prontidão usa JSON minimizado de §25.2 |

Para live/ready, as respostas explícitas da linha substituem D: não converter indisponibilidade de dependência em liveness negativa nem revelar causa de readiness. Nas escritas, `403 forbidden` inclui guardas de autoridade/último administrador; códigos de estado não autorizam transição proibida nem anulam convergência/no-op aprovados. `authorization_not_representable` só se aplica quando a operação altera a autorização pertinente ou emite token e a representação final excede o teto. Leituras e edição de descrição não alteram autorização.

---

# 35. Segurança web e CORS

Na V1, navegador e IAS devem operar no mesmo contexto de site, em origens HTTPS explicitamente permitidas. A V1 não suporta implantação web cross-site que exija `SameSite=None`. As origens concretas continuam configuráveis por instância. F1 apenas corrige a redação conforme `IAS-DEC-032`, sem alterar a decisão canônica.

CORS:

- usa allowlist exata;
- não usa `*` em fluxo autenticado;
- não reflete `Origin` arbitrário;
- permite credenciais somente nas origens configuradas;
- não transforma CORS em mecanismo de autorização.

Operações autenticadas por cookie modificadoras também exigem a proteção de §11.

Hosts, reverse proxies, trusted proxies e configuração operacional continuam em `09/11`, respeitando o contexto de site obrigatório.

---

# 36. Rate limiting observável pelo contrato

Os limites quantitativos canônicos permanecem vigentes.

O contrato HTTP define apenas a manifestação externa.

Quando limite aplicável impede execução:

```text
429 Too Many Requests
Content-Type: application/problem+json
code = rate_limited
```

`Retry-After` é incluído quando a espera segura puder ser calculada e divulgada.

A parcela aprovada de `09` continua determinando que:

- quota admitida não é devolvida por falha posterior de negócio;
- falha em persistir/evaluar controle obrigatório fecha a operação;
- réplicas não usam contador local como autoridade;
- auditoria não deve revelar conta.

O algoritmo e chaves internas não são redefinidos aqui.

---

# 37. Auditoria e resposta

Quando uma operação exige auditoria obrigatória:

```text
efeito principal
+ auditoria obrigatória
```

fazem parte da efetivação interna coordenada conforme decisões vigentes.

A API não deve:

- entregar sucesso de escrita antes da auditoria obrigatória;
- entregar leitura administrativa auditável antes da evidência durável exigida;
- retornar informação sensível quando a auditoria obrigatória não pode ser satisfeita e a política determina falha fechada.

`X-Request-ID` deve ser propagável para auditoria e observabilidade.

Schema detalhado, retenção e acesso a eventos permanecem em `12`.

---

# 38. Semântica de autorização por endpoint administrativo

| Endpoint/operação | Capacidade mínima |
|---|---|
| criar conta | `ias.accounts.create` |
| consultar conta | `ias.accounts.read` |
| desabilitar conta | `ias.accounts.disable` |
| substituir senha | `ias.credentials.replace` |
| desabilitar credencial | `ias.credentials.disable` |
| marcar comprometimento | `ias.credentials.mark_compromised` |
| listar sessões | `ias.sessions.read` |
| revogar sessão | `ias.sessions.revoke` |
| revogar sessões da conta | `ias.sessions.revoke_all` |
| criar papel | `ias.roles.create` |
| consultar/listar papel | `ias.roles.read` |
| desativar papel | `ias.roles.deactivate` |
| editar descrição de papel | `ias.roles.update_description` |
| criar capacidade | `ias.capabilities.create` |
| consultar/listar capacidade | `ias.capabilities.read` |
| desativar capacidade | `ias.capabilities.deactivate` |
| editar descrição de capacidade | `ias.capabilities.update_description` |
| atribuir papel | `ias.account_roles.assign` |
| remover papel | `ias.account_roles.remove` |
| associar capacidade | `ias.role_capabilities.assign` |
| remover capacidade | `ias.role_capabilities.remove` |

Capacidade mínima não significa autorização suficiente por si só.

As guardas de `05-modelo-de-autorizacao.md` permanecem obrigatórias.

---

# 39. Regras de minimização

A API deve expor somente o necessário à operação.

### 39.1 Proibido em respostas

Nunca retornar:

- `normalized_email`;
- password verifier;
- Argon2id hash;
- pepper;
- refresh digest;
- refresh token;
- secret digest;
- service client secret;
- private key;
- material criptográfico privado;
- SQL;
- locks;
- identificadores físicos auxiliares sem necessidade contratual;
- dados de domínio.

### 39.2 Identificadores físicos

Embora a persistência use UUIDv7, o contrato usa strings opacas.

### 39.3 Capacidade de domínio

Chaves como:

```text
courses.read
orders.manage
appointments.create
```

podem aparecer no catálogo e token como identificadores estruturais opacos.

O IAS não interpreta:

- matrícula;
- propriedade;
- pagamento;
- prazo;
- disponibilidade;
- regra de negócio.

---

# 40. Fluxos sem endpoint no IAS

Alguns casos de uso do projeto não representam chamadas HTTP ao IAS.

### 40.1 Validação local de access token

`IAS-UC-INT-002` ocorre na API consumidora.

Não existe endpoint V1 de introspecção.

### 40.2 Composição da autorização final

`IAS-UC-INT-003` ocorre na aplicação consumidora.

Não existe endpoint para perguntar ao IAS se matrícula, pagamento ou propriedade permitem acesso.

### 40.3 Sincronização do perfil de domínio

`IAS-UC-INT-005` ocorre no banco e backend da própria aplicação consumidora usando `sub` como vínculo lógico.

Não existe endpoint IAS de “sincronizar perfil de domínio”.

### 40.4 Operações de provisionamento

Migrations, bootstrap, criação da primeira conta administrativa, backup e restore pertencem a mecanismos operacionais de `11–13`, não são automaticamente endpoints REST públicos.

---

**Rastreabilidade desta sincronização:** 10-Q01 → `IAS-REQ-FUN-015` → `IAS-UC-CRED-003` → §17.2 e response 204 de §34.3; 10-Q07 → `SessionRepresentation` em §34.2 → listagem de §18.1. Efeitos automáticos de revogação não criam operação administrativa adicional.

**Parecer complementar de 2026-09-25:** concordância com a divergência de §§14.2/28.5 frente a 10 §6.2. A correção qualifica o motivo do 409 pelo intervalo desde consumed_at, sem capacidade fictícia de reconhecer legitimidade. É sincronização semântica contratual, sem mudança de rota, código, payload ou política de contenção. Confronto com documento-base e autoridade superior registrado em 10 §14.8.

# 41. Dependências preservadas para documentos posteriores

Este documento não resolve silenciosamente os seguintes owners:

| Tema | Owner principal |
|---|---|
| efeito de credencial `disabled` sobre sessões existentes | decisão humana 10-Q01 incorporada em §17.2; reserva encerrada; aprovação coordenada pendente |
| classificação interna completa de refresh reuse/replay | `10` |
| retenção da cadeia de refresh | `10/12` |
| geração, digest, vinculação e rotação interna da prova CSRF, incluindo bootstrap | `09/10` |
| classificação de concorrência, janela técnica, contenção e coordenação multi-tab | `10` |
| trusted proxies, IP efetivo e spoofing | `09/11` |
| fingerprint criptográfico de idempotência | `09` |
| custódia e hardening de chaves | `09/11` |
| catálogo concreto de scopes; provisionamento e rotação/configuração de ServiceClient e suas credenciais | `09/11`; estrutura de scopes já fechada em §§23.2/34.2 por F3 |
| schema e retenção final de auditoria | `12` |
| conteúdo, autenticação e mecanismo de acesso da prontidão detalhada | `11`; observabilidade e validação em `12/13` |
| teste do limite de token e carga | `13` |
| validação concorrente de refresh/idempotência | `13` |

Uma dependência futura não invalida o contrato já definido, mas pode especializar a implementação interna sem quebrar `/v1`.

---

# 42. Pontos de atenção para revisão independente

Os pontos abaixo integraram a revisão técnica independente final concluída, cujo parecer não identificou novos achados bloqueantes. Permanecem como referência histórica e de manutenção do contrato aprovado:

## 42.1 Escopos de serviço

Conferir a separação de atores e a ausência de operação protegida fictícia: autenticação da aplicação em §23 e acesso operacional detalhado reservado a `11`.

## 42.2 URI do JWKS

Conferir `/v1/jwks`, cache, revalidação, rotação ordinária e retirada emergencial, sem discovery OAuth/OIDC.

## 42.3 Orçamento de token

Conferir aplicação do limite já normativo de 4096 bytes ASCII do JWS compacto final, conforme `IAS-DEC-052` e §32.1.

---

## 42.4 Limites secundários

Revisar justificativa e adequação de:

```text
description = 512
display_name = 200
body = 64 KiB
cursor = 2048
page = 50/100
```

## 42.5 Perda de resposta

Validar que nenhum endpoint permite:

- duplicar efeitos;
- reemitir segredo indevido;
- reabrir sessão;
- criar segundo sucessor;
- recuperar resultado sem autoridade atual.

---

# 43. Resultado das promoções canônicas

## 43.1 Escopos de serviço

Proposta de catálogo concreto cancelada por 08-R3. Preservado somente o princípio de scopes explícitos e separados de capacidades humanas, sem nova decisão canônica.

## 43.2 Representabilidade

08-R6 foi expressamente aprovada pelo responsável em 2026-09-23 e promovida em `IAS-DEC-052`: máximo de 4096 bytes ASCII do JWS compacto final. `01` e `05` estão sincronizados. Essa promoção não aprova implementação nem o documento `08`.

---

# 44. Rastreabilidade da rodada `08-Q01–Q34`

| Questão | Materialização principal neste documento |
|---|---|
| `Q01` | §§5, 13 |
| `Q02` | §7 e rotas detalhadas |
| `Q03` | §6 |
| `Q04` | §8 |
| `Q05` | §§11, 14.1 |
| `Q06` | §§12, 14.1 |
| `Q07` | §§10–11, 14.5 |
| `Q08` | §14.1 |
| `Q09` | §§14.2, 14.5, 28.5 |
| `Q10` | §14.3 |
| `Q11` | §§10, 14.5 |
| `Q12` | §§14.4, 28.4 |
| `Q13` | §16.1 |
| `Q14` | §16.2 |
| `Q15` | §17 |
| `Q16` | §19 |
| `Q17` | §20 |
| `Q18` | §§21.1–21.2 |
| `Q19` | §§21.3–21.4 |
| `Q20` | §§18, 22 |
| `Q21` | §23.2 |
| `Q22` | §23.4 |
| `Q23` | §§23.2–23.3 |
| `Q24` | §24 |
| `Q25` | §25 |
| `Q26` | §26.1 |
| `Q27` | §26.3 |
| `Q28` | §§26.4–26.7 |
| `Q29` | §§27–28 |
| `Q30` | §29 |
| `Q31` | §§30–31 |
| `Q32` | §9 |
| `Q33` | §32 |
| `Q34` | §§33–34 |
| `R1` | §§26–28, 31, 46 |
| `R2` | §§10–14, 34, 45–46 |
| `R3` | §§5, 13, 23, 25, 41–43 |
| `R4` | §§5, 13, 24 |
| `R5` | §§14, 27–28, 34, 46 |
| `R6` | §§32, 34, 43, 46; IAS-DEC-052 e 01/05 sincronizados |
| `F1` (posterior a R1–R6) | §§3, 10–11, 35, 46, 49–50; conforme IAS-DEC-032 |
| `F2` (posterior a R1–R6) | §§16, 19–20, 34.1–34.2, 46, 49–50 |
| `F3` (posterior a R1–R6) | §§23.2/23.4, 34.1–34.2, 41, 46, 49–50 |

---

# 45. Cobertura dos casos de uso com superfície HTTP

| Caso de uso | Cobertura |
|---|---|
| `IAS-UC-AUTH-001` | `POST /v1/auth/login` |
| `IAS-UC-AUTH-002` | `POST /v1/auth/refresh`, precedido de `POST /v1/auth/csrf` quando a prova em memória foi perdida (R2) |
| `IAS-UC-AUTH-003` | `POST /v1/auth/logout` |
| `IAS-UC-CRED-001` | `POST /v1/auth/password/change` |
| `IAS-UC-CRED-002` | credential password `replace` |
| `IAS-UC-CRED-003` | credential password `disable` / `mark-compromised` |
| `IAS-UC-ACCT-001` | `POST /v1/admin/accounts` |
| `IAS-UC-ACCT-002` | `GET /v1/admin/accounts/{account_id}` |
| `IAS-UC-ACCT-004` | account `disable` |
| `IAS-UC-SESS-001` | sessions por conta |
| `IAS-UC-SESS-002` | session `revoke` |
| `IAS-UC-SESS-003` | account sessions `revoke` |
| `IAS-UC-AUTHZ-001` | role create/read/list/deactivate |
| `IAS-UC-AUTHZ-002` | capability create/read/list/deactivate |
| `IAS-UC-AUTHZ-003` | role capability `assign` |
| `IAS-UC-AUTHZ-004` | role capability `remove` |
| `IAS-UC-AUTHZ-005` | account role `assign` |
| `IAS-UC-AUTHZ-006` | account role `remove` |
| `IAS-UC-AUTHZ-007` | role `PATCH description` |
| `IAS-UC-AUTHZ-008` | capability `PATCH description` |
| `IAS-UC-AUTHZ-009` | `GET /v1/admin/roles` |
| `IAS-UC-AUTHZ-010` | `GET /v1/admin/capabilities` |
| `IAS-UC-INT-001` | JWKS |
| `IAS-UC-INT-002` | sem endpoint; validação local |
| `IAS-UC-INT-003` | sem endpoint; composição local |
| `IAS-UC-INT-004` | `POST /v1/service/token` |
| `IAS-UC-INT-005` | sem endpoint; domínio consumidor |
| `IAS-UC-OPS-006` | `/v1/health/live` |
| `IAS-UC-OPS-007` | `/v1/health/ready`; readiness detalhada operacional em 11 |

Os demais casos operacionais são aprofundados em `11–13`.

---

# 46. Critérios documentais de aceite

A lista marcada registra a conferência histórica de v0.2.1. As revisões de TTL/`expires_in`, Q01 e Q07 em v0.4.1-proposta exigem revisão do pacote completo e aprovação coordenada conforme §49; estes marcadores não declaram essa revisão concluída.

Os critérios documentais abaixo foram satisfeitos no ciclo de revisão e aprovação de `08` v0.2.1. As marcações registram conformidade documental, não execução de software ou validação em runtime:

**Critérios adicionais da proposta atual:** conferir que o conflito de refresh em §§14.2/28.5 é classificado pelo tempo desde consumed_at, sem alegação de legitimidade; conferir o efeito transacional completo de disabled (§17.2), o enum de onze valores e o par required/nullable (§34.2), a ausência de revogação fictícia por expiração e o uso delimitado de security_event. A conferência editorial local não substitui nova revisão técnica independente nem aprovação humana.

### 46.1 Escopo

- [x] nenhuma rota de domínio foi criada;
- [x] nenhuma funcionalidade fora da V1 foi antecipada;
- [x] introspecção e reautenticação não foram introduzidas;
- [x] nenhuma rota multi-tenant existe.

### 46.2 Segurança

- [x] login permanece resistente a enumeração, exige Origin e dispensa prova CSRF pré-sessão;
- [x] bootstrap CSRF explícito permite nova aba/browser reaberto, sem emissão de access token ou rotação de refresh;
- [x] refresh token nunca aparece em JSON;
- [x] cookie normal e administrativo são distintos;
- [x] Origin/CSRF estão explicitados onde aplicáveis;
- [x] mesmo contexto de site é obrigatório e a V1 não suporta cross-site que exija SameSite=None;
- [x] service client não adquire administração;
- [x] JWKS contém somente material público;
- [x] erros não expõem segredos/internos.

### 46.3 Autorização

- [x] todas as 21 capacidades administrativas estão mapeadas;
- [x] capacidade não substitui guardas de autoridade;
- [x] último administrador continua protegido;
- [x] `accounts.read` não cria busca geral de contas;
- [x] vínculos inativos seguem `05`.

### 46.4 Estados

- [x] estados não são livremente editáveis por `PATCH`;
- [x] desabilitação/revogação/desativação são comandos;
- [x] não existe reativação não aprovada;
- [x] não existe exclusão administrativa física.

### 46.5 Idempotência

- [x] matriz de `Idempotency-Key` está explícita;
- [x] replay não duplica efeito;
- [x] conflito de fingerprint é explícito;
- [x] resultado de transporte perdido é desconhecido; refresh limita recuperação a uma tentativa e retorna ao login sem artefato utilizável;
- [x] TTL encerra garantia; linha expirada e linha purgada permitem nova operação com a mesma semântica pública;
- [x] perda da resposta de senha usa mesma chave e, se segredo irrecuperável, novo login com a nova senha;
- [x] segredo não recuperável não é reemitido.

### 46.6 Compatibilidade

- [x] `/v1` possui política aditiva explícita;
- [x] requests rejeitam campos desconhecidos;
- [x] responses toleram campos adicionais;
- [x] enums são fechados por padrão;
- [x] mudança incompatível exige nova major.

### 46.7 OpenAPI

- [x] existe caminho claro para representar integralmente o contrato em OpenAPI;
- [x] status, erros e security schemes são representáveis;
- [x] headers/cookies/idempotência são documentáveis;
- [x] schemas e required/optional/nullable estão explícitos em §34.2;
- [x] metadados opcionais de criação aceitam omissão/null; responses mantêm os campos definidos, com null para ausência;
- [x] PATCH exige description, null limpa e string vazia não é convertida em null;
- [x] scopes são required, 1–32 strings de 1–128 caracteres, sem duplicatas, com comparação exata/case-sensitive e ordem sem semântica;
- [x] scope desconhecido/não autorizado retorna 403 service_authorization_denied, sem catálogo concreto novo;
- [x] matriz específica de responses/codes cobre cada endpoint (§34.3);
- [x] JWS compacto final de no máximo 4096 bytes é normativo, exclui `Bearer ` e nunca é truncado.

---

# 47. Validação necessária antes da implementação

A aprovação documental de `08` não substitui validação.

Antes de implementação ou prontidão de produção, devem existir evidências, conforme documentos especializados, para pelo menos:

- conformidade OpenAPI;
- parsing estrito;
- autenticação;
- autorização;
- enumeração;
- CSRF;
- Origin;
- CORS;
- cookies;
- access token;
- service token;
- JWKS rotation;
- refresh concorrente;
- idempotência concorrente;
- resposta perdida após commit;
- limites de payload;
- limite de JWT;
- paginação;
- rate limiting distribuído;
- falha fechada;
- auditoria coordenada;
- compatibilidade;
- migrations;
- rollback quando seguro;
- backup/restore;
- carga e latência.

Este documento não declara qualquer desses testes como executado.

---

# 48. Riscos residuais

## 48.1 Acoplamento de frontend ao refresh

O frontend precisa manter:

- access token em memória;
- prova CSRF por contexto;
- serialização de refresh entre tabs.

Detalhes de coordenação entre tabs permanecem em `10`.

## 48.2 Tamanho de token

Contas com grande volume de papéis/capacidades podem alcançar o limite de 4096 bytes.

A operação deve falhar antes do commit quando gerar autorização não representável.

## 48.3 Escopos de serviço

Operações protegidas concretas e seus scopes exigem aprovação específica quando surgir integração servidor-servidor.

Extensão deve ser explícita, não inferida.

## 48.4 URI do JWKS

A URI `/v1/jwks` foi aprovada em R4; sua utilização consistente foi conferida no ciclo documental encerrado, sem introdução de discovery.

## 48.5 Respostas perdidas com segredo

Algumas operações confirmadas podem exigir nova autenticação do usuário após perda de resposta porque o segredo não poderá ser reemitido.

Isso é uma consequência intencional da segurança, não motivo para duplicar efeitos.

---

# 49. Gate de continuidade

**Estado atual:** **Aprovado** em 2026-09-25 na baseline documental coordenada 01–10; vigência conjunta conforme `10` §14.4. Os registros de aprovações anteriores permanecem históricos; implementação não autorizada.

### Registro histórico da aprovação de v0.2.1

O relato abaixo refere-se exclusivamente ao ciclo encerrado de v0.2.1; não aprova a proposta atual.

Em 2026-09-23, o responsável aprovou expressamente `08-contratos-da-api.md` v0.2.1 como documento técnico, após a revisão técnica independente final com parecer **APTO PARA APROVAÇÃO DOCUMENTAL**.

O gate anterior foi satisfeito: revisão cruzada, revisão independente, verificação de R1–R6 e F1–F3, correção dos achados e aprovação humana foram concluídas. Os critérios documentais de §46 foram satisfeitos; não há achado bloqueante conhecido no escopo do documento. Não foi necessária nova rodada de decisões ou alteração de `00–07` ou `09`.

As dependências futuras de §41, pertencentes a `09–13`, permanecem válidas e não invalidam o contrato aprovado. Esta aprovação não declara evidência de implementação, geração de OpenAPI, handlers, SQL, migrations, testes, segurança em runtime, deploy ou prontidão de produção; tampouco aprova integralmente `09`.

Próxima etapa documental: conclusão de `09-seguranca-e-ameacas.md`. O fluxo posterior permanece:

```text
concluir 09-seguranca-e-ameacas.md
→ 10-sessoes-tokens-e-reauth.md
→ 11-provisionamento-e-configuracao.md
→ 12-observabilidade-auditoria-e-retencao.md
→ 13-testes-e-validacao.md
```

Esses encaminhamentos não declaram os documentos posteriores aprovados nem autorizam implementação por esta aprovação.

---

# 50. Declaração histórica de v0.2.1 e estado atual

`08-contratos-da-api.md` v0.2.1 incorpora F1–F3 à especificação da superfície HTTP da V1 do IAS, encerrando as três pendências da revisão final de v0.2.0. Same-site, metadados HTTP e estrutura de scopes estão definidos, sem mudança canônica ou criação de catálogo concreto de scopes. A aprovação de `08` decorre do ato humano expresso de 2026-09-23, posterior à revisão final, e não de aprovação automática.

Ela preserva:

```text
instância isolada
independência de domínio
sessão persistente
access token curto
ES256
validação local
renovação controlada pelo IAS
contextos normal e administrativo separados
autorização estrutural explícita
PostgreSQL como estado compartilhado
idempotência persistente
falha fechada em controles obrigatórios
auditoria coordenada
serviço autenticado separado
compatibilidade versionada
```

A intenção prática do contrato é permitir que:

```text
navegador
→ autentique e renove com segurança

frontend
→ mantenha access token curto em memória

API consumidora
→ valide tokens localmente e aplique domínio

administrador
→ execute operações explícitas e auditáveis

service client
→ acesse somente integrações escopadas

operador
→ observe disponibilidade sem receber segredos
```

Nenhuma regra de negócio da aplicação consumidora é transferida ao IAS por este contrato.

**Estado histórico de v0.2.1:** APROVADO DOCUMENTALMENTE em 2026-09-23.

**Estado atual:** **Aprovado** em 2026-09-25 na baseline documental coordenada 01–10; vigência conjunta conforme `10` §14.4. Os registros de aprovações anteriores permanecem históricos; implementação não autorizada.

A aprovação de `08` v0.2.1 estabelece o contrato HTTP externo documental da V1 do IAS. Ela não constitui evidência de implementação, geração do OpenAPI, execução de migrations, testes, segurança validada em runtime, deploy ou prontidão de produção. Não autoriza implementação nem aprova integralmente `09`.
