# Identity and Access Server — IAS

## Casos de uso e atores

**Status do documento:** Aprovado  
**Versão:** `2.3.1-proposta`  
**Data de aprovação histórica anterior:** 2026-09-11  
**Data da sincronização normativa anterior:** 2026-09-22  
**Data da revisão editorial anterior:** 2026-09-22  
**Data desta revisão proposta:** 2026-09-25  
**Fontes normativas:** `00-decisoes-canônicas.md` e `01-requisitos-consolidados.md`  
**Escopo:** formalizar os atores, as responsabilidades e o comportamento observável dos casos de uso da V1, mantendo separadas as capacidades futuras e as responsabilidades da aplicação consumidora

**Revisão editorial pós-aprovação do 05:** 2026-09-21 — continuidade, gate e rastreabilidade atualizados; versão documental e conteúdo técnico preservados.

**Registro da aprovação coordenada — 2026-09-25:** aprovado o conteúdo integral desta versão na baseline 01–10, sem alteração técnica. O identificador de versão revisado, inclusive o sufixo `-proposta`, é preservado para rastreabilidade e não indica o estado atual. Menções à proposta, à revisão ou à aprovação pendente nos registros anteriores documentam o ciclo encerrado; o estado vigente é **Aprovado**, conforme `10` §14.4. A aprovação abrange as especializações técnicas revisadas, sem reclassificá-las retroativamente como decisões humanas da rodada preparatória.

**Pacote final de sincronização — 2026-09-25:** Q01 foi incorporada em 01–09; Q07 em 08; CSRF e digest de refresh em 07/09. TTL de serviço e `expires_in` preservados. Esta versão está **Aprovada** por autorização expressa do responsável pelo projeto em 2026-09-25, após conclusão da revisão técnica independente com aprovação recomendada, conforme informado pelo responsável. A aprovação humana coordenada de 01–10 estabelece sua vigência documental conjunta; implementação não autorizada. Versões e evidências em `10` §§14.4–14.7.

**Registro histórico de REV-10-009/010 (2026-09-24; não descreve o pacote atual):** `2.2.0-proposta` é proposta, não aprovada. A versão anterior `2.1.1` e seus registros de aprovação permanecem históricos; não aprovam esta revisão. A sincronização de TTL de serviço está escrita no pacote 01 v2.4.0-proposta, 02 v2.2.0-proposta, 04 v2.2.0-proposta, 06 v1.2.0-proposta, 08 v0.3.0-proposta, 09 v1.1.0-proposta e 10 v0.3.0-proposta, subordinada a `00` v4.3.0, à consolidação proposta em `01` e a 10-Q02 humana. O fluxo obrigatório é: correção documental do pacote → revisão técnica do pacote completo → aprovação humana coordenada das versões alteradas → vigência conjunta. Até esse gate, as alterações não são baseline aprovada. Ver `10` §§14.4–14.6. As demais integrações de Q01, Q07, refresh e CSRF não são executadas nesta revisão; não há autorização de implementação.

### Histórico de versões

| Versão | Data | Síntese |
|---|---|---|
| `2.3.1-proposta` | 2026-09-25 | Parecer complementar de refresh: classificação técnica por reapresentação/janela não comprova legitimidade; alinhamento com 00 IAS-DEC-029 e 10 §6.2, preservando políticas. Proposta sob o mesmo gate coordenado. |
| `2.3.0-proposta` | 2026-09-25 | IAS-REV-GLOBAL-001–005: Q01 no caso CRED-003 e resumos; rastreabilidade DEC-015/022 em INT-004. Proposta sujeita a nova revisão global e aprovação humana coordenada; sem autorização de implementação. |
| `2.2.0-proposta` | 2026-09-24 | Sincronização comportamental de IAS-UC-INT-004 com o TTL configurável de serviço de 10-Q02; REV-10-009. Catálogo de 38 casos preservado. Proposta sujeita a revisão e aprovação humana coordenada; aprovação anterior não transferida. |
| `2.1.1` | 2026-09-22 | Correção editorial do estado vigente e do hard break de rastreabilidade; 38 casos e comportamento preservados. |
| `2.1.0` | 2026-09-22 | Sincronização comportamental com `IAS-DEC-058`–`IAS-DEC-060`; sessão autora e sucessor único explicitados, rastreabilidade e gate pré-07 atualizados; 38 casos preservados. |
| `2.0.4` | 2026-09-22 | Sincronização exclusivamente editorial da aprovação de 06 v1.0.0 e do gate de elaboração documental de 07; 38 casos de uso preservados. |
| `2.0.3` | 2026-09-22 | Precisão dos metadados e da seção 2: distinção entre as fontes consultadas em 2.0.2 e as versões editoriais vigentes; casos de uso preservados. |
| `2.0.2` | 2026-09-22 | Sincronização editorial das reservas Q59, Q62 e Q67 com 00 v4.1.1 e 01 v2.1.1; casos de uso preservados. |
| `2.0.1` | 2026-09-21 | Revisão de consistência após 00 v4.0.1 e 01 v2.0.1; corrigidas reservas obsoletas, Q81 nos vínculos inativos, proibição de exclusão física e matrizes de rastreabilidade; sem novos casos ou decisões. |
| `2.0.0` | 2026-09-21 | Sincronização autorizada com 00 4.0.0 e 01 2.0.0; guardas completas, Q80/Q81 e seis casos novos; catálogo vigente de 38 casos. |
| `1.1.1` | 2026-09-20 | Rastreabilidade editorial: distinguidas as fontes da aprovação original das versões consultadas na sincronização `1.1.0`; comportamento inalterado. |
| `1.1.0` | 2026-09-20 | Sincronização pontual do resumo de sessões simultâneas com `IAS-DEC-028`, versão `3.0.0`; o fluxo `IAS-UC-AUTH-001` permanece compatível e inalterado. |
| `0.1.0` | 2026-09-10 | Proposta inicial com 32 casos de uso. |
| `0.2.0` | 2026-09-10 | Inclusão da invalidação administrativa de credencial, consolidação das baselines transversais e reconstrução da cobertura. |
| `0.2.1` | 2026-09-10 | Correção dos efeitos de `credential_status = disabled` e ajustes de rastreabilidade. |
| `0.2.2` | 2026-09-10 | Correções de restore, bootstrap, renovação concorrente, rate limiting, JWKS e precisão documental. |
| `0.2.3` | 2026-09-10 | Remoção da habilitação administrativa não aprovada, delimitação da consulta de conta e explicitação do contexto de sessão administrativa. |
| `0.2.4` | 2026-09-10 | Correção de concessões sobrepostas, auditoria obrigatória de consultas, proteção das chamadas internas e explicitação das baselines de sessão e abuso. |
| `1.0.0` | 2026-09-11 | Esclarecimento da distinção entre capacidade estrutural configurada e regra contextual de domínio; aprovação formal do documento e liberação do gate para `03-entidades-e-relacionamentos.md`. |

---

## 1. Finalidade

Este documento transforma as decisões canônicas e os requisitos consolidados do Identity and Access Server — IAS em uma visão comportamental estruturada.

Ele define:

- os atores da V1;
- as responsabilidades e os limites de cada ator;
- os casos de uso necessários para cobrir o escopo aprovado da V1;
- as precondições, os fluxos e as pós-condições em nível funcional;
- os efeitos relevantes sobre contas, credenciais, sessões e autorização;
- as categorias de eventos que deverão ser auditadas;
- as responsabilidades de integração da aplicação consumidora;
- as atividades operacionais necessárias ao provisionamento e à operação da instância;
- as capacidades futuras que não poderão ser expostas parcialmente na V1;
- a rastreabilidade entre casos de uso, requisitos e decisões.

Este documento não define contratos HTTP completos, rotas definitivas, payloads, schemas, códigos de erro, entidades físicas, tabelas, migrations concretas, componentes internos ou implementação.

---

## 2. Estado e autoridade

**Registro histórico até v2.1.1:** a aprovação inicial ocorreu em 2026-09-11. A proposta atual não está aprovada. A versão 2.0.1 preservou as deliberações expressas incorporadas em 2.0.0 e sincronizou editorialmente sua rastreabilidade com `00` v4.0.1 e `01` v2.0.1, sem substituir o marco histórico. A versão 2.0.2 sincronizou o estado de Q59, Q62 e da parcela arquitetural de Q67, consultando `00` v4.1.1 e `01` v2.1.1. `01` v2.1.2 sucedeu essa versão editorialmente; 2.0.3 ajustou metadados e rastreabilidade sem alterar casos de uso. A versão 2.0.4 registra historicamente a aprovação de 06 e o gate documental então liberado para 07. A versão 2.1.0 sincronizou o caso de alteração própria de senha e o estado de Q64/Q74 com `IAS-DEC-058` a `IAS-DEC-060`; 2.1.1 corrige metadados e formatação, sem alterar os 38 casos. A aprovação posterior do 05 e o gate atual, sujeito à revisão humana pré-07, estão registrados na seção 26.

A aprovação histórica abrange os atores, casos de uso, limites, comportamentos sistêmicos, exclusões, rastreabilidade e encaminhamentos das versões então aprovadas; as alterações de IAS-UC-CRED-003 e IAS-UC-INT-004 nesta proposta dependem do gate coordenado. Ela também confirma que uma capacidade configurada por instância poderá usar vocabulário relacionado à aplicação consumidora, desde que o IAS trate sua chave como identificador opaco de permissão estrutural e não incorpore dados, condições ou decisões contextuais de domínio.

Sua interpretação deverá respeitar a seguinte precedência:

1. `00-decisoes-canônicas.md`;
2. `01-requisitos-consolidados.md`;
3. este documento;
4. backlog e plano mestre;
5. `README.md`;
6. documento-base histórico.

Detalhes deste documento não alteram o significado das decisões ou dos requisitos de maior precedência. Qualquer incompatibilidade material deverá ser resolvida em favor das fontes superiores até eventual atualização formal de `00-decisoes-canônicas.md`.

---

## 3. Limites do detalhamento

### 3.1 O que este documento estabelece

Este documento estabelece comportamento funcional observável, responsabilidades, resultados esperados, condições de rejeição e efeitos relevantes dos casos de uso.

### 3.2 O que permanece reservado

Permanecem reservados aos documentos especializados posteriores:

- entidades, atributos e relacionamentos definitivos;
- transições completas das dimensões de estado;
- catálogo de papéis e capacidades da aplicação além das restrições já canônicas, bem como escopos de serviço ainda pendentes;
- detalhes contratuais do catálogo administrativo já fixado por `IAS-DEC-043`, sem alterar suas 21 chaves;
- rotas, métodos, payloads e códigos de erro;
- esquema físico e estratégia detalhada de persistência;
- controles técnicos completos de segurança;
- formato físico da configuração;
- catálogo definitivo e schema dos eventos de auditoria;
- procedimentos executáveis de migrations, bootstrap, backup e restore;
- metodologia completa de testes e medição.

Uma referência a esses elementos neste documento indica uma necessidade comportamental, não uma definição física antecipada.

---

## 4. Fronteira comportamental

O IAS fornece as condições genéricas de identidade e acesso. A aplicação consumidora mantém e avalia o contexto de domínio.

```text
acesso permitido =
  sessão válida
  AND conta habilitada
  AND capacidade presente
  AND política genérica satisfeita
  AND regra de domínio satisfeita
```

O IAS é responsável por:

- identidade mínima;
- credenciais;
- autenticação;
- sessões;
- papéis e capacidades;
- políticas genéricas de acesso;
- emissão e renovação de tokens;
- proteção contra abuso;
- segurança e auditoria genéricas.

A aplicação consumidora é responsável por:

- perfis e dados de domínio;
- propriedade de recursos;
- vínculos e estados de negócio;
- matrículas, pagamentos, assinaturas, pedidos e reservas;
- disponibilidade profissional;
- direito contextual de acesso a conteúdo;
- decisão final de autorização quando houver regra de domínio.

A duração de um direito de domínio não se confunde com a duração da sessão ou do access token.

---

## 5. Convenções dos casos de uso

### 5.1 Identificadores

Os casos de uso utilizam o padrão `IAS-UC-<GRUPO>-NNN`.

| Grupo | Significado |
|---|---|
| `AUTH` | Autenticação e continuidade autenticada |
| `CRED` | Credenciais |
| `ACCT` | Administração de contas |
| `SESS` | Administração de sessões |
| `AUTHZ` | Papéis, capacidades e autorização estrutural |
| `INT` | Integração com a aplicação consumidora |
| `OPS` | Provisionamento e operação da instância |

Os identificadores são próprios deste documento e não substituem identificadores de decisões ou requisitos.

### 5.2 Interpretação dos fluxos

- **Fluxo principal** descreve o resultado esperado quando as condições aplicáveis são satisfeitas.
- **Fluxo alternativo** descreve uma variação válida do comportamento.
- **Condição de erro** descreve uma rejeição funcional, sem antecipar status HTTP ou código de erro.
- **Auditoria** indica a categoria mínima do evento, sem fixar seu nome físico.
- **Autorização** descreve a condição necessária, sem criar antecipadamente a chave da capacidade.

### 5.3 Regras transversais

Todos os casos de uso deverão respeitar, quando aplicável:

- minimização de dados;
- tratamento de falhas resistente a enumeração;
- proibição de registrar senhas, tokens completos, segredos, cookies e hashes de credenciais;
- propagação ou geração de `request_id`;
- rate limiting distribuído;
- validação de origem e proteção CSRF nas operações autenticadas por cookie;
- idempotência nas criações administrativas e escritas não naturalmente idempotentes;
- auditoria do resultado, do ator e do alvo;
- separação entre autorização genérica e regra contextual de domínio.

As chamadas internas realizadas pela aplicação consumidora deverão apresentar token de serviço válido, com audiência e escopos compatíveis com a operação. Uma identidade de usuário, isoladamente, não satisfaz a autenticação própria de serviço exigida para essas chamadas.

Os limites mínimos da V1 serão aplicados de forma combinada e distribuída:

```text
Login por conta normalizada: 5 tentativas em 15 minutos
Login por IP: 100 tentativas em 15 minutos
Renovação por sessão: 30 tentativas por minuto
Operações administrativas por conta: 60 por minuto
```

Esses valores somente poderão variar dentro dos pisos e tetos seguros definidos nos documentos especializados.

### 5.4 Segurança web e renovação

Os casos de autenticação, renovação e logout deverão preservar estes invariantes aprovados:

- a V1 não aceitará `remember_me` nem escolha equivalente; a persistência será determinada pela política da instância e pela categoria de acesso;
- sessões normais usarão cookie persistente, enquanto sessões administrativas usarão cookie não persistente após a sessão do navegador;
- o token de renovação será opaco, terá pelo menos 256 bits aleatórios e somente seu digest será persistido;
- o token de renovação será vinculado à sessão e à família, rotacionado atomicamente, de uso único e protegido por detecção de reutilização;
- o token de renovação será entregue exclusivamente em cookie `HttpOnly`, `Secure`, host-only, `SameSite=Lax`, com caminho restrito aos endpoints necessários e duração limitada pela sessão;
- a API consumidora nunca receberá o token de renovação;
- a V1 não suportará implantação web cross-site que exija `SameSite=None`;
- CORS utilizará allowlist exata, sem origem curinga com credenciais;
- requisições modificadoras autenticadas por cookie exigirão `Origin` presente e permitido; ausência ou divergência será rejeitada;
- o token CSRF será vinculado à sessão, enviado fora do cookie e validado pelo IAS;
- `Referer` será somente sinal complementar;
- o access token permanecerá em memória no frontend; persistência padrão em `localStorage` ou `sessionStorage` será proibida.

Os nomes de cookies, rotas, cabeçalhos não padronizados e formatos dos artefatos permanecem reservados aos documentos especializados.

### 5.5 Auditoria, privacidade e retenção

Eventos de autenticação, sessão, credencial, conta, autorização, administração, configuração sensível e chaves deverão produzir registros append-only no nível da aplicação IAS.

Cada registro deverá conter, conforme aplicável:

- tipo;
- resultado;
- instante UTC;
- ator;
- alvo;
- sessão;
- origem técnica minimizada;
- `request_id`;
- metadados permitidos.

O acesso aos registros será restrito e também auditado. Senhas, tokens completos, segredos, cookies e hashes de credenciais serão proibidos em logs e auditoria.

As retenções padrão serão:

```text
Auditoria de segurança: 365 dias
Logs operacionais: 30 dias
Métricas agregadas: 90 dias
```

Após exclusão ou anonimização de conta, a auditoria necessária à segurança preservará somente identificadores pseudonimizados, sem perfil de domínio. O schema físico, o catálogo definitivo, os limites configuráveis aprovados e os procedimentos de retenção permanecem reservados a `12-observabilidade-auditoria-e-retencao.md`.

### 5.6 Baselines não funcionais da V1

Os casos de uso e procedimentos operacionais deverão ser verificáveis contra as seguintes baselines aprovadas por instância:

```text
100.000 contas cadastradas
20.000 usuários ativos mensais
20.000 sessões simultaneamente ativas
100 requisições por segundo sustentadas
300 requisições por segundo em pico temporário

Login com senha: p95 <= 600 ms
Renovação: p95 <= 250 ms
Logout: p95 <= 250 ms
Consulta administrativa simples: p95 <= 400 ms
Escrita administrativa: p95 <= 600 ms

Disponibilidade mensal: >= 99,5%
RTO: <= 2 horas
RPO: <= 15 minutos
```

Esses valores são critérios de prontidão, não casos de uso nem teto estrutural permanente. A infraestrutura de referência, a distribuição de carga, a duração, a taxa de erro, os resultados e as evidências serão definidos e preservados em `13-testes-e-validacao.md`. A segurança do hash de senha não poderá ser reduzida para atingir a meta de login.

---


### 5.7 Guardas normativas da rodada 2026-09-21

Aplicam-se a todos os casos ACCT, CRED, SESS, AUTHZ e OPS pertinentes, conforme IAS-DEC-043–052 e IAS-REQ-FUN-059–075. Esta seção e as extensões abaixo detalham as precondições/efeitos dos casos existentes sem rotas ou schemas.

- Administração humana exige contexto e token administrativo destinados ao IAS, sessão/conta aptas, estado atual, capacidade exata, políticas e auditoria. Contexto normal não administra; novo login cria sessão distinta.
- Modificar conta, credencial ou sessão exige A(alvo) contido em A(solicitante). CRED-002 exige ainda E(alvo) contido em E(solicitante). Consultas não comparam privilégios, mas exigem capacidade e auditoria antes da entrega.
- ACCT-001 com papéis exige atribuição adicional; AUTHZ-001 com capacidades exige associação adicional. Atribuir papel exige todas as suas capacidades ativas, mesmo já possuídas pelo alvo. Associar capacidade ativa exige possuí-la. Criar capacidade não a concede.
- AUTHZ-004: capacidade ativa em papel ativo exige posse, mesmo sem titulares. Se capacidade inativa ou papel inativo, Q81 dispensa posse e mantém permissão específica/guardas. AUTHZ-006: papel ativo exige capacidades efetivamente perdidas; papel inativo dispensa capacidades do papel, mantendo autoridade sobre conta alvo. Não criar vínculos com inativos nem reativá-los.
- Desativar papel exige todas as suas capacidades ativas; desativar capacidade ativa da aplicação exige sua posse. Definições do catálogo ias. não são editáveis/desativáveis/excluíveis localmente. Sem exclusão física administrativa de papéis/capacidades.
- Alteração indireta exige autoridade sobre todas as contas cujo R/E mudar; rejeição integral se algum alvo fora de alcance. Último administrador completo é protegido nas operações ordinárias; contenção obrigatória confirmada prevalece. Sem bypass por classificar indevidamente uma operação como segurança.
- Mudança de R ou E atualiza versão. Perda de qualquer capacidade administrativa efetiva revoga todas as sessões administrativas, inclusive autora. Remoção redundante sem mudança de R/E, descrição e repetição sem mudança não incrementam. Sem revogação por perda inexistente.
- SESS-003 exige alcance explícito: todas as sessões, normais ou administrativas, sem filtros arbitrários. SESS-002 continua individual.
- Estado/autoridade devem ser válidos na efetivação coordenada; concluir efeitos antes do sucesso, rejeitar autorização não representável, sem truncamento. Escrita ordinária exige auditoria durável. Contenção degradada segue `IAS-DEC-050` e a evidência mínima no PostgreSQL definida em `IAS-DEC-060`.
- Repetição idempotente não refaz efeitos e exige autorização atual para acessar resultado. Capacidade da operação é verificada antes de procurar/revelar alvo; leituras internas de verificação não são respostas públicas.
- OPS-003/004 não concedem silenciosamente poderes adicionais em repetição. OPS-010/011 são procedimentos explícitos distintos; primeira conta e atualização devem assegurar administração completa. Recuperação após perda por segurança continua reservada, sem novo fluxo inferido.
- CRED-001 mantém senha atual e preservação condicional da sessão autora; CRED-003 incorpora 10-Q01: disabled revoga todas as sessões ativas da conta e famílias, com auditoria na mesma transação, sem alterar account_status. Na rodada de autorização original, Q46–Q79 permaneciam abertas; deliberações posteriores estão registradas na seção 26.

#### Matriz capacidade–caso–requisito

| Capacidade | Casos de uso | Requisitos |
|---|---|---|
| `ias.accounts.create` | `IAS-UC-ACCT-001` | `IAS-REQ-FUN-001`, `IAS-REQ-FUN-060` |
| `ias.accounts.read` | `IAS-UC-ACCT-002` | `IAS-REQ-FUN-002`, `IAS-REQ-FUN-067` |
| `ias.accounts.disable` | `IAS-UC-ACCT-004` | `IAS-REQ-FUN-061`, `IAS-REQ-FUN-062` |
| `ias.credentials.replace` | `IAS-UC-CRED-002` | `IAS-REQ-FUN-061` |
| `ias.credentials.disable` | `IAS-UC-CRED-003` | `IAS-REQ-FUN-015`, `IAS-REQ-FUN-061` |
| `ias.credentials.mark_compromised` | `IAS-UC-CRED-003` | `IAS-REQ-FUN-030`, `IAS-REQ-FUN-061` |
| `ias.sessions.read` | `IAS-UC-SESS-001` | `IAS-REQ-FUN-027`, `IAS-REQ-FUN-067` |
| `ias.sessions.revoke` | `IAS-UC-SESS-002` | `IAS-REQ-FUN-026`, `IAS-REQ-FUN-061` |
| `ias.sessions.revoke_all` | `IAS-UC-SESS-003` | `IAS-REQ-FUN-028`, `IAS-REQ-FUN-061` |
| `ias.roles.create` | `IAS-UC-AUTHZ-001` | `IAS-REQ-FUN-038`, `IAS-REQ-FUN-060` |
| `ias.roles.read` | `IAS-UC-AUTHZ-001`, `IAS-UC-AUTHZ-009` | `IAS-REQ-FUN-067` |
| `ias.roles.deactivate` | `IAS-UC-AUTHZ-001` | `IAS-REQ-FUN-060`, `IAS-REQ-FUN-062` |
| `ias.roles.update_description` | `IAS-UC-AUTHZ-007` | `IAS-REQ-FUN-066` |
| `ias.capabilities.create` | `IAS-UC-AUTHZ-002` | `IAS-REQ-FUN-039`, `IAS-REQ-FUN-059` |
| `ias.capabilities.read` | `IAS-UC-AUTHZ-002`, `IAS-UC-AUTHZ-010` | `IAS-REQ-FUN-067` |
| `ias.capabilities.deactivate` | `IAS-UC-AUTHZ-002` | `IAS-REQ-FUN-060`, `IAS-REQ-FUN-062` |
| `ias.capabilities.update_description` | `IAS-UC-AUTHZ-008` | `IAS-REQ-FUN-066` |
| `ias.account_roles.assign` | `IAS-UC-AUTHZ-005` | `IAS-REQ-FUN-060`, `IAS-REQ-FUN-061` |
| `ias.account_roles.remove` | `IAS-UC-AUTHZ-006` | `IAS-REQ-FUN-060`, `IAS-REQ-FUN-072` |
| `ias.role_capabilities.assign` | `IAS-UC-AUTHZ-003` | `IAS-REQ-FUN-060` |
| `ias.role_capabilities.remove` | `IAS-UC-AUTHZ-004` | `IAS-REQ-FUN-060`, `IAS-REQ-FUN-072` |

## 6. Atores da V1

### IAS-ACTOR-001 — Usuário final

Pessoa que utiliza uma conta para autenticar-se e acessar uma aplicação consumidora.

**Responsabilidades:**

- apresentar sua própria credencial;
- manter sob seu controle os fatores e segredos que lhe forem confiados;
- encerrar a sessão atual quando necessário;
- fornecer a senha atual ao alterar a própria senha;
- atender às restrições genéricas aplicáveis à conta e à sessão.

**Limites:**

- não cria a própria conta na V1;
- não recupera autonomamente o acesso na V1;
- não lista nem revoga outras sessões na V1;
- não administra papéis, capacidades ou outras contas.

### IAS-ACTOR-002 — Administrador humano do IAS

Pessoa autorizada a executar operações administrativas por API.

**Responsabilidades:**

- autenticar-se sob a política administrativa;
- criar contas;
- consultar e desabilitar contas dentro do alcance autorizado;
- substituir credenciais quando necessário;
- administrar papéis, capacidades e vínculos autorizados;
- consultar e revogar sessões dentro de seu alcance;
- executar somente operações cobertas por capacidades explícitas.

**Limites:**

- não possui bypass implícito de autorização;
- não recebe poderes apenas por ser identificado como administrador;
- não administra regras ou dados de domínio;
- não utiliza painel administrativo na V1.

### IAS-ACTOR-003 — Aplicação consumidora autenticada como serviço

Serviço independente que integra sua aplicação ao IAS.

**Responsabilidades:**

- proteger seu `client_id` e segredo;
- obter token de serviço quando necessário;
- validar localmente access tokens de usuário;
- combinar autorização genérica com regras de domínio;
- correlacionar `sub` com o perfil de domínio;
- criar ou atualizar o perfil de domínio idempotentemente;
- impedir acesso dependente de perfil enquanto sua própria consistência não estiver satisfeita.

**Limites:**

- não recebe o refresh token;
- não recebe poderes administrativos automaticamente;
- não delega ao IAS decisões contextuais de domínio;
- não cria foreign key entre seu banco e o banco do IAS.

### IAS-ACTOR-004 — Operador da instância

Pessoa ou processo operacional autorizado a preparar e manter uma instância isolada.

**Responsabilidades:**

- fornecer configuração, segredos e chaves;
- executar migrations e bootstrap por comandos separados;
- provisionar com segurança a primeira conta administrativa;
- verificar disponibilidade e prontidão;
- executar backup, restore e atividades de recuperação;
- preservar isolamento, rastreabilidade e segurança operacional.

**Limites:**

- operações técnicas não concedem bypass implícito nas APIs administrativas;
- segredos e senhas não poderão ser impressos ou registrados;
- restore não poderá reativar silenciosamente sessões ou credenciais revogadas.

---

## 7. Participantes externos e fronteiras técnicas

Os participantes abaixo ajudam a descrever interações, mas não acrescentam atores de produto à lista aprovada:

| Participante | Papel na interação |
|---|---|
| Navegador ou cliente | Envia credenciais ao IAS, mantém access token em memória e envia o cookie de renovação somente ao IAS. |
| Frontend consumidor | Coordena login, renovação serializada, logout e remoção do estado local. |
| API consumidora | Valida access token localmente e aplica regras de domínio. |
| PostgreSQL | Persiste o estado próprio da instância. |
| Mecanismo de segredos | Fornece segredos e chaves privadas sem incorporá-los ao banco ou repositório. |
| Infraestrutura de observabilidade | Recebe logs, métricas e traces minimizados e configura alertas externos. |
| Infraestrutura de backup | Preserva e restaura dados segundo RPO e RTO aprovados. |

---

## 8. Visão geral dos casos de uso da V1

| ID | Caso de uso | Ator principal |
|---|---|---|
| `IAS-UC-AUTH-001` | Autenticar com e-mail e senha | Usuário final ou administrador humano |
| `IAS-UC-AUTH-002` | Renovar silenciosamente a autenticação | Usuário final ou administrador humano |
| `IAS-UC-AUTH-003` | Encerrar a sessão atual | Usuário final ou administrador humano |
| `IAS-UC-CRED-001` | Alterar a própria senha | Usuário final ou administrador humano |
| `IAS-UC-CRED-002` | Substituir credencial administrativamente | Administrador humano |
| `IAS-UC-CRED-003` | Invalidar credencial administrativamente | Administrador humano |
| `IAS-UC-ACCT-001` | Criar conta administrativamente | Administrador humano |
| `IAS-UC-ACCT-002` | Consultar conta | Administrador humano |
| `IAS-UC-ACCT-004` | Desabilitar conta | Administrador humano |
| `IAS-UC-SESS-001` | Consultar sessões de uma conta | Administrador humano |
| `IAS-UC-SESS-002` | Revogar uma sessão administrativamente | Administrador humano |
| `IAS-UC-SESS-003` | Revogar sessões aplicáveis de uma conta | Administrador humano |
| `IAS-UC-AUTHZ-001` | Gerenciar papel | Administrador humano |
| `IAS-UC-AUTHZ-002` | Gerenciar capacidade | Administrador humano |
| `IAS-UC-AUTHZ-003` | Associar capacidade a papel | Administrador humano |
| `IAS-UC-AUTHZ-004` | Remover capacidade de papel | Administrador humano |
| `IAS-UC-AUTHZ-005` | Atribuir papel a conta | Administrador humano |
| `IAS-UC-AUTHZ-006` | Remover papel de conta | Administrador humano |
| `IAS-UC-INT-001` | Obter material público de validação | Aplicação consumidora |
| `IAS-UC-INT-002` | Validar access token localmente | Aplicação consumidora |
| `IAS-UC-INT-003` | Compor a autorização final | Aplicação consumidora |
| `IAS-UC-INT-004` | Autenticar aplicação consumidora | Aplicação consumidora |
| `IAS-UC-INT-005` | Sincronizar perfil de domínio idempotentemente | Aplicação consumidora |
| `IAS-UC-OPS-001` | Configurar a instância | Operador da instância |
| `IAS-UC-OPS-002` | Executar migrations | Operador da instância |
| `IAS-UC-OPS-003` | Executar bootstrap | Operador da instância |
| `IAS-UC-OPS-004` | Provisionar a primeira conta administrativa | Operador da instância |
| `IAS-UC-OPS-005` | Gerenciar material criptográfico | Operador da instância |
| `IAS-UC-OPS-006` | Verificar disponibilidade | Operador da instância |
| `IAS-UC-OPS-007` | Verificar prontidão | Operador da instância |
| `IAS-UC-OPS-008` | Executar backup | Operador da instância |
| `IAS-UC-OPS-009` | Executar restore | Operador da instância |
| `IAS-UC-AUTHZ-007` | Editar descrição de papel | Administrador humano |
| `IAS-UC-AUTHZ-008` | Editar descrição de capacidade da aplicação | Administrador humano |
| `IAS-UC-AUTHZ-009` | Listar catálogo de papéis | Administrador humano |
| `IAS-UC-AUTHZ-010` | Listar catálogo de capacidades | Administrador humano |
| `IAS-UC-OPS-010` | Efetuar primeira concessão operacional explícita | Operador da instância |
| `IAS-UC-OPS-011` | Ativar atualização com novas capacidades administrativas | Operador da instância |

---

## 9. Casos de uso — autenticação e continuidade

### IAS-UC-AUTH-001 — Autenticar com e-mail e senha

**Objetivo:** autenticar uma conta apta, criar uma sessão persistente e emitir os artefatos iniciais de acesso.

**Ator principal:** usuário final ou administrador humano.  
**Atores secundários:** navegador ou cliente.

**Gatilho:** o ator apresenta e-mail e senha ao IAS.

**Precondições:**

- a instância está disponível e apta a autenticar;
- a origem é permitida quando a interação ocorre pelo navegador;
- a tentativa não foi impedida pelos controles de abuso aplicáveis.
- para criação de sessão administrativa, a autenticação ocorre em contexto administrativo explicitamente reconhecido e a conta possui autorização administrativa aplicável.

**Fluxo principal:**

1. O IAS recebe o e-mail e a senha pelo canal protegido.
2. O IAS normaliza o e-mail segundo a regra canônica.
3. O IAS aplica os limites por conta normalizada e por IP.
4. O IAS verifica a credencial sem revelar externamente se a conta existe.
5. O IAS verifica as dimensões de estado e as políticas genéricas aplicáveis.
6. O IAS determina a categoria da sessão. A categoria administrativa somente é aplicada quando o contexto administrativo foi explicitamente reconhecido e a conta possui autorização administrativa aplicável; a forma contratual de representar esse contexto permanece reservada aos documentos 05 e 08.
7. O IAS revoga a sessão ativa mais antiga caso o limite simultâneo aplicável seja excedido.
8. O IAS cria uma sessão persistente com limites de inatividade e absoluto apropriados.
9. O IAS emite access token curto com os papéis, capacidades efetivas e a versão de autorização atuais.
10. O IAS entrega o mecanismo de renovação somente em cookie protegido e fornece o token CSRF aplicável.
11. O IAS registra o resultado da autenticação e a criação da sessão.

**Fluxos alternativos:**

- Se o hash estiver em versão anterior aprovada, o IAS poderá realizar `rehash` oportunista após a autenticação válida.
- Para contexto administrativo, o IAS aplica duração, persistência e limite simultâneo mais restritivos.

**Condições de erro:**

- credencial inválida;
- conta ou credencial não apta;
- bloqueio temporário ou limite excedido;
- origem não permitida;
- falha na criação consistente da sessão ou dos artefatos.

As respostas externas de autenticação não deverão permitir enumeração da conta ou inferência desnecessária sobre seu estado.

**Pós-condições:**

- em sucesso, existe uma sessão persistente ativa e artefatos válidos associados;
- em falha, nenhuma sessão autenticada é criada;
- o access token permanece separado da duração percebida da sessão.

**Autorização:** não exige sessão prévia; depende das políticas públicas de autenticação.  
**Efeitos:** cria sessão e família de renovação; poderá revogar a sessão mais antiga.  
**Auditoria:** tentativa de autenticação, resultado, bloqueio, limite excedido, recuperação do bloqueio e revogação por limite, quando aplicáveis.  
**Rastreabilidade:** `IAS-DEC-005`, `IAS-DEC-006`, `IAS-DEC-008`, `IAS-DEC-015`, `IAS-DEC-019`, `IAS-DEC-021`, `IAS-DEC-023`, `IAS-DEC-027` a `IAS-DEC-033`; `IAS-REQ-FUN-003`, `IAS-REQ-FUN-004`, `IAS-REQ-FUN-017`, `IAS-REQ-FUN-018`, `IAS-REQ-FUN-020`, `IAS-REQ-FUN-021`, `IAS-REQ-FUN-023`, `IAS-REQ-FUN-029` a `IAS-REQ-FUN-035`, `IAS-REQ-FUN-049` a `IAS-REQ-FUN-053`.  
**Critérios de aceite:** o sucesso cria exatamente uma sessão consistente; falhas não criam sessão nem revelam existência da conta; limites e categoria de sessão são respeitados; segredos não aparecem em logs ou respostas indevidas.

### IAS-UC-AUTH-002 — Renovar silenciosamente a autenticação

**Objetivo:** emitir novo access token sem reapresentação da senha enquanto sessão e conta permanecerem aptas.

**Ator principal:** usuário final ou administrador humano.  
**Atores secundários:** frontend consumidor.

**Gatilho:** o cliente solicita renovação ao IAS utilizando o cookie protegido e a prova CSRF aplicável.

**Precondições:**

- existe mecanismo de renovação associado a uma sessão;
- a requisição atende às regras de cookie, origem, CORS e CSRF;
- o limite de renovação não foi excedido.

**Fluxo principal:**

1. O IAS valida origem, token CSRF e limites aplicáveis.
2. O IAS localiza a sessão e a família pelo digest do token de renovação.
3. O IAS verifica revogação, inatividade, expiração absoluta, aptidão atual da conta, comprometimento da credencial e outras condições expressamente definidas como impeditivas de renovação.
4. O IAS verifica se o token é o membro válido e ainda não consumido da família.
5. O IAS consome e rotaciona atomicamente o token de renovação.
6. O IAS atualiza o último uso da sessão de forma atômica, sem ampliar seu limite absoluto.
7. O IAS emite novo access token com a autorização vigente.
8. O IAS entrega o novo token de renovação exclusivamente em cookie protegido.
9. O IAS registra o resultado da renovação.

**Fluxos alternativos:**

- Uma renovação concorrente dentro da janela máxima de cinco segundos recebe erro seguro e recuperável, sem receber novamente o token emitido.
- O frontend serializa renovações entre abas. Uma nova tentativa após concorrência somente utiliza o mecanismo de renovação vigente disponibilizado pelo fluxo vencedor, conforme o contrato posterior; o token já consumido não é reenviado.

**Condições de erro:**

- sessão ausente, revogada, inativa ou expirada;
- conta não apta, credencial comprometida ou outra condição expressamente definida como impeditiva de renovação;
- token inválido, consumido ou reutilizado;
- origem, CSRF ou CORS inválido;
- limite de renovação excedido;
- falha na rotação atômica.

**Pós-condições:**

- em sucesso, a sessão permanece ativa, o token anterior foi consumido e novos artefatos foram emitidos;
- reutilização confirmada fora da janela técnica revoga a família e a sessão;
- falha nunca estende a validade absoluta da sessão.

**Autorização:** sessão e conta aptas; mecanismo de renovação válido.  
**Efeitos:** rotaciona o token de renovação, atualiza o último uso e poderá revogar sessão e família por reutilização.  
**Auditoria:** renovação bem-sucedida ou rejeitada, reutilização, limite excedido e revogação decorrente.  
**Rastreabilidade:** `IAS-DEC-005`, `IAS-DEC-008`, `IAS-DEC-027` a `IAS-DEC-033`; `IAS-REQ-FUN-024` a `IAS-REQ-FUN-026`, `IAS-REQ-FUN-030`, `IAS-REQ-FUN-034`, `IAS-REQ-FUN-035`, `IAS-REQ-FUN-049` a `IAS-REQ-FUN-053`.  
**Critérios de aceite:** não há renovação após expiração ou revogação; a rotação é atômica e de uso único; reapresentação de membro consumido dentro da janela técnica e reuse confirmado após ela recebem os tratamentos de 10 §6.2, sem presumir legitimidade pela rapidez da reapresentação; a autorização emitida corresponde à versão atual.

### IAS-UC-AUTH-003 — Encerrar a sessão atual

**Objetivo:** encerrar a sessão utilizada pelo ator e impedir novas renovações.

**Ator principal:** usuário final ou administrador humano.  
**Atores secundários:** frontend consumidor.

**Gatilho:** o ator solicita logout.

**Precondições:** a requisição atende às proteções aplicáveis às operações autenticadas por cookie.

**Fluxo principal:**

1. O IAS identifica a sessão associada à requisição.
2. O IAS valida origem e proteção CSRF aplicáveis.
3. O IAS revoga idempotentemente a sessão e sua família de renovação.
4. O IAS invalida ou remove o cookie conforme o contrato futuro.
5. O IAS registra o logout.
6. O frontend remove seu estado local de autenticação após a confirmação.

**Fluxo alternativo:** se a sessão já estiver encerrada ou não puder mais renovar, o resultado idempotente não a reativa.

**Condições de erro:** origem ou proteção CSRF inválida; falha que impeça confirmar a revogação.

**Pós-condições:** a sessão não emite novos tokens; access token já emitido poderá permanecer tecnicamente válido até sua expiração curta; o estado local do cliente é removido.

**Autorização:** posse válida do mecanismo associado à sessão, conforme contrato.  
**Efeitos:** revoga a sessão atual e a família de renovação.  
**Auditoria:** logout e resultado.  
**Rastreabilidade:** `IAS-DEC-005`, `IAS-DEC-028`, `IAS-DEC-032`; `IAS-REQ-FUN-019`, `IAS-REQ-FUN-026`, `IAS-REQ-FUN-035`, `IAS-REQ-FUN-050`, `IAS-REQ-FUN-051`, `IAS-REQ-INT-007`.  
**Critérios de aceite:** logout é idempotente; nenhuma renovação posterior é aceita; o cliente não mantém autenticação local ativa após confirmação.

---

## 10. Casos de uso — credenciais

### IAS-UC-CRED-001 — Alterar a própria senha

**Objetivo:** permitir que uma conta autenticada substitua sua senha mediante confirmação da senha atual.

**Ator principal:** usuário final ou administrador humano.

**Gatilho:** o ator solicita alteração de senha.

**Precondições:**

- existe sessão autenticada e apta;
- a conta e a credencial permitem a operação;
- a senha atual é apresentada pelo canal protegido.

**Fluxo principal:**

1. O IAS valida a sessão, a conta e a política aplicável.
2. O IAS verifica a senha atual.
3. O IAS valida a nova senha contra a política vigente e a blocklist versionada.
4. O IAS deriva e persiste a nova representação da senha com parâmetros versionados.
5. O IAS revoga todas as demais sessões da conta.
6. O IAS mantém a sessão responsável pela mudança e a mesma família de renovação somente mediante consumo do membro anterior e emissão de exatamente um sucessor vinculado a ele, sem dois membros utilizáveis após a confirmação.
7. O IAS registra a alteração e as revogações relacionadas.

**Condições de erro:** senha atual inválida; nova senha incompatível com a política; conta, credencial ou sessão não apta; falha que impeça a alteração e seus efeitos consistentes.

**Pós-condições:** a senha anterior não autentica; as demais sessões não renovam; a sessão responsável, quando preservada, utiliza novos artefatos.

**Autorização:** sessão autenticada da própria conta e confirmação da senha atual.  
**Efeitos:** substitui a credencial e revoga as demais sessões.  
**Auditoria:** tentativa, resultado, alteração de credencial e revogações.  
**Rastreabilidade:** `IAS-DEC-021`, `IAS-DEC-022`, `IAS-DEC-028`, `IAS-DEC-039`, `IAS-DEC-058`; `IAS-REQ-FUN-010`, `IAS-REQ-FUN-011`, `IAS-REQ-FUN-016`, `IAS-REQ-FUN-030`, `IAS-REQ-FUN-052`, `IAS-REQ-FUN-053`.  
**Critérios de aceite:** exige senha atual; aplica a política aprovada; não persiste ou registra texto claro; revoga as demais sessões; falha não deixa credencial ou sessões em estado parcial observável.

### IAS-UC-CRED-002 — Substituir credencial administrativamente

**Objetivo:** substituir a senha de uma conta que não pode recuperá-la autonomamente na V1.

**Ator principal:** administrador humano.

**Gatilho:** administrador autorizado solicita substituição da credencial e fornece a nova senha inicial pelo canal administrativo protegido.

**Precondições:**

- administrador autenticado sob política administrativa;
- capacidade explícita para substituir credencial;
- alvo identificado;
- requisição explicitamente autorizada e protegida contra repetição indevida.

**Fluxo principal:**

1. O IAS valida sessão, conta, capacidade e política administrativa do ator.
2. O IAS valida a nova senha contra a política vigente.
3. O IAS substitui a representação da credencial sem persistir texto claro.
4. O IAS revoga todas as sessões da conta alvo.
5. O IAS registra o ator, o alvo, o resultado e as revogações.
6. A entrega da nova senha ao titular ocorre por canal externo sob responsabilidade operacional.

**Condições de erro:** administrador não autorizado; alvo inválido; senha rejeitada; conflito de idempotência; falha que impeça substituição e revogação consistentes.

**Pós-condições:** a credencial anterior não autentica; todas as sessões anteriores da conta alvo deixam de renovar; o IAS não retorna nem registra posteriormente a senha fornecida.

**Autorização:** capacidade administrativa explícita, sem bypass.  
**Efeitos:** substitui a credencial e revoga todas as sessões da conta alvo.  
**Auditoria:** tentativa, ator, alvo, resultado e revogações, sem conteúdo da senha.  
**Rastreabilidade:** `IAS-DEC-022`, `IAS-DEC-024`, `IAS-DEC-026`, `IAS-DEC-028`, `IAS-DEC-037`, `IAS-DEC-039`; `IAS-REQ-FUN-009`, `IAS-REQ-FUN-010`, `IAS-REQ-FUN-015`, `IAS-REQ-FUN-016`, `IAS-REQ-FUN-030`, `IAS-REQ-FUN-052`, `IAS-REQ-FUN-053`.  
**Critérios de aceite:** exige autorização explícita; aplica política de senha; revoga todas as sessões do alvo; não implementa recuperação autônoma, senha temporária ou troca obrigatória.

### IAS-UC-CRED-003 — Invalidar credencial administrativamente

**Objetivo:** tornar uma credencial inapta para novas autenticações, sem criar automaticamente uma credencial substituta.

**Ator principal:** administrador humano.

**Gatilho:** administrador autorizado solicita a invalidação da credencial de uma conta, inclusive por comprometimento confirmado quando aplicável.

**Precondições:**

- administrador autenticado sob política administrativa;
- capacidade explícita para invalidar credencial;
- conta e credencial alvo identificadas;
- motivo da invalidação informado dentro da classificação admitida posteriormente.

**Fluxo principal:**

1. O IAS valida sessão, conta, capacidade e política administrativa do ator.
2. O IAS verifica se a credencial alvo pode sofrer a transição solicitada.
3. O IAS altera `credential_status` para `disabled` ou `compromised`, conforme o motivo autorizado.
4. Quando `credential_status = compromised`, o IAS preserva a contenção aprovada: revoga todas as sessões pertinentes da conta e famílias, com motivo `credential_compromised` e guardas próprias.
5. Quando `credential_status = disabled`, o IAS revoga todas as sessões ativas da conta (normais e administrativas) e famílias correspondentes, com motivo `credential_disabled`, impedindo login e refresh. Credencial, revogações e auditoria obrigatória são confirmadas na mesma transação PostgreSQL, conforme 10-Q01/10 §8.1; `account_status` não muda.
6. O IAS registra ator, alvo, motivo, resultado e revogações realizadas, sem registrar material da credencial.

**Fluxo alternativo:** uma invalidação compatível já efetivada não reativa a credencial e não altera por si só o estado das sessões além dos efeitos expressamente definidos.

**Condições de erro:** administrador não autorizado; conta ou credencial inexistente; transição ou motivo incompatível; falha que impeça a invalidação, as revogações obrigatórias ou a auditoria consistente, tanto em disabled quanto em compromised; não confirmar sucesso parcial.

**Pós-condições:** a credencial não pode ser utilizada em novas autenticações; quando comprometida, nenhuma sessão pertinente pode renovar; quando desabilitada, todas as sessões antes ativas e famílias correspondentes estão revogadas e não podem renovar, sem alterar account_status; access tokens anteriores podem ser aceitos localmente até exp; nenhuma senha substituta é criada ou entregue.

**Autorização:** capacidade administrativa explícita, sem bypass.  
**Efeitos:** altera `credential_status`; se o novo estado for `compromised`, revoga todas as sessões pertinentes; se for `disabled`, revoga todas as sessões ativas (ambas as categorias) e famílias conforme 10-Q01, no mesmo efeito auditado; os motivos e guardas dos dois estados são distintos.  
**Auditoria:** tentativa, ator, alvo, motivo, resultado e revogações.  
**Rastreabilidade:** `IAS-DEC-023`, `IAS-DEC-024`, `IAS-DEC-026`, `IAS-DEC-028`, `IAS-DEC-039`, `IAS-DEC-054`; `IAS-REQ-FUN-015`, `IAS-REQ-FUN-017`, `IAS-REQ-FUN-026`, `IAS-REQ-FUN-030`, `IAS-REQ-FUN-053`, `IAS-REQ-FUN-076`; decisão humana 10-Q01/Q07; `10` §§8.1–8.2.  
**Critérios de aceite:** toda credencial inválida deixa de autenticar; comprometimento revoga todas as sessões pertinentes; desabilitação revoga todas as sessões ativas e famílias, bloqueia login/refresh e falha integralmente se algum efeito obrigatório não puder ser confirmado; account_status permanece e JWT anterior não recebe promessa de revogação instantânea global; invalidação não substitui a credencial; motivo e resultado são auditáveis; nenhuma capacidade futura de recuperação é exposta.

---

## 11. Casos de uso — administração de contas

### IAS-UC-ACCT-001 — Criar conta administrativamente

**Objetivo:** criar uma identidade mínima do IAS segundo a única política de criação admitida na V1.

**Ator principal:** administrador humano.

**Gatilho:** administrador autorizado solicita criação de uma conta com e-mail, nome de exibição opcional, senha inicial e papéis permitidos quando aplicável.

**Precondições:**

- administrador autenticado sob política administrativa;
- capacidade explícita para criar conta;
- `creation_policy = administrator_only`;
- requisição contém chave de idempotência válida.

**Fluxo principal:**

1. O IAS valida sessão, conta, capacidade e política do administrador.
2. O IAS normaliza e valida o e-mail.
3. O IAS garante unicidade pelo e-mail normalizado.
4. O IAS valida os dados mínimos e a senha inicial.
5. O IAS valida os papéis informados, quando houver.
6. Sob a política vigente `creation_policy = administrator_only`, o IAS cria a conta com identificador interno opaco e registra `creation_origin = administrator`, `verification_status = not_required`, `approval_status = not_required`, `must_change_password = false` e datas aplicáveis.
7. O IAS persiste somente a representação derivada da senha.
8. O IAS registra a criação, o ator e os vínculos realizados.
9. O IAS retorna somente dados permitidos e nunca retorna a senha após a criação.

**Fluxo alternativo:** repetição compatível com a mesma chave de idempotência produz o resultado definido pelo contrato sem duplicar a conta.

**Condições de erro:** administrador não autorizado; e-mail inválido ou já utilizado; senha rejeitada; papel inválido; conflito de idempotência; falha transacional.

**Pós-condições:** existe uma identidade própria do IAS sem perfil de domínio; a senha em texto claro não foi persistida; a origem e os estados iniciais explicitamente aprovados foram registrados; a criação ocorreu sob a política `administrator_only`, sem antecipar se essa política será materializada como atributo da conta. Os valores iniciais definitivos de `account_status` e `credential_status` serão formalizados em `04-estados-e-transicoes.md` sem contrariar a aptidão exigida para os fluxos da V1.

**Autorização:** capacidade administrativa explícita para criação e, quando aplicável, para atribuição dos papéis solicitados.  
**Efeitos:** cria conta, credencial e vínculos iniciais autorizados; não cria sessão para a conta alvo.  
**Auditoria:** criação, ator, alvo, resultado e vínculos, sem senha.  
**Rastreabilidade:** `IAS-DEC-002`, `IAS-DEC-003`, `IAS-DEC-013`, `IAS-DEC-019` a `IAS-DEC-024`, `IAS-DEC-037`, `IAS-DEC-039`; `IAS-REQ-FUN-001` a `IAS-REQ-FUN-010`, `IAS-REQ-FUN-016`, `IAS-REQ-FUN-052`, `IAS-REQ-FUN-053`.  
**Critérios de aceite:** somente administrador autorizado cria conta; normalização e unicidade são consistentes; estados iniciais respeitam a V1; nenhum dado de domínio ou segredo indevido é persistido ou retornado.

### IAS-UC-ACCT-002 — Consultar conta

**Objetivo:** obter a representação administrativa minimizada de uma conta individual, como consulta instrumental às operações administrativas aprovadas sobre conta, credencial, papel e sessão.

**Ator principal:** administrador humano.

**Gatilho:** administrador autorizado solicita uma conta por identificador admitido no contrato futuro.

**Precondições:** administrador autenticado e autorizado.

**Fluxo principal:**

1. O IAS valida sessão, conta, capacidade e política do administrador.
2. O IAS localiza a conta dentro da mesma instância.
3. O IAS retorna somente identidade mínima, dimensões de estado e informações administrativas permitidas.
4. O IAS registra a consulta administrativa e seu resultado.

**Condições de erro:** administrador não autorizado; alvo não localizado; identificador inválido.

**Pós-condições:** nenhum estado da conta é alterado.

**Limite:** este caso cobre somente consulta individual por identificador admitido. Não estabelece listagem geral, pesquisa, filtros ou descoberta de contas, que exigiriam fundamento normativo próprio.

**Autorização:** capacidade administrativa explícita de consulta.  
**Efeitos:** nenhum efeito sobre credenciais ou sessões.  
**Auditoria:** consulta administrativa, ator, alvo e resultado; falhas de autorização também são auditadas. O schema e os metadados permitidos permanecem reservados ao documento especializado.  
**Rastreabilidade:** `IAS-DEC-003`, `IAS-DEC-017`, `IAS-DEC-019`, `IAS-DEC-023`, `IAS-DEC-026`, `IAS-DEC-039`; `IAS-REQ-FUN-002`, `IAS-REQ-FUN-004`, `IAS-REQ-FUN-008`, `IAS-REQ-FUN-053`.  
**Critérios de aceite:** retorna somente dados da instância e da fronteira do IAS; não retorna hash, segredo, token ou perfil de domínio; não permite listagem, pesquisa ou descoberta de contas por inferência.

### IAS-UC-ACCT-004 — Desabilitar conta

**Objetivo:** impedir autenticação e continuidade autenticada de uma conta.

**Ator principal:** administrador humano.

**Gatilho:** administrador autorizado solicita alteração de `account_status` para `disabled`.

**Precondições:** administrador autenticado e autorizado; conta alvo existente.

**Fluxo principal:**

1. O IAS valida sessão, conta, capacidade e política do administrador.
2. O IAS verifica a transição permitida de `account_status`.
3. O IAS desabilita a conta.
4. O IAS revoga todas as sessões pertinentes da conta.
5. O IAS registra a alteração e as revogações.

**Fluxo alternativo:** solicitação compatível para conta já desabilitada não reativa nem duplica efeitos indevidos.

**Condições de erro:** administrador não autorizado; conta inexistente; transição inválida; falha que impeça alteração e revogação consistentes.

**Pós-condições:** a conta não autentica e suas sessões não renovam; access tokens já emitidos poderão permanecer localmente válidos somente até a expiração curta.

**Autorização:** capacidade administrativa explícita.  
**Efeitos:** altera `account_status` e revoga todas as sessões pertinentes.  
**Auditoria:** desabilitação, ator, alvo, resultado e revogações.  
**Rastreabilidade:** `IAS-DEC-023`, `IAS-DEC-026`, `IAS-DEC-028`, `IAS-DEC-039`; `IAS-REQ-FUN-004`, `IAS-REQ-FUN-017`, `IAS-REQ-FUN-026`, `IAS-REQ-FUN-030`, `IAS-REQ-FUN-042`, `IAS-REQ-FUN-053`.  
**Critérios de aceite:** desabilitação impede login e renovação; todas as sessões pertinentes são revogadas; a operação é atômica no nível comportamental e auditada.

---

## 12. Casos de uso — administração de sessões

### IAS-UC-SESS-001 — Consultar sessões de uma conta

**Objetivo:** permitir que administrador autorizado identifique a sessão atual e as sessões de uma conta.

**Ator principal:** administrador humano.

**Gatilho:** administrador solicita as sessões de uma conta autorizada.

**Precondições:** administrador autenticado e autorizado; conta alvo identificada.

**Fluxo principal:**

1. O IAS valida sessão, conta, capacidade e política do administrador.
2. O IAS localiza as sessões da conta alvo.
3. O IAS aplica paginação quando necessária.
4. O IAS retorna somente identificador opaco, estado e dados técnicos mínimos necessários à administração.
5. O IAS registra a consulta administrativa e seu resultado.

**Condições de erro:** administrador não autorizado; conta inexistente; cursor inválido.

**Pós-condições:** nenhuma sessão é modificada.

**Autorização:** capacidade administrativa explícita para consultar sessões.  
**Efeitos:** nenhum.  
**Auditoria:** consulta administrativa, ator, alvo e resultado; falhas de autorização também são auditadas. O schema e os metadados permitidos permanecem reservados ao documento especializado.  
**Rastreabilidade:** `IAS-DEC-026`, `IAS-DEC-028`, `IAS-DEC-037`, `IAS-DEC-039`; `IAS-REQ-FUN-027`, `IAS-REQ-FUN-053`.  
**Critérios de aceite:** somente administrador consulta sessões por conta na V1; dados expostos são mínimos; nenhum segredo de renovação é retornado.

### IAS-UC-SESS-002 — Revogar uma sessão administrativamente

**Objetivo:** revogar uma sessão específica autorizada.

**Ator principal:** administrador humano.

**Gatilho:** administrador solicita revogação por identificador de sessão.

**Precondições:** administrador autenticado e autorizado; sessão alvo identificada.

**Fluxo principal:**

1. O IAS valida sessão, conta, capacidade e política do administrador.
2. O IAS localiza a sessão alvo na instância.
3. O IAS revoga a sessão e sua família de renovação.
4. O IAS registra ator, alvo, motivo e resultado.

**Fluxo alternativo:** repetição da revogação não reativa a sessão e respeita a idempotência definida no contrato.

**Condições de erro:** administrador não autorizado; alvo inválido; conflito ou falha que impeça confirmar a revogação.

**Pós-condições:** a sessão alvo não renova; tokens já emitidos poderão permanecer válidos até a expiração curta.

**Autorização:** capacidade administrativa explícita.  
**Efeitos:** revoga a sessão alvo e sua família.  
**Auditoria:** revogação, ator, alvo, motivo e resultado.  
**Rastreabilidade:** `IAS-DEC-005`, `IAS-DEC-026`, `IAS-DEC-028`, `IAS-DEC-039`; `IAS-REQ-FUN-026`, `IAS-REQ-FUN-028`, `IAS-REQ-FUN-035`, `IAS-REQ-FUN-053`.  
**Critérios de aceite:** revogação impede novas renovações; repetição é segura; alvo e alcance são explícitos e auditados.

### IAS-UC-SESS-003 — Revogar sessões aplicáveis de uma conta

**Objetivo:** revogar administrativamente todas as sessões ou o subconjunto explicitamente aplicável de uma conta.

**Ator principal:** administrador humano.

**Gatilho:** administrador solicita revogação por identificador de conta e alcance permitido.

**Precondições:** administrador autenticado e autorizado; conta alvo identificada; alcance explícito.

**Fluxo principal:**

1. O IAS valida sessão, conta, capacidade e política do administrador.
2. O IAS determina as sessões abrangidas pelo alcance aprovado.
3. O IAS revoga atomicamente, no nível funcional, as sessões e famílias correspondentes.
4. O IAS registra ator, conta alvo, alcance, quantidade afetada, motivo e resultado.

**Fluxo alternativo:** ausência de sessões ativas produz resultado seguro sem criar ou reativar estado.

**Condições de erro:** administrador não autorizado; conta inexistente; alcance ausente ou inválido; falha que produza resultado parcial não confirmado.

**Pós-condições:** nenhuma sessão abrangida poderá renovar.

**Autorização:** capacidade administrativa explícita para o alcance solicitado.  
**Efeitos:** revoga múltiplas sessões e famílias.  
**Auditoria:** revogação em lote, ator, alvo, alcance, motivo e resultado.  
**Rastreabilidade:** `IAS-DEC-005`, `IAS-DEC-026`, `IAS-DEC-028`, `IAS-DEC-039`; `IAS-REQ-FUN-026`, `IAS-REQ-FUN-028`, `IAS-REQ-FUN-030`, `IAS-REQ-FUN-053`.  
**Critérios de aceite:** alcance é explícito; nenhuma sessão abrangida renova; operação e eventual falha são auditáveis.

---

## 13. Casos de uso — papéis e capacidades

### IAS-UC-AUTHZ-001 — Gerenciar papel

**Objetivo:** registrar, consultar ou desativar um papel pertencente exclusivamente à instância.

**Ator principal:** administrador humano.

**Gatilho:** administrador solicita uma operação admitida sobre papel.

**Precondições:** administrador autenticado e autorizado.

**Fluxo principal:**

1. O IAS valida sessão, conta, capacidade e política do administrador.
2. O IAS valida nome estável, unicidade na instância e estado aplicável.
3. O IAS executa a operação autorizada sem criar bypass implícito.
4. Quando a operação altera a autorização efetiva, o IAS identifica as contas afetadas e atualiza suas versões de autorização.
5. Quando a desativação remove privilégio administrativo, o IAS revoga todas as sessões administrativas das contas afetadas.
6. O IAS registra ator, alvo, alteração, alcance, revogações e resultado.

**Fluxos alternativos:** consulta não altera estado; desativação preserva rastreabilidade e impede uso futuro conforme o modelo de autorização.

**Condições de erro:** administrador não autorizado; nome inválido ou duplicado; tentativa de exclusão física administrativa; tentativa de reativação; transição inválida.

**Pós-condições:** papel permanece restrito à instância; exclusão física administrativa e reativação não ocorrem na V1; renovações posteriores das contas afetadas utilizam a autorização atual; sessões administrativas pertinentes são revogadas quando houver perda efetiva de privilégio administrativo.

**Autorização:** capacidade administrativa explícita para a operação.  
**Efeitos:** poderá alterar a disponibilidade do papel, atualizar `authorization_version` das contas afetadas e revogar sessões administrativas pertinentes. A estratégia física desses efeitos será definida nos documentos de autorização, estados e persistência.  
**Auditoria:** criação, consulta protegida quando aplicável, alteração, desativação e rejeição.  
**Rastreabilidade:** `IAS-DEC-011`, `IAS-DEC-024` a `IAS-DEC-026`, `IAS-DEC-028`, `IAS-DEC-039`; `IAS-REQ-FUN-038`, `IAS-REQ-FUN-042`, `IAS-REQ-FUN-043`, `IAS-REQ-FUN-053`, `IAS-REQ-FUN-055`.  
**Critérios de aceite:** nomes são únicos por instância, inclusive entre inativos; não há bypass administrativo; papel não é excluído fisicamente nem reativado pela API administrativa na V1; somente mudanças de autorização efetiva atualizam as contas afetadas; perda efetiva de privilégio administrativo revoga as sessões administrativas pertinentes; alterações são auditadas.

### IAS-UC-AUTHZ-002 — Gerenciar capacidade

**Objetivo:** registrar, consultar ou desativar uma capacidade atômica e estável configurada para a instância, tratada pelo IAS como permissão estrutural e identificada por chave opaca, inclusive quando seu nome utilizar vocabulário relacionado à aplicação consumidora.

**Ator principal:** administrador humano.

**Gatilho:** administrador solicita operação admitida sobre capacidade.

**Precondições:** administrador autenticado e autorizado.

**Fluxo principal:**

1. O IAS valida sessão, conta, capacidade administrativa e política.
2. O IAS valida a estabilidade e a unicidade da chave na instância e verifica que seu uso não incorpora dados, condições ou decisões contextuais de domínio.
3. O IAS trata a chave como identificador opaco de permissão estrutural e executa a operação autorizada sem interpretar ou aplicar regra de negócio da aplicação consumidora. Por exemplo, `courses.read` poderá identificar uma capacidade configurada, sem definir taxonomia obrigatória nem autorizar o IAS a verificar matrícula, pagamento, propriedade ou prazo de acesso a curso.
4. Quando a operação altera a autorização efetiva, o IAS identifica as contas afetadas e atualiza suas versões de autorização.
5. Quando a desativação remove privilégio administrativo, o IAS revoga todas as sessões administrativas das contas afetadas.
6. O IAS registra ator, alvo, alteração, alcance, revogações e resultado.

**Condições de erro:** administrador não autorizado; chave inválida ou duplicada; configuração que incorpore dados, condições ou decisões contextuais de domínio ao mecanismo de autorização do IAS; tentativa de exclusão física administrativa ou reativação; transição inválida. O uso de vocabulário relacionado à aplicação consumidora na chave não constitui erro por si só.

**Pós-condições:** capacidade permanece exclusiva da instância e disponível como permissão estrutural, sem que o IAS interprete sua chave ou incorpore dados, condições ou decisões contextuais de domínio; renovações posteriores das contas afetadas utilizam a autorização atual; sessões administrativas pertinentes são revogadas quando houver perda de privilégio administrativo.

**Autorização:** capacidade administrativa explícita.  
**Efeitos:** poderá atualizar `authorization_version` das contas afetadas e revogar sessões administrativas pertinentes. A estratégia física desses efeitos será definida nos documentos de autorização, estados e persistência.  
**Auditoria:** criação, alteração, desativação e rejeição.  
**Rastreabilidade:** `IAS-DEC-002`, `IAS-DEC-004`, `IAS-DEC-011`, `IAS-DEC-024` a `IAS-DEC-026`, `IAS-DEC-028`, `IAS-DEC-039`; `IAS-REQ-FUN-039`, `IAS-REQ-FUN-042`, `IAS-REQ-FUN-043`, `IAS-REQ-FUN-053`, `IAS-REQ-FUN-055`; `IAS-REQ-OOS-001` a `IAS-REQ-OOS-010`.  
**Critérios de aceite:** capacidade é atômica, estável, única por instância e tratada como permissão estrutural; sua chave é opaca para o IAS e poderá usar vocabulário relacionado à aplicação consumidora; `courses.read` é somente exemplo ilustrativo e não estabelece taxonomia obrigatória; o IAS não interpreta a chave nem avalia matrícula, pagamento, propriedade, prazo de acesso ou outra regra contextual de negócio; a restrição recai sobre incorporar dados, condições ou decisões de domínio ao mecanismo de autorização do IAS; não há exclusão física administrativa nem reativação na V1; somente mudanças de autorização efetiva atualizam as contas afetadas; perda efetiva de privilégio administrativo revoga as sessões administrativas pertinentes.

### IAS-UC-AUTHZ-003 — Associar capacidade a papel

**Objetivo:** fazer com que contas vinculadas a um papel recebam determinada capacidade efetiva.

**Ator principal:** administrador humano.

**Gatilho:** administrador solicita associação entre papel e capacidade.

**Precondições:** administrador autorizado; papel e capacidade válidos e pertencentes à mesma instância.

**Fluxo principal:**

1. O IAS valida o ator e sua capacidade administrativa.
2. O IAS valida papel, capacidade e vínculo pretendido.
3. O IAS cria a associação de modo idempotente.
4. O IAS atualiza a versão de autorização das contas afetadas conforme o modelo posterior.
5. O IAS registra vínculo, ator, alvos e resultado.

**Condições de erro:** ator não autorizado; papel ou capacidade inexistente, inativo ou de outra instância; conflito inválido.

**Pós-condições:** a capacidade passa a integrar a autorização efetiva do papel; renovações posteriores refletem a nova versão; tokens vigentes permanecem somente até a expiração curta.

**Autorização:** capacidade administrativa explícita.  
**Efeitos:** altera associação e versões de autorização afetadas.  
**Auditoria:** associação e resultado.  
**Rastreabilidade:** `IAS-DEC-024`, `IAS-DEC-025`, `IAS-DEC-039`; `IAS-REQ-FUN-040`, `IAS-REQ-FUN-043`, `IAS-REQ-FUN-053`.  
**Critérios de aceite:** somente elementos da mesma instância são vinculados; associação repetida não duplica efeitos; novas renovações usam autorização atual.

### IAS-UC-AUTHZ-004 — Remover capacidade de papel

**Objetivo:** remover o vínculo entre uma capacidade e um papel, produzindo perda de autorização somente quando o vínculo removido contribuía efetivamente para ela.

**Ator principal:** administrador humano.

**Gatilho:** administrador solicita remoção do vínculo entre papel e capacidade.

**Precondições:** administrador autorizado; papel, capacidade e vínculo identificados; a autoridade adicional é avaliada conforme o estado atual do papel e da capacidade.

**Fluxo principal:**

1. O IAS valida ator, `ias.role_capabilities.remove`, política e as guardas de autoridade aplicáveis ao estado atual.
2. Para capacidade ativa em papel ativo, o solicitante deverá possuir a capacidade retirada; para capacidade inativa ou capacidade ativa em papel inativo, aplica-se a exceção aprovada de `IAS-DEC-047`, sem exigir posse da capacidade retirada.
3. O IAS remove o vínculo de forma segura, sem reativar elementos nem criar associação nova.
4. O IAS identifica as contas cujo conjunto de papéis ativos ou capacidades efetivas realmente mudou.
5. Somente para essas contas, o IAS incrementa `authorization_version`.
6. Se houver perda efetiva de capacidade administrativa, o IAS revoga todas as sessões administrativas das contas que sofreram essa perda.
7. O IAS registra alteração, contas efetivamente afetadas, revogações e resultado.

**Condições de erro:** ator não autorizado; vínculo inválido; falha que impeça atualização consistente da autorização e das revogações obrigatórias.

**Pós-condições:** o vínculo foi removido; renovações posteriores refletem eventual mudança efetiva. Se o vínculo removido não alterava papéis ativos nem capacidades efetivas, `authorization_version` e sessões permanecem inalterados. A capacidade deixa de ser emitida somente para contas nas quais não permaneça efetiva por outro papel válido; tokens anteriores sobrevivem apenas até a expiração curta.

**Autorização:** `ias.role_capabilities.remove` e guardas de autoridade de `IAS-DEC-045`/`IAS-DEC-047`, conforme o estado dos elementos.  
**Efeitos:** remove vínculo; incrementa versões e revoga sessões administrativas somente quando houver mudança/perda efetiva correspondente.  
**Auditoria:** remoção, contas afetadas, revogações e resultado.  
**Rastreabilidade:** `IAS-DEC-024`, `IAS-DEC-025`, `IAS-DEC-028`, `IAS-DEC-039`; `IAS-REQ-FUN-040`, `IAS-REQ-FUN-043`, `IAS-REQ-FUN-053`.  
**Critérios de aceite:** remoção afeta novas emissões somente conforme as capacidades efetivas resultantes; concessões mantidas por outro papel válido são preservadas; vínculo sem contribuição efetiva pode ser removido nas hipóteses de `IAS-DEC-047` sem posse impossível e sem incrementar versão ou revogar sessão por perda inexistente; eventual perda efetiva de privilégio administrativo provoca as revogações exigidas; a operação é auditável.

### IAS-UC-AUTHZ-005 — Atribuir papel a conta

**Objetivo:** conceder a uma conta as capacidades efetivas de um papel válido.

**Ator principal:** administrador humano.

**Gatilho:** administrador solicita vínculo entre conta e papel.

**Precondições:** administrador autorizado; conta e papel válidos na mesma instância.

**Fluxo principal:**

1. O IAS valida ator, capacidade administrativa e política.
2. O IAS valida conta, papel e regras de atribuição aplicáveis.
3. O IAS cria o vínculo de modo idempotente.
4. O IAS atualiza a versão de autorização da conta.
5. O IAS registra ator, conta, papel e resultado.

**Condições de erro:** ator não autorizado; conta ou papel inválido; elemento de outra instância; atribuição proibida pela configuração.

**Pós-condições:** o papel integra a autorização efetiva da conta; renovações posteriores refletem a nova versão.

**Autorização:** capacidade administrativa explícita para atribuir o papel.  
**Efeitos:** cria vínculo e altera versão de autorização; não cria sessão.  
**Auditoria:** atribuição e resultado.  
**Rastreabilidade:** `IAS-DEC-024`, `IAS-DEC-025`, `IAS-DEC-039`; `IAS-REQ-FUN-007`, `IAS-REQ-FUN-038`, `IAS-REQ-FUN-043`, `IAS-REQ-FUN-053`.  
**Critérios de aceite:** múltiplos papéis são admitidos conforme configuração; não há atribuição direta de capacidade; token futuro reflete autorização atual.

### IAS-UC-AUTHZ-006 — Remover papel de conta

**Objetivo:** remover de uma conta a autorização estrutural derivada de determinado papel.

**Ator principal:** administrador humano.

**Gatilho:** administrador solicita remoção do vínculo entre conta e papel.

**Precondições:** administrador autorizado; conta, papel e vínculo identificados; autoridade sobre a conta alvo preservada em qualquer estado do papel.

**Fluxo principal:**

1. O IAS valida ator, `ias.account_roles.remove`, política e autoridade sobre a conta alvo.
2. Se o papel estiver ativo, o IAS aplica as guardas de autoridade sobre as capacidades efetivamente perdidas; se estiver inativo, não exige as capacidades do papel, conforme `IAS-DEC-047`.
3. O IAS remove o vínculo sem reativar o papel.
4. Somente se o conjunto de papéis ativos ou capacidades efetivas da conta mudar, o IAS incrementa `authorization_version`.
5. Somente se houver perda efetiva de capacidade administrativa, o IAS revoga todas as sessões administrativas da conta.
6. O IAS registra ator, conta, papel, eventual mudança efetiva, revogações e resultado.

**Condições de erro:** ator não autorizado; vínculo inválido; falha que impeça a atualização e as revogações obrigatórias consistentes.

**Pós-condições:** o vínculo foi removido. Para papel ativo, renovações posteriores refletem as perdas efetivas. Para papel inativo, a remoção residual não altera `authorization_version` nem revoga sessões por perda inexistente. Tokens anteriores permanecem somente até a expiração curta quando houver mudança efetiva relevante.

**Autorização:** `ias.account_roles.remove`, autoridade sobre a conta alvo e guardas adicionais de `IAS-DEC-045`/`IAS-DEC-047` conforme o estado do papel.  
**Efeitos:** remove vínculo; altera versão e poderá revogar sessões administrativas somente quando houver mudança/perda efetiva correspondente.  
**Auditoria:** remoção, revogações e resultado.  
**Rastreabilidade:** `IAS-DEC-024`, `IAS-DEC-025`, `IAS-DEC-028`, `IAS-DEC-039`; `IAS-REQ-FUN-007`, `IAS-REQ-FUN-038`, `IAS-REQ-FUN-043`, `IAS-REQ-FUN-053`.  
**Critérios de aceite:** novas emissões refletem somente mudanças efetivas; remover papel inativo é permitido sem exigir suas capacidades, mantendo autoridade sobre a conta alvo; não há incremento de versão ou revogação por perda inexistente; perda efetiva de privilégio administrativo revoga sessões administrativas; autorização contextual permanece com a aplicação consumidora.

---

## 14. Casos de uso — integração com a aplicação consumidora

### IAS-UC-INT-001 — Obter material público de validação

**Objetivo:** obter as chaves públicas necessárias à validação local dos access tokens.

**Ator principal:** aplicação consumidora.

**Gatilho:** inicialização, expiração do cache, rotação conhecida ou `kid` desconhecido.

**Precondições:** endpoint público de JWKS disponível.

**Fluxo principal:**

1. A aplicação solicita o JWKS da instância correta.
2. O IAS retorna somente material público vigente e metadados permitidos.
3. A aplicação atualiza seu cache respeitando o máximo de cinco minutos.
4. A aplicação seleciona a chave exclusivamente pelo `kid` e pela política configurada.

**Fluxos alternativos:** em `kid` desconhecido, a aplicação atualiza o JWKS antes da rejeição definitiva; em rotação ordinária, a chave anterior permanece publicada pela janela aprovada.

**Condições de erro:** instância indisponível; conjunto inválido; chave compatível não encontrada.

**Pós-condições:** a aplicação possui material público atualizado ou mantém uma decisão de rejeição segura; nenhuma chave privada foi distribuída.

**Autorização:** acesso público e não sensível admitido na V1.  
**Efeitos:** nenhum sobre conta, sessão ou credencial.  
**Auditoria:** geração, ativação, substituição e remoção de chaves são auditadas; leitura pública poderá ser observada operacionalmente sem dados sensíveis.  
**Rastreabilidade:** `IAS-DEC-007`, `IAS-DEC-030`, `IAS-DEC-031`; `IAS-REQ-FUN-036`, `IAS-REQ-FUN-037`, `IAS-REQ-INT-001`.  
**Critérios de aceite:** somente chaves públicas são expostas; cache e atualização em `kid` desconhecido respeitam a baseline; rotação emergencial permite retirada imediata.

### IAS-UC-INT-002 — Validar access token localmente

**Objetivo:** verificar localmente a autenticidade e a validade do access token sem chamada síncrona comum ao IAS.

**Ator principal:** aplicação consumidora.

**Gatilho:** a API consumidora recebe requisição protegida com access token.

**Precondições:** a aplicação possui configuração confiável de emissor, audiência, tipo e algoritmo e material público aplicável.

**Fluxo principal:**

1. A aplicação rejeita formatos e algoritmos não permitidos.
2. A aplicação resolve o `kid` no material público vigente.
3. A aplicação valida assinatura, `typ`, `alg`, `iss`, `aud`, `exp`, `iat`, `nbf` e identificadores obrigatórios, considerando clock skew máximo de 60 segundos.
4. A aplicação ignora claims adicionais desconhecidos quando forem compatíveis, mas rejeita algoritmo, emissor, audiência ou tipo incompatível.
5. A aplicação extrai `sub`, `sid`, papéis, capacidades e `authorization_version` minimizados.
6. A aplicação disponibiliza a identidade validada para a autorização local e contextual.

**Condições de erro:** assinatura inválida; algoritmo, tipo, emissor ou audiência incompatível; token fora da validade; claim obrigatório ausente ou inválido; chave não encontrada após atualização segura.

**Pós-condições:** somente token válido produz contexto autenticado; nenhuma introspecção universal é realizada.

**Autorização:** não aplicável como precondição; esta validação estabelece o contexto de acesso.  
**Efeitos:** nenhum estado do IAS é alterado.  
**Auditoria:** rejeições poderão produzir sinais operacionais minimizados; não há evento interno do IAS por requisição validada localmente.  
**Rastreabilidade:** `IAS-DEC-004`, `IAS-DEC-006`, `IAS-DEC-007`, `IAS-DEC-025`, `IAS-DEC-030`, `IAS-DEC-031`, `IAS-DEC-042`; `IAS-REQ-FUN-031` a `IAS-REQ-FUN-033`, `IAS-REQ-FUN-036`, `IAS-REQ-FUN-043`, `IAS-REQ-FUN-045`, `IAS-REQ-INT-001`, `IAS-REQ-NFR-011`.  
**Critérios de aceite:** valida todos os elementos obrigatórios; rejeita entrada incompatível; não confia no algoritmo informado pelo próprio token; não depende do IAS em operações comuns.

### IAS-UC-INT-003 — Compor a autorização final

**Objetivo:** combinar a autorização genérica autenticada com a regra contextual de domínio.

**Ator principal:** aplicação consumidora.

**Gatilho:** uma identidade validada solicita operação protegida.

**Precondições:** access token validado localmente; contexto de domínio disponível quando exigido.

**Fluxo principal:**

1. A aplicação verifica a capacidade genérica necessária.
2. A aplicação verifica políticas genéricas representadas e aplicáveis ao seu contrato.
3. A aplicação carrega seus próprios vínculos, estados e direitos de domínio.
4. A aplicação avalia a regra contextual.
5. A aplicação permite a operação somente quando todas as condições forem satisfeitas.

**Condições de erro:** token inválido; capacidade ausente; política genérica não satisfeita; perfil de domínio indisponível ou inconsistente; regra contextual não satisfeita.

**Pós-condições:** acesso é concedido ou negado sem transferir dados ou decisões de domínio ao IAS.

**Autorização:** combinação obrigatória das duas camadas.  
**Efeitos:** nenhum efeito necessário sobre sessão ou credencial.  
**Auditoria:** o IAS não registra automaticamente decisões realizadas exclusivamente no domínio. Eventual auditoria interna da aplicação consumidora permanece fora do escopo deste documento; eventos externos automáticos permanecem fora da V1.  
**Rastreabilidade:** `IAS-DEC-002` a `IAS-DEC-004`, `IAS-DEC-012`, `IAS-DEC-024` a `IAS-DEC-026`; `IAS-REQ-PRE-003` a `IAS-REQ-PRE-005`, `IAS-REQ-FUN-042`, `IAS-REQ-FUN-043`, `IAS-REQ-INT-001`, `IAS-REQ-INT-002`, `IAS-REQ-INT-006`; `IAS-REQ-OOS-001` a `IAS-REQ-OOS-010`.  
**Critérios de aceite:** capacidade não substitui regra de domínio; sessão ou token não define duração de direito; negativa em qualquer condição impede acesso.

### IAS-UC-INT-004 — Autenticar aplicação consumidora

**Objetivo:** trocar credenciais próprias do serviço por token de serviço curto e escopado.

**Ator principal:** aplicação consumidora.

**Gatilho:** a aplicação precisa chamar uma integração interna protegida.

**Precondições:** existe `client_id` e segredo exclusivo provisionados para a aplicação; credenciais estão protegidas no servidor e não no navegador.

**Fluxo principal:**

1. A aplicação apresenta `client_id` e segredo ao IAS pelo canal protegido.
2. O IAS aplica proteção contra abuso e valida as credenciais pelo digest persistido.
3. O IAS determina audiência e escopos explicitamente permitidos.
4. O IAS emite token de serviço assinado com TTL configurável por instância: padrão de cinco minutos, mínimo de um minuto e máximo de dez minutos, conforme 01 IAS-REQ-DEC-015/022 e 10-Q02; vigência condicionada ao gate coordenado de 10 §14.4.
5. O IAS registra ator de serviço, resultado e contexto técnico mínimo.

**Condições de erro:** credenciais inválidas; cliente inativo ou não autorizado; escopo ou audiência incompatível; limite excedido.

**Pós-condições:** em sucesso, existe token de serviço curto; o segredo não é reutilizado como token e não foi entregue ao navegador.

**Regra de uso:** chamadas internas protegidas exigem validação do token de serviço, incluindo audiência e escopos compatíveis. Identidade de usuário isolada, ainda que válida, não autoriza a chamada interna.

**Autorização:** credencial própria de serviço e escopos explícitos.  
**Efeitos:** não cria sessão de usuário e não concede administração de contas.  
**Auditoria:** autenticação de serviço, resultado e abuso aplicável.  
**Rastreabilidade:** `IAS-DEC-014`, `IAS-DEC-027`, `IAS-DEC-034`, `IAS-DEC-039`; `IAS-REQ-DEC-015`, `IAS-REQ-DEC-022`, `IAS-REQ-INT-003`, `IAS-REQ-FUN-049`, `IAS-REQ-FUN-052`, `IAS-REQ-FUN-053`.  
**Critérios de aceite:** segredo permanece no servidor consumidor; token respeita o TTL configurado de um a dez minutos, com padrão de cinco minutos, possui audiência e escopos; identidade de serviço não adquire administração implicitamente; chamada interna sem token de serviço válido é rejeitada, inclusive quando apresenta somente identidade de usuário.

### IAS-UC-INT-005 — Sincronizar perfil de domínio idempotentemente

**Objetivo:** criar ou atualizar o perfil pertencente à aplicação consumidora a partir de uma identidade válida.

**Ator principal:** aplicação consumidora.

**Gatilho:** a aplicação recebe pela primeira vez ou volta a receber uma identidade válida que exige perfil de domínio.

**Precondições:** access token validado; `sub` opaco disponível; regra de domínio requer perfil.

**Fluxo principal:**

1. A aplicação usa `sub` como chave lógica única.
2. A aplicação cria ou atualiza o perfil em seu próprio banco de modo idempotente.
3. A aplicação aplica suas próprias validações e regras de domínio.
4. A aplicação libera recursos dependentes do perfil somente após concluir sua consistência.

**Fluxo alternativo:** repetição após falha usa o mesmo `sub` e não duplica o perfil.

**Condições de erro:** identidade inválida; falha no banco consumidor; dados de domínio insuficientes; conflito local.

**Pós-condições:** perfil de domínio consistente ou acesso dependente dele impedido; conta do IAS não é removida automaticamente em caso de falha.

**Autorização:** identidade válida e regra própria da aplicação.  
**Efeitos:** nenhum efeito necessário no IAS; sem transação distribuída.  
**Auditoria:** o IAS não registra automaticamente alterações realizadas exclusivamente no perfil de domínio. Eventual auditoria interna da aplicação consumidora permanece fora do escopo deste documento; eventos externos automáticos permanecem fora da V1.  
**Rastreabilidade:** `IAS-DEC-002`, `IAS-DEC-003`, `IAS-DEC-035`; `IAS-REQ-FUN-008`, `IAS-REQ-INT-002`, `IAS-REQ-INT-005`; `IAS-REQ-OOS-001` a `IAS-REQ-OOS-010`.  
**Critérios de aceite:** `sub` é a chave lógica; não existe foreign key entre bancos; repetição é segura; falha local não remove automaticamente a conta do IAS.

---

## 15. Casos de uso — operação da instância

### IAS-UC-OPS-001 — Configurar a instância

**Objetivo:** fornecer configuração válida e segura, exclusiva da instância.

**Ator principal:** operador da instância.

**Gatilho:** provisionamento, inicialização ou atualização controlada da configuração.

**Precondições:** fontes de configuração disponíveis e isoladas para a instância.

**Fluxo principal:**

1. O operador fornece configuração não secreta em arquivo versionável e validável.
2. O operador fornece segredos por variáveis de ambiente ou mecanismo externo.
3. O IAS aplica a precedência documentada.
4. O IAS valida schema, presença, compatibilidade e limites mínimos de segurança.
5. O IAS inicia somente se a configuração for válida e segura.
6. Alterações sensíveis e resultados são auditados conforme aplicável.

**Condições de erro:** configuração ausente, inválida, contraditória, insegura ou incompatível; segredo ausente; tentativa de enfraquecer baseline canônica.

**Pós-condições:** instância inicia com configuração válida ou falha rapidamente sem operar de modo inseguro.

**Autorização:** acesso operacional ao ambiente da instância.  
**Efeitos:** define políticas e recursos permitidos, sem compartilhar configuração entre instâncias.  
**Auditoria:** alterações sensíveis e falhas relevantes.  
**Rastreabilidade:** `IAS-DEC-001`, `IAS-DEC-011`, `IAS-DEC-021`, `IAS-DEC-027`, `IAS-DEC-033`, `IAS-DEC-038` a `IAS-DEC-040`; `IAS-REQ-FUN-055`, `IAS-REQ-FUN-056`, `IAS-REQ-FUN-057`, `IAS-REQ-NFR-001`, `IAS-REQ-NFR-002`, `IAS-REQ-NFR-012`.  
**Critérios de aceite:** configuração insegura impede ativação; segredos não entram no arquivo versionável; precedência é determinística; instâncias permanecem isoladas.

### IAS-UC-OPS-002 — Executar migrations

**Objetivo:** levar o banco da instância a uma versão compatível por processo separado, versionado e repetível.

**Ator principal:** operador da instância.

**Gatilho:** provisionamento inicial ou atualização aprovada.

**Precondições:** banco correto identificado; configuração válida; artefato compatível; backup ou salvaguarda exigida pelo procedimento disponível.

**Fluxo principal:**

1. O operador executa o comando de migrations do artefato IAS.
2. O IAS verifica versão e compatibilidade do banco.
3. O IAS aplica migrations pendentes na ordem definida.
4. O IAS registra versão e resultado sem expor segredos.
5. Reexecução segura não reaplica indevidamente etapas concluídas.

**Condições de erro:** banco incorreto ou indisponível; versão incompatível; migration com falha; condição insegura para continuidade.

**Pós-condições:** banco está na versão esperada ou a prontidão permanece negativa; rollback somente é declarado quando tecnicamente seguro e documentado.

**Autorização:** acesso operacional específico ao banco da instância.  
**Efeitos:** altera o schema ou dados técnicos conforme migrations posteriormente aprovadas.  
**Auditoria:** execução, versão e resultado em registro operacional protegido.  
**Rastreabilidade:** `IAS-DEC-036`, `IAS-DEC-038`, `IAS-DEC-041`, `IAS-DEC-042`; `IAS-REQ-FUN-057`, `IAS-REQ-FUN-058`, `IAS-REQ-NFR-009`, `IAS-REQ-NFR-010`, `IAS-REQ-NFR-013`.  
**Critérios de aceite:** comando é separado e idempotente; falha impede prontidão indevida; migrations são versionadas; rollback não é prometido sem evidência.

### IAS-UC-OPS-003 — Executar bootstrap

**Objetivo:** aplicar de forma transacional e segura para repetição a configuração inicial persistida da instância.

**Ator principal:** operador da instância.

**Gatilho:** provisionamento inicial ou aplicação controlada da baseline configurada.

**Precondições:** migrations concluídas; configuração e segredos válidos; banco correto disponível.

**Fluxo principal:**

1. O operador executa o comando separado de bootstrap.
2. O IAS valida a configuração inicial de papéis, capacidades e parâmetros admitidos.
3. O IAS aplica o bootstrap de forma transacional.
4. O IAS permite repetição segura sem duplicação ou perda silenciosa.
5. O IAS registra alterações sensíveis e resultado.

**Condições de erro:** configuração inválida; banco incompatível; conflito que impeça aplicação segura; falha transacional.

**Pós-condições:** baseline persistida é coerente ou nenhuma alteração parcial é confirmada.

**Autorização:** acesso operacional à instância.  
**Efeitos:** aplica a configuração inicial permitida de forma segura para repetição; não substitui APIs administrativas ordinárias. A semântica de atualização ou remoção de configuração persistida permanece reservada a `11-provisionamento-e-configuracao.md`.  
**Auditoria:** bootstrap, alterações sensíveis e resultado.  
**Rastreabilidade:** `IAS-DEC-011`, `IAS-DEC-024`, `IAS-DEC-038`, `IAS-DEC-039`, `IAS-DEC-041`; `IAS-REQ-FUN-055` a `IAS-REQ-FUN-057`.  
**Critérios de aceite:** execução é separada, transacional e repetível; falha não deixa estado parcialmente aprovado; segredos não são registrados.

### IAS-UC-OPS-004 — Provisionar a primeira conta administrativa

**Objetivo:** criar com segurança a primeira conta administrativa e seu papel com capacidades explícitas.

**Ator principal:** operador da instância.

**Gatilho:** nova instância sem conta administrativa provisionada.

**Precondições:** migrations e bootstrap concluídos; papel administrativo inicial e capacidades explícitas válidos; canal seguro para fornecer a senha inicial.

**Fluxo principal:**

1. O operador executa o comando operacional previsto no mesmo artefato IAS.
2. O IAS verifica se a operação é aplicável e evita duplicação.
3. O IAS valida e cria a identidade mínima e a credencial inicial.
4. O IAS vincula o papel administrativo com capacidades explícitas.
5. O IAS não imprime, registra ou retorna posteriormente a senha em texto claro.
6. O IAS registra o provisionamento e o resultado sem dados sensíveis.

**Fluxo alternativo:** repetição segura reconhece o estado já provisionado sem criar outra conta ou substituir credencial silenciosamente.

**Condições de erro:** instância não preparada; conta administrativa já existente em condição incompatível; senha ou configuração inválida; falha transacional.

**Pós-condições:** existe primeira conta administrativa apta, sem bypass implícito; nenhuma sessão foi criada automaticamente.

**Autorização:** acesso operacional controlado ao ambiente de bootstrap.  
**Efeitos:** cria conta, credencial e vínculo administrativo inicial.  
**Auditoria:** provisionamento e resultado sem senha.  
**Rastreabilidade:** `IAS-DEC-014`, `IAS-DEC-021`, `IAS-DEC-024`, `IAS-DEC-038`, `IAS-DEC-039`; `IAS-REQ-FUN-009`, `IAS-REQ-FUN-010`, `IAS-REQ-FUN-052`, `IAS-REQ-FUN-057`.  
**Critérios de aceite:** operação é segura para repetição; não existe bypass; senha não aparece em logs; conta e vínculos são criados consistentemente.

### IAS-UC-OPS-005 — Gerenciar material criptográfico

**Objetivo:** gerar, ativar, rotacionar e retirar chaves da instância de forma auditável.

**Ator principal:** operador da instância.

**Gatilho:** provisionamento, rotação ordinária em até 90 dias ou resposta emergencial a comprometimento.

**Precondições:** mecanismo de segredos disponível; instância correta identificada; procedimento autorizado.

**Fluxo principal:**

1. O operador gera ou fornece chave compatível no mecanismo de segredos.
2. O IAS ativa a nova chave com `kid` identificável.
3. O IAS publica somente a chave pública correspondente no JWKS.
4. Em rotação ordinária, a chave anterior permanece publicada além da validade máxima do token acrescida do clock skew.
5. O IAS registra geração, ativação, substituição e remoção.

**Fluxo alternativo:** em comprometimento, a rotação emergencial remove a chave afetada e exige atualização imediata dos consumidores, aceitando a invalidação necessária dos tokens assinados por ela.

**Condições de erro:** chave inválida; segredo indisponível; conflito de `kid`; impossibilidade de manter material necessário à validação segura.

**Pós-condições:** existe chave ativa segura; chaves privadas permanecem fora do banco e do repositório; JWKS reflete o estado público permitido.

**Autorização:** acesso operacional privilegiado ao mecanismo de segredos.  
**Efeitos:** altera material de assinatura e validação; poderá invalidar tokens em emergência.  
**Auditoria:** todo o ciclo de vida das chaves.  
**Rastreabilidade:** `IAS-DEC-001`, `IAS-DEC-030`, `IAS-DEC-031`, `IAS-DEC-038`, `IAS-DEC-039`; `IAS-REQ-FUN-036`, `IAS-REQ-FUN-037`, `IAS-REQ-FUN-052`, `IAS-REQ-FUN-053`, `IAS-REQ-FUN-057`.  
**Critérios de aceite:** cada instância usa suas próprias chaves; privadas não são publicadas; rotação ordinária e emergencial seguem regras distintas; ciclo de vida é auditado.

### IAS-UC-OPS-006 — Verificar disponibilidade

**Objetivo:** confirmar que o processo HTTP da instância está em execução sem expor detalhes sensíveis.

**Ator principal:** operador da instância.

**Gatilho:** monitoramento, orquestração ou diagnóstico.

**Precondições:** processo acessível pelo canal operacional aplicável.

**Fluxo principal:**

1. O operador ou a infraestrutura consulta o health check de disponibilidade.
2. O IAS confirma somente a disponibilidade do processo HTTP.
3. O IAS produz sinal operacional minimizado.

**Condições de erro:** processo indisponível ou incapaz de responder.

**Pós-condições:** infraestrutura possui sinal de disponibilidade, sem inferir prontidão completa.

**Autorização:** poderá ser público e não sensível.  
**Efeitos:** nenhum.  
**Auditoria:** observabilidade operacional, sem necessidade de evento de segurança por consulta ordinária.  
**Rastreabilidade:** `IAS-DEC-034`, `IAS-DEC-038`, `IAS-DEC-040`; `IAS-REQ-FUN-058`, `IAS-REQ-NFR-006`.  
**Critérios de aceite:** não expõe segredo ou detalhe explorável; não confunde disponibilidade com prontidão.

### IAS-UC-OPS-007 — Verificar prontidão

**Objetivo:** confirmar que a instância possui dependências e estado técnico necessários para receber tráfego.

**Ator principal:** operador da instância.

**Gatilho:** inicialização, deploy, monitoramento ou diagnóstico autorizado.

**Precondições:** mecanismo de autenticação apropriado disponível para a verificação detalhada.

**Fluxo principal:**

1. O operador ou a infraestrutura autenticada solicita a prontidão.
2. O IAS verifica banco, estado das migrations e material criptográfico necessário.
3. O IAS retorna resultado minimizado e adequado ao consumidor operacional.
4. O IAS produz métricas e logs estruturados aplicáveis.

**Condições de erro:** banco indisponível; migrations incompatíveis; chave obrigatória ausente ou inválida; configuração insegura.

**Pós-condições:** a infraestrutura decide encaminhar ou retirar tráfego sem receber segredos.

**Autorização:** autenticação apropriada para prontidão detalhada.  
**Efeitos:** nenhum sobre contas, credenciais ou sessões.  
**Auditoria:** acesso indevido e falhas sensíveis quando aplicáveis; sinais operacionais ordinários permanecem em logs e métricas.  
**Rastreabilidade:** `IAS-DEC-034`, `IAS-DEC-038`, `IAS-DEC-040`; `IAS-REQ-FUN-058`, `IAS-REQ-NFR-001`, `IAS-REQ-NFR-006`.  
**Critérios de aceite:** verifica dependências mínimas aprovadas; não expõe detalhes exploráveis; falha impede indicação indevida de prontidão.

### IAS-UC-OPS-008 — Executar backup

**Objetivo:** produzir backup recuperável da instância conforme RPO aprovado.

**Ator principal:** operador da instância.

**Gatilho:** agenda operacional ou necessidade extraordinária autorizada.

**Precondições:** destino isolado e protegido disponível; política de retenção e credenciais operacionais válidas.

**Fluxo principal:**

1. O operador inicia ou supervisiona o backup da instância correta.
2. A infraestrutura captura dados e metadados necessários à recuperação.
3. O resultado é protegido, identificado e registrado.
4. O procedimento permite teste periódico de restauração.

**Condições de erro:** origem ou destino indisponível; backup incompleto; violação do RPO; falha de proteção ou verificação.

**Pós-condições:** existe backup protegido e rastreável ou falha operacional explícita; nenhum backup é compartilhado entre instâncias.

**Autorização:** acesso operacional específico à instância e ao destino.  
**Efeitos:** cria artefato de recuperação; não altera estado funcional ordinário.  
**Auditoria:** execução, resultado e acesso ao backup conforme procedimento posterior.  
**Rastreabilidade:** `IAS-DEC-001`, `IAS-DEC-018`, `IAS-DEC-039`, `IAS-DEC-041`; `IAS-REQ-FUN-057`, `IAS-REQ-NFR-002`, `IAS-REQ-NFR-010`, `IAS-REQ-NFR-013`, `IAS-REQ-NFR-016`.  
**Critérios de aceite:** RPO de até 15 minutos é demonstrável; backup é isolado e protegido; restauração é testável; sucesso não é declarado sem evidência.

### IAS-UC-OPS-009 — Executar restore

**Objetivo:** restaurar a instância dentro do RTO aprovado sem reativar silenciosamente estado de segurança revogado.

**Ator principal:** operador da instância.

**Gatilho:** recuperação autorizada após falha ou teste programado.

**Precondições:** backup identificado e verificado; ambiente alvo isolado; procedimento de recuperação aprovado.

**Fluxo principal:**

1. O operador retira ou isola o ambiente alvo conforme o procedimento.
2. O operador restaura banco, configuração e dependências necessárias da instância correta.
3. O IAS valida migrations, configuração, chaves e consistência mínima.
4. O operador demonstra separadamente se os estados de revogação de sessões e de credenciais foram preservados com segurança.
5. Se a preservação do estado de revogação das sessões não puder ser demonstrada, todas as sessões são invalidadas conservadoramente.
6. Se a não reativação das credenciais previamente substituídas, desabilitadas ou comprometidas não puder ser demonstrada, a instância permanece sem receber tráfego até a aplicação de procedimento conservador que impeça o uso dessas credenciais.
7. O operador verifica prontidão somente após a conclusão das medidas conservadoras aplicáveis e antes de liberar tráfego.
8. Execução, verificações, decisões conservadoras e resultado são registrados.

**Condições de erro:** backup inválido ou incompatível; configuração ou chaves ausentes; consistência não demonstrada; impossibilidade de impedir o uso de credenciais previamente revogadas; RTO ou RPO não atendido.

**Pós-condições:** instância restaurada e pronta ou mantida fora de serviço; sessões e credenciais revogadas não são reativadas silenciosamente.

**Autorização:** acesso operacional privilegiado e específico à instância.  
**Efeitos:** restaura estado persistido, poderá invalidar todas as sessões e impedirá a liberação de tráfego enquanto a não reativação de credenciais previamente revogadas não estiver demonstrada ou conservadoramente garantida.  
**Auditoria:** restore, versão do backup, resultado, verificações e medidas conservadoras aplicadas a sessões e credenciais.  
**Rastreabilidade:** `IAS-DEC-001`, `IAS-DEC-018`, `IAS-DEC-038` a `IAS-DEC-041`; `IAS-REQ-FUN-057`, `IAS-REQ-FUN-058`, `IAS-REQ-NFR-010`, `IAS-REQ-NFR-013`, `IAS-REQ-NFR-016`.  
**Critérios de aceite:** RTO de até duas horas e RPO de até 15 minutos são demonstráveis; restore é testado; revogações de sessões e credenciais não são revertidas silenciosamente; a instância permanece fora de tráfego até a aplicação das medidas conservadoras necessárias; prontidão é verificada antes do tráfego. O procedimento físico será definido em `11-provisionamento-e-configuracao.md`.

---

## 16. Comportamentos sistêmicos derivados

Os comportamentos abaixo não constituem novos casos de uso iniciados diretamente por um ator. Eles são efeitos obrigatórios de outros fluxos.

### 16.1 Expiração por inatividade

Uma sessão que ultrapasse seu limite de inatividade não poderá renovar. Renovação válida atualiza o último uso atomicamente. O padrão é de 30 dias para sessão normal e 12 horas para sessão administrativa.

### 16.2 Expiração absoluta

Atividade não estende indefinidamente a sessão. O padrão absoluto é de 90 dias para sessão normal e sete dias para sessão administrativa.

### 16.3 Revogação da sessão mais antiga

Antes de criar uma sessão que excederia o limite simultâneo, o IAS revoga a sessão ativa mais antiga do conjunto pertinente e audita o evento. Por conta, são permitidas no máximo cinco sessões ativas no total, das quais no máximo duas administrativas, conforme `IAS-DEC-028`. Sessões administrativas integram o teto total; a admissão deve preservar ambos os limites.

### 16.4 Revogação por evento de segurança

- desabilitação de conta revoga todas as sessões pertinentes;
- credencial comprometida revoga todas as sessões pertinentes;
- A decisão humana 10-Q01 encerrou Q46: a transição administrativa `active → disabled` da credencial de senha revoga todas as sessões ativas da conta, normais e administrativas, e suas `RefreshTokenFamily`, impede novos logins e refreshes e confirma credencial, revogações e auditoria obrigatória na mesma transação PostgreSQL. Não altera `account_status`; access tokens já emitidos podem continuar aceitos pela validação local da aplicação consumidora até `exp`. O estado e o motivo `credential_disabled` permanecem distintos de `compromised`/`credential_compromised`. Ver `10` §8.1; integração proposta sob o gate coordenado.
- alteração de senha revoga as demais sessões;
- substituição administrativa de credencial revoga todas as sessões;
- remoção de privilégio administrativo revoga todas as sessões administrativas da conta;
- reutilização confirmada do token de renovação revoga família e sessão.

### 16.5 Atualização de autorização

Alterações de papéis ou capacidades produzem nova `authorization_version`. Renovações posteriores usam a versão atual. Tokens já emitidos poderão permanecer válidos somente até sua expiração curta.

### 16.6 Bloqueio temporário por abuso

Após dez falhas consecutivas por conta, novas tentativas válidas ficam bloqueadas por 15 minutos. O bloqueio é controle de segurança separado de `account_status`. O contador é zerado após autenticação válida ou término seguro da janela.

### 16.7 Sinais para alertas externos

O IAS expõe logs e métricas suficientes para a infraestrutura alertar sobre disponibilidade, erros, abuso e falhas de renovação. Canais externos e alertas gerenciados pelo próprio IAS permanecem fora da V1.

---

## 17. Capacidades futuras não integrantes da V1

Os itens abaixo pertencem à visão futura do produto, mas não possuem caso de uso implementável nesta versão:

| Capacidade futura | Limite da V1 |
|---|---|
| Cadastro público | Somente criação administrativa é aceita. |
| Convite e aprovação | Não há fluxo nem endpoint parcial. |
| Verificação de e-mail ou outros identificadores | Contas válidas usam `verification_status = not_required`. |
| Recuperação autônoma de acesso | Perda de senha exige substituição administrativa. |
| Senha temporária e troca obrigatória | `must_change_password = false` para contas válidas da V1. |
| MFA, passwordless e provedores externos | Somente e-mail e senha. |
| Autogestão de múltiplas sessões | Usuário administra apenas a sessão atual. |
| Introspecção | Aplicação usa validação local nas operações comuns. |
| Reautenticação e grants por escopo | Não são emitidos na V1. |
| Capacidade atribuída diretamente à conta | Capacidades são derivadas de papéis. |
| Eventos externos, outbox e reconciliação automatizada | Somente auditoria interna obrigatória. |
| Alertas externos gerenciados pelo IAS | Infraestrutura externa consome sinais expostos. |
| SDK e middleware oficial | Consumidores integram-se pelos contratos documentados. |
| CLI dedicada | Comandos operacionais pertencem ao mesmo artefato IAS. |
| Painel administrativo | Administração ocorre por API. |
| Topologia web cross-site | V1 não suporta cenário que exija `SameSite=None`. |

Antes de incluir qualquer uma dessas capacidades, deverão ser aprovados os requisitos, estados, ameaças, contratos, testes e regras de compatibilidade correspondentes.

---

## 18. Exclusões explícitas e cenários proibidos

Nenhum caso de uso poderá:

- decidir propriedade de recursos de domínio;
- criar ou controlar matrículas;
- controlar pagamentos ou assinaturas;
- controlar pedidos ou reservas;
- controlar disponibilidade profissional;
- decidir direito contextual de acesso a conteúdo;
- manter agenda, serviços, histórico operacional ou progresso;
- transformar o IAS em fonte de verdade de vínculos e estados do negócio;
- usar sessão ou token como duração de direito de domínio;
- armazenar perfil completo por conveniência;
- compartilhar dados, chaves ou operação entre instâncias;
- entregar refresh token à API consumidora;
- persistir access token no `localStorage` ou `sessionStorage` como padrão do IAS;
- conceder administração à aplicação consumidora ou ao administrador humano sem capacidade explícita;
- expor parcialmente uma capacidade futura.

---

## 19. Matriz de cobertura dos requisitos

### 19.1 Requisitos funcionais

| Requisito | Manifestação no documento | Situação |
|---|---|---|
| `IAS-REQ-FUN-001` | `IAS-UC-ACCT-001` | Completa |
| `IAS-REQ-FUN-002` | `IAS-UC-ACCT-001`, `IAS-UC-ACCT-002` | Completa |
| `IAS-REQ-FUN-003` | `IAS-UC-AUTH-001`, `IAS-UC-ACCT-001` | Completa |
| `IAS-REQ-FUN-004` | `IAS-UC-ACCT-001`, `IAS-UC-ACCT-004`, `IAS-UC-CRED-003`; transições completas encaminhadas ao documento 04 | Encaminhada no detalhe |
| `IAS-REQ-FUN-005` | `IAS-UC-ACCT-001` | Completa |
| `IAS-REQ-FUN-006` | `IAS-UC-ACCT-001`, seção 17 | Completa para a V1; evolução futura |
| `IAS-REQ-FUN-007` | `IAS-UC-AUTHZ-005`, `IAS-UC-AUTHZ-006` | Completa |
| `IAS-REQ-FUN-008` | Seções 4 e 18, `IAS-UC-INT-005` | Completa |
| `IAS-REQ-FUN-009`, `IAS-REQ-FUN-010` | `IAS-UC-ACCT-001`, `IAS-UC-CRED-002`, `IAS-UC-OPS-004` | Completa |
| `IAS-REQ-FUN-011` | `IAS-UC-CRED-001` | Completa |
| `IAS-REQ-FUN-012` a `IAS-REQ-FUN-014` | Seção 17 | Futura; sem fluxo na V1 |
| `IAS-REQ-FUN-015` | `IAS-UC-CRED-003`; todas as sessões ativas e famílias revogadas por disabled conforme 10-Q01/10 §8.1 | Q46 encerrada; integração documental proposta concluída, aprovação coordenada pendente |
| `IAS-REQ-FUN-016` | `IAS-UC-ACCT-001`, `IAS-UC-CRED-001`, `IAS-UC-CRED-002` | Completa |
| `IAS-REQ-FUN-017`, `IAS-REQ-FUN-018` | `IAS-UC-AUTH-001` | Completa |
| `IAS-REQ-FUN-019` | `IAS-UC-AUTH-003` | Completa |
| `IAS-REQ-FUN-020`, `IAS-REQ-FUN-021` | `IAS-UC-AUTH-001`, seções 5.3 e 16.6 | Completa |
| `IAS-REQ-FUN-022` | Seção 17 | Futura; sem fluxo na V1 |
| `IAS-REQ-FUN-023` | `IAS-UC-AUTH-001` | Completa |
| `IAS-REQ-FUN-024`, `IAS-REQ-FUN-025` | `IAS-UC-AUTH-002`, seções 16.1 e 16.2 | Completa |
| `IAS-REQ-FUN-026` | `IAS-UC-AUTH-003`, `IAS-UC-SESS-002`, `IAS-UC-SESS-003`, seção 16.4 | Completa |
| `IAS-REQ-FUN-027` | `IAS-UC-SESS-001` | Completa |
| `IAS-REQ-FUN-028` | `IAS-UC-SESS-002`, `IAS-UC-SESS-003` | Completa |
| `IAS-REQ-FUN-029` | `IAS-UC-AUTH-001`, seção 16.3 | Completa |
| `IAS-REQ-FUN-030` | `IAS-UC-CRED-001` a `IAS-UC-CRED-003`, `IAS-UC-ACCT-004`, seção 16.4 | Completa |
| `IAS-REQ-FUN-031` a `IAS-REQ-FUN-033` | `IAS-UC-AUTH-001`, `IAS-UC-AUTH-002`, `IAS-UC-INT-002` | Completa |
| `IAS-REQ-FUN-034`, `IAS-REQ-FUN-035` | `IAS-UC-AUTH-002`, seção 5.4 | Completa |
| `IAS-REQ-FUN-036`, `IAS-REQ-FUN-037` | `IAS-UC-INT-001`, `IAS-UC-OPS-005` | Completa |
| `IAS-REQ-FUN-038` | `IAS-UC-AUTHZ-001` | Completa no nível comportamental |
| `IAS-REQ-FUN-039` | `IAS-UC-AUTHZ-002` | Completa no nível comportamental |
| `IAS-REQ-FUN-040` | `IAS-UC-AUTHZ-003`, `IAS-UC-AUTHZ-004` | Completa |
| `IAS-REQ-FUN-041` | Seção 17 | Futura; desabilitada na V1 |
| `IAS-REQ-FUN-042`, `IAS-REQ-FUN-043` | Casos `AUTH`, `AUTHZ` e `IAS-UC-INT-003` | Completa |
| `IAS-REQ-FUN-044` | Seção 17 | Futura; sem introspecção na V1 |
| `IAS-REQ-FUN-045` | `IAS-UC-INT-002` | Completa |
| `IAS-REQ-FUN-046` a `IAS-REQ-FUN-048` | Seção 17 | Futura; sem reautenticação na V1 |
| `IAS-REQ-FUN-049` | Seções 5.3 e 16.6; casos `AUTH` e `IAS-UC-INT-004` | Completa |
| `IAS-REQ-FUN-050`, `IAS-REQ-FUN-051` | Seção 5.4; `IAS-UC-AUTH-001` a `IAS-UC-AUTH-003` | Completa |
| `IAS-REQ-FUN-052` | Seções 5.4, 5.5 e 18; `IAS-UC-OPS-001`, `IAS-UC-OPS-005` | Completa |
| `IAS-REQ-FUN-053` | Seção 5.5 e campo Auditoria dos casos aplicáveis | Completa no nível comportamental |
| `IAS-REQ-FUN-054` | Seção 16.7 | Completa para a V1; canais futuros excluídos |
| `IAS-REQ-FUN-055`, `IAS-REQ-FUN-056` | `IAS-UC-OPS-001`, `IAS-UC-OPS-003` | Completa |
| `IAS-REQ-FUN-057` | `IAS-UC-OPS-001` a `IAS-UC-OPS-005`, `IAS-UC-OPS-008`, `IAS-UC-OPS-009` | Completa no nível comportamental |
| `IAS-REQ-FUN-058` | `IAS-UC-OPS-006`, `IAS-UC-OPS-007` | Completa |
| `IAS-REQ-FUN-059` | Seção 5.7 e matriz capacidade–caso; casos administrativos correspondentes | Completa |
| `IAS-REQ-FUN-060` | `IAS-UC-ACCT-001`, `IAS-UC-AUTHZ-001` a `IAS-UC-AUTHZ-006` | Completa no nível comportamental |
| `IAS-REQ-FUN-061` | Casos `ACCT`, `CRED`, `SESS` e seção 5.7 | Completa no nível comportamental |
| `IAS-REQ-FUN-062` | Seção 5.7; operações administrativas que podem afetar o último administrador | Completa no nível comportamental; Q71 resolvida por `IAS-DEC-061`/`IAS-REQ-FUN-077`, procedimento em 11 (remissão editorial de 2026-09-26) |
| `IAS-REQ-FUN-063` | `IAS-UC-AUTH-001`, seção 5.7 | Completa |
| `IAS-REQ-FUN-064` | `IAS-UC-AUTH-001`, `IAS-UC-AUTH-002`, seção 5.7; contrato exato encaminhado ao 08 | Completa no nível comportamental |
| `IAS-REQ-FUN-065` | Casos `AUTHZ`, seção 5.7 e seção 16.5 | Completa |
| `IAS-REQ-FUN-066` | `IAS-UC-AUTHZ-007`, `IAS-UC-AUTHZ-008` | Completa |
| `IAS-REQ-FUN-067` | `IAS-UC-ACCT-002`, `IAS-UC-SESS-001`, `IAS-UC-AUTHZ-009`, `IAS-UC-AUTHZ-010` | Completa no nível comportamental |
| `IAS-REQ-FUN-068` | `IAS-UC-OPS-010` | Completa no nível comportamental; procedimento físico encaminhado |
| `IAS-REQ-FUN-069` | Seção 5.7 e auditoria dos casos administrativos; fronteira em `IAS-DEC-054`, contingência durável de Q74 em `IAS-DEC-060`; schema em 07 e operação em 12 | Completa no nível comportamental |
| `IAS-REQ-FUN-070` | Seção 5.7 e operações administrativas modificadoras | Completa no nível comportamental |
| `IAS-REQ-FUN-071` | Seção 5.7; validação anterior à confirmação/emissão | Completa no nível comportamental; limite Q47 encaminhado |
| `IAS-REQ-FUN-072` | `IAS-UC-AUTHZ-004`, `IAS-UC-AUTHZ-006` | Completa |
| `IAS-REQ-FUN-073` | `IAS-UC-AUTHZ-001`, `IAS-UC-AUTHZ-002`, seção 5.7 | Completa |
| `IAS-REQ-FUN-074` | `IAS-UC-OPS-011` | Completa no nível comportamental; rollout/rollback encaminhado |
| `IAS-REQ-FUN-075` | Seção 5.7; recuperações idempotentes dos casos aplicáveis; persistência/concorrência/TTL de Q64 em `IAS-DEC-059` | Completa no nível comportamental; contrato HTTP em 08 |

### 19.2 Requisitos de integração

| Requisito | Manifestação no documento | Situação |
|---|---|---|
| `IAS-REQ-INT-001` | `IAS-UC-INT-001`, `IAS-UC-INT-002` | Completa |
| `IAS-REQ-INT-002` | `IAS-UC-INT-003` | Completa |
| `IAS-REQ-INT-003` | Seção 5.3; `IAS-UC-INT-004` | Completa |
| `IAS-REQ-INT-004` | Seção 5.4; `IAS-UC-AUTH-001`, `IAS-UC-AUTH-002` | Completa |
| `IAS-REQ-INT-005` | `IAS-UC-INT-005` | Completa |
| `IAS-REQ-INT-006` | Seções 4 e 18; `IAS-UC-INT-003` | Completa |
| `IAS-REQ-INT-007` | `IAS-UC-AUTH-003` | Completa |

### 19.3 Requisitos não funcionais

| Requisito | Manifestação no documento | Situação |
|---|---|---|
| `IAS-REQ-NFR-001` | Seções 3.2 e 5.4; `IAS-UC-AUTH-001`, `IAS-UC-OPS-001`, `IAS-UC-OPS-007` | Completa no nível comportamental |
| `IAS-REQ-NFR-002` | Seções 4 e 7; `IAS-UC-ACCT-002`, `IAS-UC-OPS-001`, `IAS-UC-OPS-008`, `IAS-UC-OPS-009` | Completa no nível comportamental |
| `IAS-REQ-NFR-003` | Seção 5.5; casos `IAS-UC-CRED-001` a `IAS-UC-CRED-003`, `IAS-UC-OPS-001`, `IAS-UC-OPS-005` | Completa no nível comportamental |
| `IAS-REQ-NFR-004` | Seções 4 e 5.5; `IAS-UC-ACCT-001`, `IAS-UC-ACCT-002`, `IAS-UC-INT-002`, `IAS-UC-INT-005` | Completa no nível comportamental |
| `IAS-REQ-NFR-005` | Seção 5.2; precondições, condições de erro, pós-condições e critérios de aceite de cada caso | Completa no nível comportamental |
| `IAS-REQ-NFR-006`, `IAS-REQ-NFR-007` | Seção 5.5, campos de auditoria e casos operacionais | Completa no nível comportamental; implementação encaminhada |
| `IAS-REQ-NFR-008` | Critérios de aceite de cada caso, seção 22 e baseline de `IAS-DEC-041` | Baseline preservada; estratégia executável encaminhada |
| `IAS-REQ-NFR-009` | Seções 2, 3 e 24; `IAS-UC-OPS-002` | Encaminhada no detalhe |
| `IAS-REQ-NFR-010` | `IAS-UC-OPS-001`, `IAS-UC-OPS-002`, `IAS-UC-OPS-003`, `IAS-UC-OPS-005`, `IAS-UC-OPS-008`, `IAS-UC-OPS-009` | Completa no nível comportamental |
| `IAS-REQ-NFR-011` | `IAS-UC-INT-001`, `IAS-UC-INT-002` | Completa |
| `IAS-REQ-NFR-012`, `IAS-REQ-NFR-013` | `IAS-UC-OPS-001`, `IAS-UC-OPS-008`, `IAS-UC-OPS-009` | Completa no nível comportamental |
| `IAS-REQ-NFR-014` | Seções 4, 5.4 e 7; casos `AUTH` e `INT` | Completa no nível comportamental |
| `IAS-REQ-NFR-015` | Seções 2, 3 e 24; tratamento de claims em `IAS-UC-INT-002` | Encaminhada no detalhe |
| `IAS-REQ-NFR-016` | Seção 5.6; `IAS-UC-OPS-008`, `IAS-UC-OPS-009` | Baseline completa; metodologia encaminhada |
| `IAS-REQ-NFR-017` | Seção 5.5 | Baseline completa; fluxos detalhados encaminhados |

---

## 20. Rastreabilidade consolidada para decisões

| Decisões | Manifestação comportamental principal |
|---|---|
| `IAS-DEC-001` | Seções 4 e 7; isolamento explícito em `IAS-UC-ACCT-002`, `IAS-UC-OPS-001`, `IAS-UC-OPS-008` e `IAS-UC-OPS-009` |
| `IAS-DEC-002` | Seções 4 e 18; `IAS-UC-ACCT-001`, `IAS-UC-ACCT-002`, `IAS-UC-INT-003` e `IAS-UC-INT-005` |
| `IAS-DEC-003` | Seções 4 e 5.5; minimização em `IAS-UC-ACCT-001`, `IAS-UC-ACCT-002`, `IAS-UC-INT-001` e `IAS-UC-INT-002` |
| `IAS-DEC-004` | `IAS-UC-INT-003` e autorização administrativa dos casos protegidos |
| `IAS-DEC-005` a `IAS-DEC-008` | `IAS-UC-AUTH-001` a `IAS-UC-AUTH-003`, seção 16 |
| `IAS-DEC-009`, `IAS-DEC-010` | Seção 17; capacidades futuras não expostas |
| `IAS-DEC-011`, `IAS-DEC-012` | `IAS-UC-OPS-001`, `IAS-UC-INT-003`, `IAS-UC-INT-005` |
| `IAS-DEC-013` a `IAS-DEC-015` | Seções 5.4, 6 e 8; ausência de `remember_me` e persistência por categoria explicitadas |
| `IAS-DEC-016` a `IAS-DEC-018` | Baselines da seção 5.6 e `IAS-UC-OPS-008`, `IAS-UC-OPS-009`; metodologia e evidências permanecem posteriores |
| `IAS-DEC-019` a `IAS-DEC-023` | Casos de conta, credencial e autenticação |
| `IAS-DEC-024` a `IAS-DEC-026` | `IAS-UC-AUTHZ-001` a `IAS-UC-AUTHZ-006`, `IAS-UC-INT-002`, `IAS-UC-INT-003` |
| `IAS-DEC-027` a `IAS-DEC-031` | Casos de autenticação, sessão, renovação, validação e chaves |
| `IAS-DEC-032`, `IAS-DEC-033` | Seções 5.3, 5.4 e 16.6; topologia web e quatro limites quantitativos explicitados; casos de autenticação, renovação e logout |
| `IAS-DEC-034`, `IAS-DEC-035` | `IAS-UC-INT-004`, `IAS-UC-INT-005` |
| `IAS-DEC-036` a `IAS-DEC-038` | Limites do documento e casos operacionais |
| `IAS-DEC-039`, `IAS-DEC-040` | Seção 5.5, auditoria de cada caso e seção 16.7 |
| `IAS-DEC-041`, `IAS-DEC-042` | Seção 5.6, critérios de aceite, matrizes de cobertura e gate; estratégia executável permanece posterior |
| `IAS-DEC-043` | Seções 5.7 e 25; matriz capacidade–caso; ciclo de papéis/capacidades |
| `IAS-DEC-044` | `IAS-UC-AUTH-001`, `IAS-UC-AUTH-002`, seção 5.7; projeção contextual e versionamento |
| `IAS-DEC-045` | Seção 5.7; casos `ACCT`, `CRED`, `SESS` e `AUTHZ` modificadores |
| `IAS-DEC-046` | Seção 5.7; guarda transversal de último administrador nas operações ordinárias |
| `IAS-DEC-047` | `IAS-UC-AUTHZ-004`, `IAS-UC-AUTHZ-006` a `IAS-UC-AUTHZ-008` |
| `IAS-DEC-048` | `IAS-UC-ACCT-002`, `IAS-UC-SESS-001`, `IAS-UC-AUTHZ-009`, `IAS-UC-AUTHZ-010` |
| `IAS-DEC-049` | Seção 5.7; efetivação coordenada e recuperação idempotente dos fluxos aplicáveis |
| `IAS-DEC-050` | Seção 5.7; auditoria coordenada dos casos administrativos e de contenção |
| `IAS-DEC-051` | `IAS-UC-OPS-010`, `IAS-UC-OPS-011`; relação com bootstrap/provisionamento |
| `IAS-DEC-052` | Seção 5.7; rejeição de autorização não representável antes da confirmação |

---

## 21. Riscos e detalhes encaminhados

| Item | Classificação | Destino | Situação para este documento |
|---|---|---|---|
| Transições completas das dimensões de estado | Detalhe especializado | `04-estados-e-transicoes.md` | Não bloqueante |
| Semântica completa do catálogo administrativo já canônico e dos cálculos de autorização | Detalhe especializado | `05-modelo-de-autorizacao.md` | Não bloqueante para este documento; chaves já fixadas por `IAS-DEC-043` |
| Limites seguros para valores configuráveis | Segurança e configuração | `09-seguranca-e-ameacas.md`, `11-provisionamento-e-configuracao.md` | Não bloqueante |
| Rotas, payloads e códigos de erro | Contrato | `08-contratos-da-api.md` | Não bloqueante |
| Schema de auditoria e retenção operacional | Observabilidade | `12-observabilidade-auditoria-e-retencao.md` | Não bloqueante |
| Procedimentos executáveis de backup e restore | Operação | `11-provisionamento-e-configuracao.md`, `12-observabilidade-auditoria-e-retencao.md` | Não bloqueante |
| Método de atualização da versão de autorização em alterações amplas | Autorização e persistência | `05-modelo-de-autorizacao.md`, `07-esquema-do-banco.md` | Não bloqueante |
| Garantias transacionais físicas dos efeitos compostos | Persistência | `07-esquema-do-banco.md` | Não bloqueante |

Não foi identificada decisão material ausente que impeça a aprovação comportamental deste documento. Os itens encaminhados deverão detalhar as decisões vigentes sem modificar seu sentido.

---

## 22. Critérios de aceite do documento

Este documento foi aprovado após a confirmação dos seguintes critérios:

- os quatro atores corresponderem a `IAS-DEC-014`;
- todos os comportamentos obrigatórios da V1 possuírem cobertura rastreável;
- casos futuros estiverem separados e sem fluxo implementável parcial;
- nenhum caso de uso atribuir regra de domínio ao IAS;
- as dimensões de estado permanecerem separadas;
- administração exigir capacidades explícitas e não utilizar bypass;
- efeitos sobre sessões e credenciais forem compatíveis com `IAS-DEC-022`, `IAS-DEC-025`, `IAS-DEC-028` e `IAS-DEC-029`;
- renovação, cookies, CORS e CSRF preservarem `IAS-DEC-029` e `IAS-DEC-032`;
- não houver definição prematura de rotas, payloads, tabelas ou implementação;
- as matrizes de cobertura não omitirem requisitos funcionais, de integração ou não funcionais aplicáveis à V1;
- riscos e detalhes encaminhados estiverem explicitamente classificados como não bloqueantes ou bloqueantes;
- aprovação expressa do responsável pelo projeto, concedida em 2026-09-11.

---

## 23. Validação documental realizada

Para a aprovação original da versão `1.0.0`, em 2026-09-11, foram executadas as seguintes verificações documentais:

- leitura integral de `00-decisoes-canônicas.md`, versão `2.0.0`, aprovada;
- leitura integral de `01-requisitos-consolidados.md`, versão `1.0.0`, aprovada;
- conferência do gate liberado em ambos os documentos;
- separação entre V1, capacidades futuras e itens fora de escopo;
- correspondência entre os 32 casos do catálogo e as 32 especificações detalhadas;
- cobertura individual dos requisitos funcionais e de integração e cobertura explícita dos requisitos não funcionais;
- preservação dos nomes canônicos das dimensões de estado;
- preservação da stack aprovada apenas como limite, sem antecipação de implementação;
- verificação de que não há decisão canônica nova introduzida deliberadamente;
- verificação de compatibilidade do esclarecimento de `IAS-UC-AUTHZ-002` com `IAS-DEC-002`, `IAS-DEC-004`, `IAS-DEC-011`, `IAS-DEC-024`, `IAS-REQ-PRE-003`, `IAS-REQ-PRE-005`, `IAS-REQ-FUN-039`, `IAS-REQ-FUN-042`, `IAS-REQ-FUN-043`, `IAS-REQ-FUN-055` e `IAS-REQ-INT-002`;
- confirmação de que `00-decisoes-canônicas.md` e `01-requisitos-consolidados.md` não exigem alteração para admitir chaves opacas de capacidades estruturais configuradas por instância.

Esta validação é documental. Nenhum código, teste de software ou implementação foi executado.

### Sincronização normativa e correção editorial posteriores

Na sincronização normativa da versão `1.1.0`, em 2026-09-20, este documento foi novamente confrontado com `00-decisoes-canônicas.md`, versão `3.0.0`, e `01-requisitos-consolidados.md`, versão `1.1.0`. A alteração ficou limitada ao resumo da regra de sessões simultâneas na seção 16.3. O fluxo `IAS-UC-AUTH-001` permaneceu semanticamente compatível e não exigiu alteração. Não foram identificadas outras incompatibilidades materiais. A versão `1.1.1` explicita essa rastreabilidade sem mudar o comportamento. A aprovação original de 2026-09-11 permanece como marco histórico; a sincronização de 2026-09-20 não o substitui.

Na sincronização de 2026-09-21, a versão `2.0.0` incorporou `IAS-DEC-043` a `IAS-DEC-052` e `IAS-REQ-FUN-059` a `IAS-REQ-FUN-075`, elevando o catálogo para 38 casos. A revisão `2.0.1` confrontou essa incorporação com `00` v4.0.1 e `01` v2.0.1 e corrigiu somente inconsistências de sincronização: reservas obsoletas sobre o catálogo administrativo, efeitos condicionais de Q81, proibição de exclusão física administrativa e matrizes de cobertura/rastreabilidade. Não houve implementação, execução de testes de software, medição de desempenho ou validação externa de segurança.

---

## 24. Gate histórico de continuidade

O gate da aprovação original da versão `1.0.0` foi satisfeito em 2026-09-11 mediante:

1. confirmação de compatibilidade com `00-decisoes-canônicas.md`, versão `2.0.0`, e `01-requisitos-consolidados.md`, versão `1.0.0`;
2. esclarecimento de `IAS-UC-AUTHZ-002` sem introdução de decisão material nova;
3. atendimento dos critérios documentais da seção 22;
4. aprovação expressa do responsável pelo projeto;
5. alteração do status deste documento para **aprovado** e promoção da versão para `1.0.0`.

A sincronização normativa da versão `1.1.0` e a correção editorial `1.1.1`, ambas de 2026-09-20, preservam esse gate e foram verificadas contra as versões vigentes de 00 e 01, conforme a seção 23.

Esse gate histórico liberou, em 2026-09-11, a elaboração de `03-entidades-e-relacionamentos.md` e permanece apenas para rastreabilidade. Ele não representa o próximo passo vigente após a sincronização de 2026-09-21.

A continuidade vigente está registrada na seção 26 e não autoriza implementação nem alteração silenciosa de `00-decisoes-canônicas.md` ou `01-requisitos-consolidados.md`.

## 25. Extensões funcionais aprovadas na rodada

A versão 2.0.0 acrescenta seis casos de uso, sem reutilizar IDs: o catálogo vigente passa a 38 casos. As contagens anteriores de 32 permanecem como registro histórico das revisões correspondentes.

### IAS-UC-AUTHZ-007 — Editar descrição de papel

**Ator:** Administrador humano.  
**Autorização:** ias.roles.update_description.  
**Gatilho:** solicitação explícita da operação indicada.

**Precondições:** Papel ativo ou inativo identificado; solicitante possui todas as capacidades ativas associadas, inclusive quando o papel é inativo. Se o conjunto for vazio, não há comparação adicional. Não comparar titulares por mera descrição.

**Fluxo principal:** Validar sessão/contexto, capacidade e guarda sobre o conteúdo atual; validar a descrição; substituir somente a descrição e registrar auditoria durável coordenada.

**Pós-condições:** Descrição atualizada; identificador, vínculos, estado, R/E, versão e sessões inalterados.

**Condições de erro e critérios de aceite:** Negar falta de capacidade ou de qualquer capacidade ativa associada; falha de auditoria impede confirmação.

**Auditoria:** ator, alvos conhecidos, operação, resultado, instante UTC e request_id, sem segredos; observar IAS-DEC-050.  
**Rastreabilidade:** IAS-REQ-FUN-066; IAS-DEC-047.

### IAS-UC-AUTHZ-008 — Editar descrição de capacidade da aplicação

**Ator:** Administrador humano.  
**Autorização:** ias.capabilities.update_description.  
**Gatilho:** solicitação explícita da operação indicada.

**Precondições:** Definição fora do catálogo reservado. Se ativa, solicitante possui a própria capacidade; se inativa, dispensar posse impossível, mantendo guardas gerais.

**Fluxo principal:** Validar autoridade e estado atuais; validar descrição; alterar somente metadado com auditoria durável.

**Pós-condições:** Sem alteração de chave, estado, vínculos, R/E, versão ou sessões.

**Condições de erro e critérios de aceite:** Negar edição do catálogo ias.; negar capacidade ativa ausente no solicitante; inativa é editável sem reativação.

**Auditoria:** ator, alvos conhecidos, operação, resultado, instante UTC e request_id, sem segredos; observar IAS-DEC-050.  
**Rastreabilidade:** IAS-REQ-FUN-066; IAS-DEC-047.

### IAS-UC-AUTHZ-009 — Listar catálogo de papéis

**Ator:** Administrador humano.  
**Autorização:** ias.roles.read.  
**Gatilho:** solicitação explícita da operação indicada.

**Precondições:** Sessão administrativa e capacidade de leitura válidas.

**Fluxo principal:** Consultar catálogo paginado da instância; incluir definições e capacidades associadas, distinguindo disponibilidade; preservar evento durável antes de entregar resposta.

**Pós-condições:** Nenhum estado funcional alterado; nenhuma conta titular exposta.

**Condições de erro e critérios de aceite:** Negar sem capacidade, cursor inválido ou falha de auditoria obrigatória; paginação exata pertence a 08.

**Auditoria:** ator, alvos conhecidos, operação, resultado, instante UTC e request_id, sem segredos; observar IAS-DEC-050.  
**Rastreabilidade:** IAS-REQ-FUN-067; IAS-DEC-048.

### IAS-UC-AUTHZ-010 — Listar catálogo de capacidades

**Ator:** Administrador humano.  
**Autorização:** ias.capabilities.read.  
**Gatilho:** solicitação explícita da operação indicada.

**Precondições:** Sessão administrativa e capacidade de leitura válidas.

**Fluxo principal:** Consultar definições paginadas, inclusive administrativas; distinguir ativas/inativas e preservar auditoria antes da resposta.

**Pós-condições:** Catálogo minimizado retornado; sem concessão de poderes ou descoberta de contas.

**Condições de erro e critérios de aceite:** Negar falta de capacidade, cursor inválido ou falha de auditoria; não expor segredos.

**Auditoria:** ator, alvos conhecidos, operação, resultado, instante UTC e request_id, sem segredos; observar IAS-DEC-050.  
**Rastreabilidade:** IAS-REQ-FUN-067; IAS-DEC-048.

### IAS-UC-OPS-010 — Efetuar primeira concessão operacional explícita

**Ator:** Operador da instância.  
**Autorização:** Acesso operacional controlado, fora da API; não é capacidade administrativa implícita.  
**Gatilho:** solicitação explícita da operação indicada.

**Precondições:** Capacidade sem administrador apto a delegá-la; configuração revisada identifica papéis e beneficiários. Instância e estado aptos.

**Fluxo principal:** Executar procedimento explícito no mesmo artefato; verificar alvos, estados, autorização resultante e representação; aplicar concessão coordenada com versão, efeitos pertinentes e auditoria.

**Pós-condições:** Concessão intencional rastreável; nenhuma atribuição resulta apenas de repetir bootstrap.

**Condições de erro e critérios de aceite:** Falha não confirma resultado parcial; comandos e recuperação física ficam em 11; não aprova sobreposição de segredos nem bypass na API.

**Auditoria:** ator, alvos conhecidos, operação, resultado, instante UTC e request_id, sem segredos; observar IAS-DEC-050.  
**Rastreabilidade:** IAS-REQ-FUN-068; IAS-DEC-051.

### IAS-UC-OPS-011 — Ativar atualização com novas capacidades administrativas

**Ator:** Operador da instância.  
**Autorização:** Acesso operacional controlado ao processo de atualização.  
**Gatilho:** solicitação explícita da operação indicada.

**Precondições:** Nova versão do catálogo do produto e configuração explícita de atribuição; compatibilidade validada pelo procedimento posterior.

**Fluxo principal:** Validar associações intencionais, representação e existência de administrador apto com catálogo atualizado completo; aplicar efeitos coerentes e auditoria; liberar tráfego atualizado somente após satisfazer condições.

**Pós-condições:** Sem concessão automática ao papel inicial; compatibilidade e segurança preservadas.

**Condições de erro e critérios de aceite:** Não liberar tráfego da versão atualizada se faltar atribuição, administrador completo, integridade ou auditoria; implementação do rollout/rollback permanece 11.

**Auditoria:** ator, alvos conhecidos, operação, resultado, instante UTC e request_id, sem segredos; observar IAS-DEC-050.  
**Rastreabilidade:** IAS-REQ-FUN-074; IAS-DEC-051.

## 26. Continuidade

**Continuidade atual:** revisão e aprovação coordenada do pacote final 01–10 conforme `10` §14.4. O texto seguinte é registro histórico pré-07, sem transferir aprovação à proposta atual.

### Marco histórico

`00` v4.0.1 e `01` v2.0.1 foram as fontes da revisão de 2026-09-21; 00 v4.1.1 e 01 v2.1.1 foram consultadas para 2.0.2; 00 v4.1.2 e 01 v2.1.3 foram fontes editoriais de 2.0.4. A sincronização 2.1.0 consultou 00 v4.2.0 e 01 v2.2.0; esta correção 2.1.1 consulta 00 v4.2.1 e 01 v2.2.1. O estado aprovado e os marcos históricos permanecem; 06 v1.0.0 foi aprovado. Os 38 casos de uso permanecem. Q52 está resolvida na parcela transacional, Q60/Q61 resolvidas sem efeito comportamental, Q64 resolvida para persistência/concorrência/TTL e Q74 para mecanismo durável; as demais questões não deliberadas preservam seus encaminhamentos. A elaboração de 07 aguarda revisão humana desta sincronização e autorização posterior. Implementação não autorizada; schema físico ainda não aprovado.
