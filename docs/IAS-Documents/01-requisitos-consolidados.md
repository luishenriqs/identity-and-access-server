# Identity and Access Server — IAS

## Requisitos consolidados

**Status do documento:** Aprovado  
**Versão:** `2.6.0-proposta`  
**Data de aprovação histórica anterior:** 2026-09-09  
**Data da sincronização normativa anterior:** 2026-09-23  
**Data desta revisão proposta:** 2026-09-26  
**Fonte normativa superior:** `00-decisoes-canônicas.md`  
**Fonte histórica subordinada:** `historico/IAS-arquitetura-proposta.md`  
**Decisões humanas especializadas desta sincronização:** `historico/rodada-autorizacao-2026-09/rodada-de-decisoes-10.md`, v0.1.0, 10-Q01 (credencial) e 10-Q02 (faixa de TTL); não substituem a hierarquia normativa  
**Escopo:** consolidar requisitos de produto, delimitar a V1, registrar as decisões aprovadas e preparar o detalhamento especializado

**Revisão editorial pós-aprovação do 05:** 2026-09-21 — continuidade, gate e rastreabilidade atualizados; versão documental e conteúdo técnico preservados.

**Registro da aprovação coordenada — 2026-09-25:** aprovado o conteúdo integral desta versão na baseline 01–10, sem alteração técnica. O identificador de versão revisado, inclusive o sufixo `-proposta`, é preservado para rastreabilidade e não indica o estado atual. Menções à proposta, à revisão ou à aprovação pendente nos registros anteriores documentam o ciclo encerrado; o estado vigente é **Aprovado**, conforme `10` §14.4. A aprovação abrange as especializações técnicas revisadas, sem reclassificá-las retroativamente como decisões humanas da rodada preparatória.

**Pacote final de sincronização — 2026-09-25:** Q01 foi incorporada em 01–09; Q07 em 08; CSRF e digest de refresh em 07/09. TTL de serviço e `expires_in` preservados. Esta versão está **Aprovada** por autorização expressa do responsável pelo projeto em 2026-09-25, após conclusão da revisão técnica independente com aprovação recomendada, conforme informado pelo responsável. A aprovação humana coordenada de 01–10 estabelece sua vigência documental conjunta; implementação não autorizada. Versões e evidências em `10` §§14.4–14.7.

**Sincronização normativa de Q71 — 2026-09-26:** esta revisão incorpora `IAS-DEC-061`, aprovada expressamente pelo responsável após revisão independente da rodada preparatória de 11. A sincronização define requisitos testáveis de recuperação administrativa emergencial sem autorizar implementação e sem reabrir a baseline aprovada de 01–10 fora das remissões necessárias a Q71.

**Registro histórico de REV-10-009/010 (2026-09-24; não descreve o pacote atual):** `2.4.0-proposta` é proposta, não aprovada. A versão anterior `2.3.0` e seus registros de aprovação permanecem históricos; não aprovam esta revisão. A sincronização de TTL de serviço está escrita no pacote 01 v2.4.0-proposta, 02 v2.2.0-proposta, 04 v2.2.0-proposta, 06 v1.2.0-proposta, 08 v0.3.0-proposta, 09 v1.1.0-proposta e 10 v0.3.0-proposta, subordinada a `00` v4.3.0, à consolidação proposta em `01` e a 10-Q02 humana. O fluxo obrigatório é: correção documental do pacote → revisão técnica do pacote completo → aprovação humana coordenada das versões alteradas → vigência conjunta. Até esse gate, as alterações não são baseline aprovada. Ver `10` §§14.4–14.6. As demais integrações de Q01, Q07, refresh e CSRF não são executadas nesta revisão; não há autorização de implementação.

### Histórico de versões

| Versão | Data | Síntese |
|---|---|---|
| `2.6.0-proposta` | 2026-09-26 | Sincronização já registrada de Q71/IAS-DEC-061 em FUN-062 e FUN-077. Entrada de histórico acrescentada na correção editorial de 11; não altera requisitos nem aprova 11 ou implementação. |
| `2.5.0-proposta` | 2026-09-25 | IAS-REV-GLOBAL-001–005: Q01 em FUN-015 e fechamento de Q46; fontes especializadas de Q01/Q02 explícitas. Proposta sujeita a nova revisão global e aprovação humana coordenada; sem autorização de implementação. |
| `2.4.0-proposta` | 2026-09-24 | Sincronização normativa de IAS-REQ-DEC-015/022 com 10-Q02: TTL de serviço padrão 5 min, mínimo 1 e máximo 10; REV-10-009. Sem novo requisito ou decisão canônica. Proposta sujeita a revisão e aprovação humana coordenada; aprovação anterior não transferida. |
| `2.3.0` | 2026-09-23 | 08-R6 pós-revisão independente: promoção normativa expressamente aprovada pelo responsável de 4096 bytes e método de medição em IAS-REQ-FUN-071; não constitui aprovação de implementação nem aprovação de 08. |
| `2.2.1` | 2026-09-22 | Correção normativa de completude em `IAS-REQ-FUN-075` e atualização do estado de aprovação pré-07; 107 requisitos preservados. |
| `2.2.0` | 2026-09-22 | Sincronização normativa com `IAS-DEC-056`–`IAS-DEC-060`: acesso PostgreSQL, baseline física, rotação própria, idempotência e contingência durável; 107 requisitos preservados. |
| `2.1.3` | 2026-09-22 | Sincronização exclusivamente editorial da aprovação de 06 v1.0.0 e do gate de elaboração documental de 07; 107 requisitos preservados. |
| `2.1.2` | 2026-09-22 | Atualização editorial da continuidade: 06 candidato à revisão e gate de 07 não liberado; requisitos preservados. |
| `2.1.1` | 2026-09-22 | Correção de remissão de Q62 em `IAS-REQ-FUN-069` após sua resolução; requisitos preservados. |
| `2.1.0` | 2026-09-22 | Sincronização com `IAS-DEC-053` a `IAS-DEC-055`; requisitos de estado compartilhado, consistência interna e falha fechada dos controles de abuso. |
| `2.0.2` | 2026-09-21 | Correção editorial da sequência histórica entre 00 v4.0.0/4.0.1 e 01 v2.0.0/2.0.1; conteúdo normativo preservado. |
| `2.0.1` | 2026-09-21 | Revisão editorial e de rastreabilidade após 00 v4.0.1; sem alteração semântica dos requisitos aprovados. |
| `2.0.0` | 2026-09-21 | Sincronização autorizada com 00 4.0.0; requisitos IAS-REQ-FUN-059–075; Q80/Q81 incorporadas; preservadas reservas posteriores. |
| `1.1.0` | 2026-09-20 | Sincronização de `IAS-REQ-DEC-016` com `IAS-DEC-028`, versão `3.0.0`: teto total por conta e subteto administrativo aprovados. |
| `1.0.0` | 2026-09-09 | Consolidação e aprovação inicial dos requisitos da V1. |

---

## 1. Finalidade

Este documento consolida os requisitos funcionais, não funcionais, de integração, segurança e operação do Identity and Access Server — IAS.

Ele responde:

- quais capacidades o produto IAS deverá oferecer;
- quais comportamentos são obrigatórios;
- quais comportamentos dependem de configuração ou contexto;
- quais responsabilidades permanecem na aplicação consumidora;
- quais capacidades foram adiadas e ainda não possuem especificação implementável;
- quais requisitos deverão ser detalhados pelos documentos especializados.

Este documento estabelece requisitos e baselines de produto. O detalhamento físico continuará nos documentos especializados. Portanto, este documento não substitui:

- entidades e relacionamentos definitivos;
- valores e transições completos de estados;
- contratos de API;
- esquema do banco de dados;
- esquema físico completo e migrations;
- especificações OpenAPI completas;
- procedimentos operacionais executáveis;
- modelos detalhados de ameaça e planos completos de teste.

Essas definições permanecem subordinadas às decisões canônicas e aos documentos especializados correspondentes.

---

## 2. Estado de aprovação

**Registro histórico das aprovações anteriores, até v2.3.0:** os requisitos receberam aprovação inicial em 2026-09-09. A proposta v2.5.0-proposta depende do gate coordenado acima. A versão `2.0.0` incorporou a rodada expressamente aprovada e realizou a sincronização normativa com `00-decisoes-canônicas.md` v4.0.0. As versões `2.0.1` e `2.0.2` realizaram correções editoriais e de rastreabilidade. A versão `2.1.0` sincronizou `IAS-DEC-053` a `IAS-DEC-055`; `2.1.1` a `2.1.3` são correções editoriais, sendo a última o registro histórico da aprovação de 06 e do gate então liberado para 07. A versão `2.2.0` sincronizou normativamente `IAS-DEC-056` a `IAS-DEC-060` antes de 07; esta correção `2.2.1` explicita o identificador interno do registro idempotente já aprovado em Q64. A elaboração de 07 aguarda revisão humana desta sincronização e autorização posterior. Nenhuma dessas versões altera a data da aprovação original dos requisitos.

Os requisitos foram extraídos das decisões canônicas, das afirmações normativas do documento-base e das deliberações realizadas durante a revisão. A aprovação histórica abrange as decisões, baselines, modalidades, fronteiras, adiamentos e critérios das versões então aprovadas, incluindo a substituição da stack inicialmente proposta por Go.

Após a aprovação:

- `00-decisoes-canônicas.md` permanece como fonte de maior precedência;
- este documento assume precedência sobre documentos especializados, backlog, plano mestre, README e documento-base;
- divergências deverão ser resolvidas em favor das decisões canônicas e deste documento, nessa ordem;
- mudanças de comportamento, contrato, segurança ou arquitetura exigirão registro formal;
- o gate histórico para `02-casos-de-uso-e-atores.md` foi satisfeito; a continuidade vigente é registrada na seção 24.

---

## 3. Hierarquia e interpretação

### 3.1 Precedência

A interpretação dos requisitos deverá respeitar:

1. `00-decisoes-canônicas.md`;
2. este documento, depois de aprovado;
3. documento especializado do tema;
4. backlog e plano mestre;
5. `README.md`;
6. documento-base.

Um requisito não poderá ser detalhado de maneira incompatível com uma decisão canônica.

### 3.2 Modalidades

| Modalidade | Significado |
|---|---|
| Obrigatório | Comportamento ou restrição necessário ao produto IAS. |
| Condicional | Obrigatório quando o recurso estiver habilitado ou quando a condição descrita ocorrer. |
| Configurável | Obrigatório oferecer capacidade de configuração por instância, dentro de limites seguros ainda a detalhar. |
| Consumidora | Responsabilidade obrigatória da aplicação consumidora, registrada para preservar a fronteira. |
| Pendente | Matéria sem definição suficiente; não pode orientar implementação até deliberação. |

### 3.3 Estados dos requisitos

| Estado | Significado |
|---|---|
| Proposto | Extraído das fontes, ainda aguardando aprovação formal. |
| Aprovado | Requisito aceito formalmente após aprovação deste documento. |
| Pendente | Requisito incompleto ou dependente de decisão registrada. |
| Fora de escopo | Responsabilidade excluída do IAS pelas decisões canônicas. |

Os requisitos e decisões da baseline anterior permanecem aprovados, salvo capacidades futuras ou fora de escopo. A sincronização de Q01 em IAS-REQ-FUN-015 e de TTL de serviço em IAS-REQ-DEC-015/022 nesta versão é proposta e depende da revisão e aprovação coordenada do pacote; não recebe aprovação por herança.

### 3.4 Linguagem normativa

- **Deverá** indica obrigação.
- **Não deverá** indica proibição.
- **Poderá** indica capacidade permitida, mas não obrigatoriedade de habilitação em toda instância.
- Exemplos não estabelecem nomes, valores ou contratos definitivos.

---

## 3.5 Decisões aprovadas para fechamento dos requisitos

As decisões desta seção resolvem o catálogo da seção 17 no nível necessário para consolidar os requisitos. Elas deverão ser detalhadas, sem alteração de sentido, nos documentos especializados. Qualquer mudança posterior de comportamento, contrato, segurança ou arquitetura exigirá aprovação e registro em `00-decisoes-canônicas.md`.

### 3.5.1 Escopo e atores da V1

#### IAS-REQ-DEC-001 — Escopo mínimo técnico

A V1 deverá incluir:

- criação administrativa de contas;
- autenticação por e-mail e senha;
- login e logout;
- alteração autenticada de senha;
- sessões persistentes;
- access token curto e assinado;
- renovação silenciosa;
- revogação da sessão atual e revogação administrativa;
- papéis e capacidades básicos;
- validação local pela API consumidora;
- política de senha, proteção contra abuso e auditoria essencial;
- configuração e provisionamento mínimos.

Cadastro público, convite, aprovação, verificação de e-mail, recuperação de acesso, senha temporária, troca obrigatória, gestão do usuário sobre múltiplas sessões, introspecção, reautenticação, MFA, provedores externos, SDK, CLI e painel administrativo ficam fora da V1. Permanecem capacidades futuras do produto.

A implementação deverá preservar fronteiras evolutivas, sem implementar antecipadamente funcionalidades futuras nem criar abstrações sem caso de uso concreto.

#### IAS-REQ-DEC-002 — Atores da V1

Os atores da V1 serão:

- usuário final;
- administrador humano do IAS;
- aplicação consumidora autenticada como serviço;
- operador da instância.

A administração humana será realizada por API, sem painel. A aplicação consumidora não receberá poderes administrativos automaticamente. O operador provisionará de forma segura a primeira conta administrativa.

#### IAS-REQ-DEC-003 — Persistência sem `remember_me`

A V1 não aceitará `remember_me` nem escolha equivalente no login. A persistência será determinada pela política da instância e pela categoria de acesso. Sessões administrativas usarão política mais restritiva.

### 3.5.2 Metas não funcionais

#### IAS-REQ-DEC-004 — Capacidade mínima validada

Uma instância da V1 deverá ser validada para:

```text
100.000 contas cadastradas
20.000 usuários ativos mensais
20.000 sessões simultaneamente ativas
100 requisições por segundo sustentadas
300 requisições por segundo em pico temporário
```

Os testes deverão documentar infraestrutura, duração, distribuição da carga, taxa de erro e resultados. Esses valores não constituem teto estrutural permanente.

#### IAS-REQ-DEC-005 — Latência

Sob a carga aprovada e em ambiente de referência documentado:

```text
Login com senha: p95 <= 600 ms
Renovação: p95 <= 250 ms
Logout: p95 <= 250 ms
Consulta administrativa simples: p95 <= 400 ms
Escrita administrativa: p95 <= 600 ms
```

A medição incluirá IAS e banco, excluirá a rede pública do usuário e não poderá reduzir a segurança do hash de senha para atingir a meta.

#### IAS-REQ-DEC-006 — Disponibilidade e recuperação

```text
Disponibilidade mensal: >= 99,5%
RTO: <= 2 horas
RPO: <= 15 minutos
```

Indisponibilidade das dependências obrigatórias da instância contará como indisponibilidade do IAS. Backup e restore deverão ser testados. Uma restauração não poderá reativar silenciosamente sessões ou credenciais previamente revogadas; o procedimento conservador deverá invalidar sessões quando a preservação segura do estado de revogação não puder ser demonstrada.

### 3.5.3 Identidade e credenciais

#### IAS-REQ-DEC-007 — Identificador e dados mínimos

O e-mail será o único identificador de login da V1. A conta conterá:

- identificador interno estável e opaco;
- e-mail e valor normalizado;
- nome de exibição opcional;
- dimensões de estado aplicáveis;
- origem da criação;
- datas de criação e atualização.

Telefone, nome de usuário e dados de perfil ou domínio não serão armazenados na V1.

O e-mail será normalizado removendo espaços externos e convertendo o valor para minúsculas. Serão rejeitados formato, tamanho, caracteres de controle e espaços internos inválidos. A unicidade será aplicada ao valor normalizado. O IAS não removerá pontos, sufixos `+` nem aplicará regras particulares de provedores.

#### IAS-REQ-DEC-008 — Criação, convite e aprovação

Origem da criação, política de criação, convite e aprovação serão dimensões conceitualmente separadas. Na V1:

```text
creation_policy = administrator_only
creation_origin = administrator
invitation = não suportado
approval = não requerido
```

Os contratos futuros poderão acrescentar outras origens e políticas sem reutilizar um único campo para significados diferentes.

#### IAS-REQ-DEC-009 — Política de senha

A V1 adotará estas regras:

- Argon2id como algoritmo de derivação de senha;
- parâmetros iniciais mínimos de 19 MiB de memória, 2 iterações e paralelismo 1;
- calibração na infraestrutura de referência, sem reduzir o piso aprovado e sem ultrapassar a meta de latência;
- salt aleatório exclusivo gerado pela biblioteca criptográfica;
- pepper opcional somente se armazenado fora do banco e gerenciado como segredo;
- mínimo de 15 caracteres;
- máximo aceito de pelo menos 64 caracteres;
- suporte a espaços e Unicode;
- ausência de regras obrigatórias de composição;
- bloqueio de senhas comuns ou sabidamente comprometidas por lista local versionada;
- ausência de expiração periódica sem evidência de comprometimento;
- comparação e tratamento de erros resistentes a enumeração e diferenças observáveis evitáveis.

Parâmetros deverão ser versionados para permitir `rehash` oportunista após autenticação válida.

#### IAS-REQ-DEC-010 — Alteração, recuperação e métodos adicionais

A criação administrativa da V1 receberá uma senha inicial pelo canal administrativo protegido. O IAS não a persistirá em texto claro, não a retornará após a criação e não a registrará. A entrega dessa senha ao usuário ocorrerá por canal externo sob responsabilidade operacional da instância.

A alteração autenticada de senha fará parte da V1 e exigirá a senha atual. Após a alteração, as demais sessões da conta serão revogadas; a sessão que realizou a mudança poderá permanecer ativa mediante emissão de novos artefatos. Nesse caso, a mesma transação PostgreSQL atualizará o verificador, preservará a sessão autora e sua família de renovação, consumirá o membro corrente, criará exatamente um sucessor vinculado ao predecessor e persistirá revogações e auditoria obrigatórias, conforme `IAS-DEC-058`.

Recuperação de acesso, redefinição sem sessão autenticada, senha temporária, troca obrigatória, MFA e provedores externos ficam para versões futuras. A V1 não deverá expor endpoints parciais desses fluxos.

Essa limitação implica que perda da senha exigirá substituição administrativa da credencial, com revogação de todas as sessões e entrega externa da nova senha; não haverá recuperação autônoma na V1. A operação deverá ser explicitamente autorizada e auditada. Essa restrição constará da documentação de implantação e impedirá que a V1 seja apresentada como ciclo completo de autosserviço.

### 3.5.4 Estados e autorização

#### IAS-REQ-DEC-011 — Dimensões e nomes canônicos

As dimensões permanecerão separadas:

```text
account_status: active | disabled
verification_status: not_required | pending | verified
approval_status: not_required | pending | approved | rejected
credential_status: active | disabled | compromised
must_change_password: boolean
```

O nome canônico será `verification_status`, não `email_verification_status`, para permitir outros verificadores futuros. Na V1, contas válidas usarão `verification_status = not_required`, `approval_status = not_required` e `must_change_password = false`.

Bloqueios temporários por abuso serão controles de segurança separados e não novos valores silenciosos de `account_status`.

#### IAS-REQ-DEC-012 — Papéis e capacidades

- papel será um agrupador nomeado de capacidades;
- capacidade será uma permissão atômica com chave estável;
- contas poderão possuir múltiplos papéis;
- papéis e capacidades terão relacionamento muitos-para-muitos;
- atribuição direta de capacidades a contas ficará fora da V1;
- nomes serão únicos por instância;
- exclusão física de papel ou capacidade em uso será proibida; desativação e remoção de vínculos serão auditadas;
- o papel administrativo inicial será provisionado com capacidades explícitas, sem bypass implícito de autorização;
- a aplicação consumidora continuará responsável pelas regras de domínio.

#### IAS-REQ-DEC-013 — Informação de autorização no token

O access token humano da V1 conterá a projeção de papéis e capacidades efetivas do contexto/destinatário, conforme IAS-REQ-FUN-064 e IAS-DEC-044. O IAS deverá minimizar, ordenar deterministicamente e limitar seu tamanho. Dados de domínio e dados pessoais desnecessários serão proibidos.

Alterações de papéis ou capacidades produzirão uma nova versão de autorização da conta. Renovações posteriores usarão a versão atual. Tokens já emitidos poderão permanecer válidos somente até sua expiração curta. Ao remover privilégios administrativos, o IAS também revogará todas as sessões administrativas da conta.

#### IAS-REQ-DEC-014 — Classificação de operações na V1

Na V1, APIs consumidoras usarão validação local. Endpoints administrativos do próprio IAS validarão sessão, conta, papel, capacidade e política diretamente no IAS. As categorias públicas de introspecção e reautenticação não serão expostas até os respectivos módulos serem implementados.

### 3.5.5 Sessões, tokens e renovação

#### IAS-REQ-DEC-015 — Durações padrão

```text
Access token de usuário: 10 minutos
Clock skew máximo aceito: 60 segundos

Sessão normal:
- inatividade: 30 dias
- limite absoluto: 90 dias
- cookie persistente

Sessão administrativa:
- inatividade: 12 horas
- limite absoluto: 7 dias
- cookie não persistente após a sessão do navegador

Token de serviço: padrão de 5 minutos; configurável por instância de 1 a 10 minutos
```

A faixa de serviço incorpora 10-Q02 humana, que preenche a delegação de `IAS-DEC-027`. O padrão de cinco minutos de `IAS-DEC-034` é lido conjuntamente com essa delegação, sem novo IAS-DEC. Esta consolidação e IAS-REQ-DEC-022 dependem do gate coordenado de `10` §14.4; a escolha humana da faixa não é aprovação automática desta versão. As demais durações não são alteradas por esta sincronização.

A configuração por instância permanece restrita a limites seguros: a faixa de serviço está explicitada acima; os limites dos demais parâmetros continuam sujeitos ao detalhamento posterior. O mecanismo de renovação nunca poderá ultrapassar a expiração da sessão persistente.

#### IAS-REQ-DEC-016 — Sessões simultâneas e revogação

```text
Por conta: máximo de 5 sessões ativas no total.
Dentro desse total: máximo de 2 sessões administrativas ativas.
```

Sessões administrativas integram o teto total. Nova sessão normal verifica o teto total; nova sessão administrativa verifica o teto total e o subteto administrativo. Se a admissão excederia algum teto, a sessão ativa mais antiga do conjunto pertinente será revogada antes da criação, com auditoria. Admissões concorrentes devem preservar ambos os limites. Esta redação acompanha a revisão normativa aprovada de `IAS-DEC-028`, sem criar uma cota administrativa adicional.

Logout revogará a sessão atual. Desabilitação da conta, credencial comprometida e remoção de privilégio administrativo revogarão todas as sessões pertinentes. A alteração de senha revogará as demais sessões.

A listagem e a revogação de outras sessões pelo próprio usuário ficam fora da V1; a revogação administrativa por identificador de conta ou sessão permanece incluída.

#### IAS-REQ-DEC-017 — Renovação segura

O mecanismo de renovação será um token opaco com pelo menos 256 bits aleatórios, entregue exclusivamente em cookie protegido. Somente seu digest será persistido. Ele será:

- vinculado à sessão e à família de renovação;
- rotacionado atomicamente a cada uso bem-sucedido;
- de uso único;
- invalidado com a sessão;
- protegido por detecção de reutilização.

Reutilização confirmada fora da janela técnica de concorrência revogará toda a família e a sessão. Requisições concorrentes dentro de uma janela máxima de 5 segundos não receberão novamente o token emitido; retornarão erro seguro e recuperável. O cliente deverá serializar renovações entre abas. Estado e transações não poderão depender da memória de um único processo.

#### IAS-REQ-DEC-018 — Access token

O access token será JWT assinado com JWS e algoritmo `ES256`. O cabeçalho exigirá `typ`, `alg` e `kid`; o validador usará lista positiva de algoritmo e não inferirá o algoritmo da própria entrada.

Claims mínimos:

```text
iss, aud, sub, exp, iat, nbf, jti, sid,
roles, capabilities, authorization_version
```

Emissão e validação deverão verificar emissor, audiência, tipo, algoritmo, validade temporal e identificadores. O token não será usado para armazenar segredos ou perfil de domínio.

#### IAS-REQ-DEC-019 — Chaves e JWKS

- cada instância possuirá suas próprias chaves;
- chaves privadas ficarão em mecanismo de segredos, fora do banco e do repositório;
- chaves públicas serão distribuídas por endpoint JWKS;
- rotação ordinária ocorrerá no máximo a cada 90 dias;
- chave anterior permanecerá publicada durante período superior à validade máxima do token mais clock skew;
- consumidores deverão atualizar JWKS em `kid` desconhecido e respeitar cache máximo de 5 minutos;
- rotação emergencial poderá remover uma chave comprometida e exigirá atualização imediata dos consumidores;
- geração, ativação, substituição e remoção serão auditadas.

Introspecção e grant de reautenticação permanecem fora da V1.

### 3.5.6 Segurança web e proteção contra abuso

#### IAS-REQ-DEC-020 — Topologia web da V1

Na V1, navegador e IAS deverão operar no mesmo contexto de site, preferencialmente em origens HTTPS distintas sob o mesmo domínio registrável. O navegador chamará diretamente os endpoints de login, renovação e logout do IAS. A API consumidora receberá somente o access token e nunca receberá o token de renovação.

O access token será mantido em memória pelo frontend. Persistência em `localStorage` ou `sessionStorage` será proibida como padrão do IAS.

O cookie de renovação será `HttpOnly`, `Secure`, com domínio host-only, `SameSite=Lax`, caminho restrito aos endpoints necessários e duração limitada pela sessão. A V1 não suportará implantação web cross-site que exija `SameSite=None`.

CORS usará allowlist exata, sem origem curinga com credenciais. Requisições modificadoras autenticadas por cookie exigirão validação de `Origin`; ausência ou divergência será rejeitada. Será usado token CSRF vinculado à sessão como defesa adicional, enviado fora do cookie e validado pelo IAS. `Referer` será apenas sinal complementar.

#### IAS-REQ-DEC-021 — Rate limiting e força bruta

Os limites serão aplicados de forma combinada e distribuída, sem depender exclusivamente de um processo:

```text
Login por conta normalizada: 5 tentativas em 15 minutos
Login por IP: 100 tentativas em 15 minutos
Renovação por sessão: 30 tentativas por minuto
Operações administrativas por conta: 60 por minuto
```

Após 10 falhas consecutivas por conta, novas tentativas válidas serão bloqueadas por 15 minutos. O contador será zerado após autenticação válida ou término seguro da janela. Respostas não revelarão existência da conta. Bloqueios, limites excedidos e recuperações serão auditados. Limites poderão ser ajustados somente dentro de pisos e tetos seguros.

### 3.5.7 Integração entre serviços

#### IAS-REQ-DEC-022 — Autenticação de serviço

Cada aplicação consumidora possuirá `client_id` e segredo aleatório exclusivo, armazenado no IAS somente como digest. A aplicação trocará essas credenciais por token de serviço assinado, com TTL configurável por instância, padrão de 5 minutos, mínimo de 1 minuto e máximo de 10 minutos, audiência e escopos explícitos. Segredos não serão enviados ao navegador nem reutilizados como tokens de acesso.

Na V1, a identidade de serviço não concederá administração de contas. JWKS e health check de disponibilidade poderão ser públicos e não sensíveis; prontidão detalhada e endpoints internos exigirão autenticação apropriada.

#### IAS-REQ-DEC-023 — Conta e perfil de domínio

A correlação usará o identificador opaco da conta (`sub`) sem foreign key entre bancos. Na V1, a aplicação consumidora criará ou atualizará seu perfil de modo idempotente quando receber uma identidade válida, usando `sub` como chave lógica única.

O IAS não coordenará transação distribuída com o banco consumidor. Falha ao criar o perfil não removerá a conta automaticamente; a aplicação deverá repetir a operação com segurança e impedir acesso a recursos que dependam do perfil até concluir sua própria regra de domínio.

Eventos externos de integração, outbox e reconciliação automatizada ficam para versões futuras. Eventos internos de auditoria continuam obrigatórios.

### 3.5.8 Tecnologia, API e provisionamento

#### IAS-REQ-DEC-024 — Stack de referência

A implementação inicial usará:

```text
Linguagem: Go (Golang)
Toolchain: versão estável suportada na data de início da implementação
Servidor HTTP e roteamento: biblioteca padrão net/http
Banco: PostgreSQL
Contrato externo: REST sobre HTTPS com JSON
```

A V1 não adotará framework HTTP obrigatório. O núcleo utilizará `net/http` e suas capacidades de roteamento, favorecendo dependências mínimas e APIs explícitas. Bibliotecas adicionais somente poderão ser incluídas mediante necessidade concreta, avaliação de segurança e registro da finalidade.

O projeto utilizará Go Modules, `context.Context` para cancelamento e prazos de operações, erros tratados explicitamente e concorrência controlada. Goroutines não poderão manter estado crítico de sessão exclusivamente em memória nem sobreviver sem política clara de encerramento.

Acesso a dados no runtime: `pgx/v5` com `pgxpool`; migrations: `golang-migrate/migrate`, em ferramenta separada da biblioteca de runtime. A persistência utilizará SQL explícito e parametrizado, sem ORM como camada principal; transações, isolamento e locking serão controlados explicitamente. Migrations serão versionadas, com rollback documentado quando tecnicamente seguro. SQL, isolamento final, ordem de locks, retries e deadlocks concretos ficam em 07/10, conforme `IAS-DEC-056`.

Conforme `IAS-DEC-057`, IDs internos serão UUIDv7 gerados pela aplicação e armazenados em PostgreSQL `uuid`; timestamps persistentes serão `timestamptz`, tratados conceitualmente como UTC. A integridade relacional usará constraints explícitas conforme aplicável. Identificadores externos permanecem opacos, sem `bigint` sequencial público nem foreign key entre o banco IAS e o banco consumidor. A concretização das constraints e índices fica em 07.

#### IAS-REQ-DEC-025 — Contratos e erros

- prefixo de versão `/v1`;
- especificação OpenAPI como contrato verificável;
- JSON em `snake_case`;
- timestamps UTC em RFC 3339;
- identificadores opacos como strings;
- paginação por cursor;
- erros no formato Problem Details (`application/problem+json`);
- código estável e legível por máquina para erros de negócio;
- `Idempotency-Key` obrigatório em criações administrativas e outras escritas não naturalmente idempotentes;
- respostas de autenticação resistentes a enumeração;
- mudança incompatível somente em nova versão principal da API.

Rotas, payloads, códigos e schemas completos serão definidos em `08-contratos-da-api.md`.

#### IAS-REQ-DEC-026 — Configuração e bootstrap

- configuração não secreta em arquivo versionável, validado por schema;
- segredos fornecidos por variáveis de ambiente ou mecanismo externo de segredos;
- precedência explícita e documentada;
- falha rápida diante de configuração ausente, inválida ou insegura;
- migrations executadas por comando separado e idempotente;
- bootstrap executado por comando separado, transacional e seguro para repetição;
- primeira conta administrativa criada sem registrar ou imprimir senha em logs;
- imagem de container versionada como forma inicial de distribuição;
- health checks separados para disponibilidade e prontidão.

Não haverá CLI dedicada; os comandos operacionais pertencerão ao mesmo artefato executável do IAS.

### 3.5.9 Auditoria, privacidade e observabilidade

#### IAS-REQ-DEC-027 — Auditoria

Eventos de autenticação, sessão, credencial, conta, autorização, administração, configuração sensível e chaves deverão gerar registros append-only no nível da aplicação. Cada registro conterá tipo, resultado, instante UTC, ator, alvo, sessão quando aplicável, origem técnica minimizada, `request_id` e metadados permitidos.

Senhas, tokens completos, segredos, cookies e hashes de credenciais serão proibidos em logs e auditoria. O acesso aos registros será restrito e também auditado.

Retenção padrão:

```text
Auditoria de segurança: 365 dias
Logs operacionais: 30 dias
Métricas agregadas: 90 dias
```

Prazos serão configuráveis dentro de limites aprovados. Após exclusão ou anonimização de conta, auditoria necessária à segurança preservará identificadores pseudonimizados, sem manter perfil de domínio.

Alertas avançados e canais externos ficam fora da V1. A V1 deverá expor métricas e logs estruturados suficientes para que a infraestrutura configure alertas de disponibilidade, erros, abuso e falhas de renovação.

#### IAS-REQ-DEC-028 — Observabilidade

- logs estruturados em JSON;
- `request_id` recebido ou gerado e propagado;
- métricas de latência, volume, erros, autenticação, renovação, rate limiting e pool de banco;
- traces para operações essenciais, sem conteúdo sensível;
- dashboards externos não fazem parte do IAS;
- cardinalidade será limitada;
- health checks não retornarão segredos nem detalhes exploráveis.

### 3.5.10 Testes e compatibilidade

#### IAS-REQ-DEC-029 — Estratégia de testes

A validação incluirá:

- testes unitários de políticas e transições;
- testes de integração com PostgreSQL real;
- testes de contrato derivados da OpenAPI;
- testes end-to-end dos fluxos da V1;
- testes de autorização positivos e negativos;
- testes de concorrência da renovação e limites de sessão;
- testes de abuso, enumeração, replay, CSRF, CORS e rate limiting;
- testes de migrations, bootstrap, backup e restore;
- testes de carga contra as metas aprovadas;
- `gofmt`, `go vet`, análise estática aprovada, testes com detector de data races e `go build`;
- verificação de dependências e segredos;
- matriz de compatibilidade entre IAS e aplicação consumidora.

Nenhuma validação poderá ser declarada sem execução e evidência preservada.

#### IAS-REQ-DEC-030 — Compatibilidade evolutiva

- versionamento semântico do produto;
- APIs incompatíveis exigem nova versão principal do contrato;
- alterações aditivas permanecem na versão vigente quando compatíveis;
- consumidores deverão ignorar claims adicionais desconhecidos, mas rejeitar algoritmo, emissor, audiência ou tipo incompatível;
- migrations deverão favorecer expansão antes de contração;
- remoções exigirão período de depreciação documentado;
- durante atualização compatível, versão nova do IAS deverá aceitar dados produzidos pela versão imediatamente anterior;
- rollback somente será declarado quando migration e código permitirem retorno seguro;
- cada release publicará notas de compatibilidade e procedimentos de atualização.

---

## 4. Premissas obrigatórias

### IAS-REQ-PRE-001 — Implantação isolada

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-001`

Cada aplicação consumidora deverá utilizar uma instância exclusiva do IAS, com deploy, banco, dados, segredos, chaves, configuração e ciclo operacional próprios.

**Critério de aceite documental:** nenhum requisito ou documento posterior pressupõe compartilhamento de instância, dados ou operação entre aplicações consumidoras.

### IAS-REQ-PRE-002 — Serviço independente

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-001`, `IAS-DEC-002`

O IAS deverá operar como serviço independente, com fronteira e integração explícitas, e não como código copiado para dentro do backend consumidor.

**Critério de aceite documental:** arquitetura e contratos representam o IAS como componente implantável separadamente.

### IAS-REQ-PRE-003 — Independência de domínio

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-002`

O IAS deverá atender aplicações de domínios distintos sem incorporar regras específicas desses domínios.

**Critério de aceite documental:** entidades, estados, APIs e políticas do IAS permanecem genéricos de identidade e acesso.

### IAS-REQ-PRE-004 — Minimização de dados

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-003`

O IAS deverá armazenar somente dados necessários à identidade, acesso, segurança e auditoria genérica.

**Critério de aceite documental:** cada dado previsto possui finalidade dentro da fronteira do IAS.

### IAS-REQ-PRE-005 — Autorização composta

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-004`

A autorização final deverá combinar as verificações genéricas do IAS com a regra contextual da aplicação consumidora.

```text
acesso permitido =
  sessão válida
  AND conta habilitada
  AND capacidade presente
  AND política genérica satisfeita
  AND regra de domínio satisfeita
```

**Critério de aceite documental:** nenhum fluxo atribui exclusivamente ao IAS uma decisão que dependa de contexto de domínio.

---

## 5. Requisitos funcionais — identidade e contas

### IAS-REQ-FUN-001 — Criar conta

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 6.1

O IAS deverá permitir a criação de contas de identidade conforme a política configurada para a instância e para o papel aplicável.

**Critérios de aceite:**

- criação não autorizada pela política aplicável é rejeitada;
- criação válida produz uma identidade própria do IAS;
- dados de domínio não são exigidos como parte da conta.

### IAS-REQ-FUN-002 — Armazenar identidade mínima

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-003`

O IAS deverá persistir o conjunto mínimo de dados aprovado para identificar a conta e controlar seu acesso.

**Critérios de aceite:**

- o conjunto definitivo é definido em `03-entidades-e-relacionamentos.md`;
- cada campo possui finalidade documentada;
- perfis completos permanecem fora do IAS.

### IAS-REQ-FUN-003 — Normalizar identificadores

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 6.1

O IAS deverá normalizar identificadores de conta segundo regras únicas e documentadas antes de utilizá-los em comparação, unicidade ou autenticação.

**Critérios de aceite:**

- a regra é determinística;
- criação e autenticação utilizam a mesma normalização;
- a V1 aceita somente e-mail e aplica a normalização de `IAS-REQ-DEC-007`.

### IAS-REQ-FUN-004 — Controlar dimensões independentes de estado

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 8

O IAS deverá representar separadamente as dimensões de estado da conta, verificação, aprovação, credencial e troca obrigatória de senha.

**Critérios de aceite:**

- essas dimensões não são fundidas em um único estado genérico;
- os valores e transições serão definidos em `04-estados-e-transicoes.md`;
- a aptidão para autenticar ou acessar resulta da combinação das dimensões aplicáveis.

### IAS-REQ-FUN-005 — Registrar origem da criação

**Modalidade:** Obrigatório  
**Origem:** documento-base, seções 6.1 e 11

O IAS deverá registrar a origem da criação de cada conta.

**Critérios de aceite:**

- a origem é distinguível para auditoria;
- a V1 registra `administrator`, preservando enumeração extensível;
- o registro não contém segredo ou credencial em texto claro.

### IAS-REQ-FUN-006 — Configurar política de criação

**Modalidade:** Configurável  
**Origem:** `IAS-DEC-011`, documento-base, seção 11

O IAS deverá preservar suporte evolutivo a políticas configuráveis de criação. Na V1, entretanto, a única política implementável será administrator_only, conforme IAS-REQ-DEC-008.

**Critérios de aceite:**

- na V1, nenhuma configuração poderá habilitar política diferente de administrator_only; diferenciação de política por papel pertence a versão futura.
- a origem e a autorização da criação são verificadas;
- origem, convite e aprovação permanecem dimensões separadas conforme `IAS-REQ-DEC-008`.

### IAS-REQ-FUN-007 — Vincular papéis à conta

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 6.1; `IAS-DEC-011`

O IAS deverá permitir vincular papéis configurados na instância às contas.

**Critérios de aceite:**

- somente papéis válidos da instância podem ser vinculados;
- múltiplos papéis são suportados quando a configuração permitir;
- regras de concessão, remoção e ativação serão definidas no modelo de autorização.

### IAS-REQ-FUN-008 — Não armazenar perfil de domínio

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-002`, `IAS-DEC-003`

O IAS não deverá armazenar o perfil completo ou atributos cuja finalidade seja exclusivamente operacional ou contextual da aplicação consumidora.

**Critério de aceite:** dados como agenda, matrícula, pedido, pagamento, endereço de entrega e progresso não integram a conta do IAS.

---

## 6. Requisitos funcionais — credenciais

### IAS-REQ-FUN-009 — Definir credencial inicial

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 6.2

O IAS deverá permitir estabelecer uma senha inicial conforme o fluxo de criação aprovado.

**Critérios de aceite:**

- a senha atende à política vigente;
- a senha em texto claro não é persistida;
- a origem da senha e o fluxo aplicável serão detalhados posteriormente.

### IAS-REQ-FUN-010 — Armazenar hash de senha

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 6.2

O IAS deverá armazenar somente representação derivada segura da senha, nunca a senha em texto claro.

**Critérios de aceite:**

- logs, eventos e respostas não expõem a senha;
- algoritmo e parâmetros partem da baseline de `IAS-REQ-DEC-009` e serão detalhados em `09-seguranca-e-ameacas.md`;
- a verificação não exige recuperar a senha original.

### IAS-REQ-FUN-011 — Alterar senha

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 6.2

O IAS deverá permitir que uma conta apta altere sua senha mediante controles de autenticação e segurança aplicáveis.

**Critérios de aceite:**

- a nova senha atende à política vigente;
- o evento é auditável;
- os efeitos sobre sessões e credenciais seguirão IAS-REQ-DEC-010 e serão detalhados nos documentos especializados correspondentes.

### IAS-REQ-FUN-012 — Redefinir senha e recuperar acesso

**Modalidade:** Condicional — versão futura  
**Origem:** documento-base, seção 6.2

O IAS deverá oferecer recuperação de acesso e redefinição de senha por fluxo seguro.

**Critérios de aceite:**

- o fluxo não revela indevidamente a existência da conta;
- o requisito pertence ao produto futuro e não possui endpoint parcial na V1;
- conclusão bem-sucedida é auditável.

### IAS-REQ-FUN-013 — Suportar senha temporária

**Modalidade:** Condicional — versão futura  
**Origem:** documento-base, seção 6.2

Quando habilitado pelo fluxo de criação aplicável, o IAS deverá permitir senha temporária e exigir sua substituição.

**Critérios de aceite:**

- o caráter temporário é representado separadamente da habilitação da conta;
- o fluxo impede tratar a senha temporária como credencial permanente;
- o requisito pertence ao produto futuro e não integra a V1.

### IAS-REQ-FUN-014 — Exigir troca obrigatória de senha

**Modalidade:** Condicional — versão futura  
**Origem:** documento-base, seções 6.2 e 8

Quando `must_change_password` estiver ativo, o IAS deverá restringir o fluxo autenticado conforme política a ser definida até a troca válida da senha.

**Critérios de aceite:**

- a condição não é confundida com `credential_status`;
- a troca bem-sucedida remove a exigência segundo transição aprovada;
- operações permitidas durante a pendência serão definidas posteriormente.

### IAS-REQ-FUN-015 — Invalidar credencial

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 6.2; decisão humana 10-Q01 da rodada 10; `10` §8.1

O IAS deverá permitir invalidar uma credencial e impedir seu uso em novas autenticações.

**Critérios de aceite:**

- a invalidação possui motivo auditável;
- credencial inválida não autentica;
- A decisão humana 10-Q01 encerrou Q46: a transição administrativa `active → disabled` da credencial de senha revoga todas as sessões ativas da conta, normais e administrativas, e suas `RefreshTokenFamily`, impede novos logins e refreshes e confirma credencial, revogações e auditoria obrigatória na mesma transação PostgreSQL. Não altera `account_status`; access tokens já emitidos podem continuar aceitos pela validação local da aplicação consumidora até `exp`. O estado e o motivo `credential_disabled` permanecem distintos de `compromised`/`credential_compromised`. Ver `10` §8.1; integração proposta sob o gate coordenado.

### IAS-REQ-FUN-016 — Aplicar política configurável de senha

**Modalidade:** Configurável  
**Origem:** `IAS-DEC-011`, documento-base, seção 6.2

O IAS deverá aplicar a política de senha configurada para a instância dentro dos limites mínimos de segurança do produto.

**Critérios de aceite:**

- criação, alteração e redefinição aplicam a mesma política vigente;
- configuração não pode desativar proteções mínimas;
- a baseline da V1 segue `IAS-REQ-DEC-009`.

---

## 7. Requisitos funcionais — autenticação

### IAS-REQ-FUN-017 — Autenticar conta

**Modalidade:** Obrigatório  
**Origem:** documento-base, seções 6.3 e 17

O IAS deverá autenticar uma conta mediante credencial válida e requisitos genéricos de acesso satisfeitos.

**Critérios de aceite:**

- credencial inválida não cria sessão;
- conta não apta não recebe sessão autenticada comum;
- sucesso cria sessão persistente e permite emitir access token.

### IAS-REQ-FUN-018 — Tratar falhas de autenticação uniformemente

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 6.3

O IAS deverá tratar falhas de autenticação de modo que respostas públicas não revelem detalhes desnecessários sobre conta, credencial ou estado interno.

**Critérios de aceite:**

- mensagens externas seguem contrato uniforme;
- detalhes necessários permanecem disponíveis somente em auditoria protegida;
- credenciais e segredos não são registrados.

### IAS-REQ-FUN-019 — Encerrar sessão por logout

**Modalidade:** Obrigatório  
**Origem:** documento-base, seções 6.3 e 19

O IAS deverá permitir logout com revogação da sessão correspondente e invalidação do mecanismo de renovação.

**Critérios de aceite:**

- novos access tokens não são emitidos para a sessão revogada;
- o logout é idempotente conforme contrato futuro;
- token de acesso já emitido pode permanecer tecnicamente válido até sua expiração curta.

### IAS-REQ-FUN-020 — Aplicar proteção contra tentativas abusivas

**Modalidade:** Obrigatório  
**Origem:** documento-base, seções 6.3 e 6.6

O IAS deverá aplicar controles contra força bruta e abuso de autenticação.

**Critérios de aceite:**

- tentativas são limitadas por política segura;
- eventos relevantes são auditáveis;
- algoritmo, dimensões, janelas e bloqueio seguem `IAS-REQ-DEC-021`.

### IAS-REQ-FUN-021 — Suportar política administrativa diferenciada

**Modalidade:** Condicional  
**Origem:** documento-base, seções 6.3, 22.2 e 23.4

Quando configurado, o IAS deverá aplicar política de autenticação e sessão diferenciada para contexto administrativo.

**Critérios de aceite:**

- a diferenciação é explícita e configurada;
- políticas administrativas não enfraquecem proteções gerais;
- persistência e durações administrativas seguem `IAS-REQ-DEC-015`.

### IAS-REQ-FUN-022 — Integrar autenticação adicional

**Modalidade:** Condicional — versão futura  
**Origem:** documento-base, seções 6.3 e 35; `IAS-PEND-014`

O produto admite autenticação adicional e provedores externos como evolução futura. Esses mecanismos não integram a V1 e exigirão decisão própria antes de sua inclusão.

---

## 8. Requisitos funcionais — sessões

### IAS-REQ-FUN-023 — Criar sessão persistente

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-005`

Após autenticação bem-sucedida, o IAS deverá criar sessão persistida, stateful, identificável e vinculada à conta.

**Critérios de aceite:**

- a sessão possui identidade distinta do access token;
- seu estado pode ser consultado e alterado pelo IAS;
- dados técnicos persistidos respeitam minimização.

### IAS-REQ-FUN-024 — Expirar por inatividade

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-005`

O IAS deverá encerrar a possibilidade de renovação quando a sessão ultrapassar o limite de inatividade configurado.

**Critérios de aceite:**

- o limite é finito;
- sua medição é determinística;
- o valor padrão segue `IAS-REQ-DEC-015`; renovação válida atualiza o último uso atomicamente.

### IAS-REQ-FUN-025 — Expirar por limite absoluto

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-005`

O IAS deverá encerrar a possibilidade de renovação quando a sessão atingir sua expiração absoluta, independentemente de atividade recente.

**Critérios de aceite:**

- o limite é finito;
- atividade não amplia indefinidamente a sessão;
- o valor padrão segue `IAS-REQ-DEC-015`.

### IAS-REQ-FUN-026 — Revogar sessão

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-005`

O IAS deverá permitir revogar uma sessão ativa e registrar o motivo aplicável.

**Critérios de aceite:**

- sessão revogada não pode renovar tokens;
- o evento é auditável;
- alcance e motivos definitivos serão detalhados posteriormente.

### IAS-REQ-FUN-027 — Listar sessões

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 6.4

O IAS deverá permitir listar sessões de uma conta dentro do contexto de autorização aplicável.

**Critérios de aceite:**

- na V1, o administrador pode identificar a sessão atual e as sessões da conta autorizada;
- dados técnicos expostos são mínimos;
- na V1, somente o administrador pode consultar sessões por conta; autogestão pelo usuário fica adiada.

### IAS-REQ-FUN-028 — Revogar outras sessões

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 6.4

O IAS deverá permitir revogar outras sessões de uma conta mediante autorização e controles de segurança aplicáveis.

**Critérios de aceite:**

- alvo e alcance são explícitos;
- a sessão alvo deixa de renovar tokens;
- a operação é auditável.

### IAS-REQ-FUN-029 — Limitar sessões simultâneas

**Modalidade:** Configurável  
**Origem:** documento-base, seção 6.4; `IAS-DEC-011`

O IAS deverá permitir configurar limite finito de sessões ativas simultâneas por conta ou contexto aplicável.

**Critérios de aceite:**

- novas sessões respeitam o limite configurado;
- ao atingir o limite, a sessão ativa mais antiga é revogada conforme `IAS-REQ-DEC-016`;
- política não permite sessões ilimitadas sem controle aprovado.

### IAS-REQ-FUN-030 — Revogar por evento de segurança

**Modalidade:** Obrigatório  
**Origem:** documento-base, seções 6.4 e 22.3

O IAS deverá poder revogar sessões em resposta a eventos de segurança definidos.

**Critérios de aceite:**

- o evento, o alcance e o motivo são auditáveis;
- novas renovações são bloqueadas;
- eventos e alcance da V1 seguem `IAS-REQ-DEC-016`.

---

## 9. Requisitos funcionais — tokens e renovação

### IAS-REQ-FUN-031 — Emitir access token assinado

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-006`

O IAS deverá emitir access tokens humanos assinados de curta duração: normal destinado à API consumidora e administrativo exclusivamente ao IAS, conforme IAS-REQ-FUN-064.

**Critérios de aceite:**

- token possui audiência e emissor verificáveis;
- token possui expiração curta;
- formato, algoritmo, duração e claims seguem `IAS-REQ-DEC-015` e `IAS-REQ-DEC-018`.

### IAS-REQ-FUN-032 — Restringir claims ao mínimo

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-003`, `IAS-DEC-006`

O access token deverá conter apenas claims necessários à identidade e ao acesso genérico.

**Critérios de aceite:**

- não contém senha, endereço, perfil completo, histórico ou dados de domínio;
- dados pessoais desnecessários não são incluídos;
- papéis e capacidades efetivas são incluídos conforme `IAS-REQ-DEC-013`.

### IAS-REQ-FUN-033 — Vincular token à sessão

**Modalidade:** Obrigatório  
**Origem:** documento-base, seções 13.1, 13.2 e 26

O access token deverá permitir identificar a sessão persistente que lhe deu origem.

**Critérios de aceite:**

- a API consumidora consegue obter o identificador da sessão a partir do token validado;
- o identificador não substitui a validação criptográfica;
- nome e formato do claim serão definidos no contrato.

### IAS-REQ-FUN-034 — Renovar silenciosamente

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-008`

O IAS deverá permitir renovar o access token sem solicitar novamente a senha enquanto a sessão permanecer válida e a conta continuar apta.

**Critérios de aceite:**

- sessão expirada ou revogada não renova;
- conta não apta não recebe novo token;
- renovação não estende o limite absoluto da sessão por inferência.

### IAS-REQ-FUN-035 — Vincular renovação à sessão

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-005`, `IAS-DEC-008`

O mecanismo de renovação deverá ser vinculado à sessão persistida, ser revogável e ser aceito somente pelo IAS.

**Critérios de aceite:**

- a API consumidora não recebe o segredo de renovação;
- revogar a sessão impede novas renovações;
- formato, armazenamento, rotação e detecção de reutilização seguem `IAS-REQ-DEC-017`.

### IAS-REQ-FUN-036 — Distribuir material público de validação

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-007`, documento-base, seção 27

O IAS deverá disponibilizar à aplicação consumidora material público suficiente para validar access tokens e acompanhar rotação de chaves.

**Critérios de aceite:**

- chaves privadas não são distribuídas;
- chaves são identificáveis durante transição;
- distribuição por JWKS e política de cache seguem `IAS-REQ-DEC-019`.

### IAS-REQ-FUN-037 — Manter transição de chaves

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 27

O IAS deverá suportar rotação de chaves sem invalidar indevidamente tokens emitidos por chave anterior ainda aceita durante a transição.

**Critérios de aceite:**

- chave ativa é identificável;
- chaves anteriores permanecem disponíveis durante a janela definida em `IAS-REQ-DEC-019`;
- comprometimento permite rotação emergencial e retirada auditada da chave.

---

## 10. Requisitos funcionais — autorização estrutural

### IAS-REQ-FUN-038 — Gerenciar papéis

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 6.5; `IAS-DEC-011`

O IAS deverá representar e gerenciar papéis configurados por instância.

**Critérios de aceite:**

- papéis pertencem exclusivamente à instância;
- nomes exemplificativos não são canônicos;
- ciclo de vida, atribuição e proteção administrativa seguem `IAS-REQ-DEC-012`.

### IAS-REQ-FUN-039 — Gerenciar capacidades

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 6.5; `IAS-DEC-011`

O IAS deverá representar e gerenciar capacidades configuradas por instância.

**Critérios de aceite:**

- capacidades pertencem exclusivamente à instância;
- capacidades representam autorização estrutural genérica;
- taxonomia e ciclo de vida seguem `IAS-REQ-DEC-012`.

### IAS-REQ-FUN-040 — Associar papéis e capacidades

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 6.5

O IAS deverá permitir associar capacidades a papéis.

**Critérios de aceite:**

- capacidades efetivas podem ser derivadas dos papéis ativos;
- alterações são auditáveis;
- efeito sobre tokens e sessões segue `IAS-REQ-DEC-013`.

### IAS-REQ-FUN-041 — Atribuir capacidade diretamente

**Modalidade:** Condicional — versão futura  
**Origem:** documento-base, seção 6.5

Quando permitido pela configuração aprovada, o IAS poderá atribuir capacidades diretamente a contas.

**Critérios de aceite:**

- atribuição direta é distinguível da capacidade herdada por papel;
- operação exige autorização administrativa adequada;
- atribuição direta fica desabilitada na V1.

### IAS-REQ-FUN-042 — Aplicar políticas genéricas

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-004`, documento-base, seção 6.5

O IAS deverá avaliar políticas e restrições genéricas de identidade e acesso que sejam aplicáveis à operação.

**Critérios de aceite:**

- política avaliada pertence à fronteira do IAS;
- resultado não substitui regra contextual da aplicação;
- a V1 aplica estados, limites de sessão, rate limiting e capacidades aprovados neste documento.

### IAS-REQ-FUN-043 — Fornecer informação estruturada de acesso

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 6.5

O IAS deverá fornecer à aplicação consumidora informações de identidade e autorização estrutural suficientes para que ela componha a decisão final.

**Critérios de aceite:**

- informação é autenticável e minimizada;
- não contém decisão de domínio;
- na V1, o transporte ocorre pelo access token conforme `IAS-REQ-DEC-013` e `IAS-REQ-DEC-018`.

---

## 11. Requisitos funcionais — introspecção e reautenticação

### IAS-REQ-FUN-044 — Introspectar operação crítica

**Modalidade:** Condicional — versão futura  
**Origem:** `IAS-DEC-009`

Quando a política da operação exigir estado atual, a aplicação consumidora deverá poder consultar o IAS para confirmar condições genéricas relevantes.

**Critérios de aceite:**

- a resposta permite confirmar ao menos sessão e conta conforme contrato futuro;
- chamada exige autenticação de serviço;
- indisponibilidade não resulta em autorização implícita.

### IAS-REQ-FUN-045 — Não exigir introspecção universal

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-007`, `IAS-DEC-009`

O IAS não deverá exigir introspecção remota em todas as requisições autenticadas da aplicação consumidora.

**Critério de aceite:** operações comuns podem ser autorizadas com validação local do token e regra de domínio.

### IAS-REQ-FUN-046 — Reautenticar operação sensível

**Modalidade:** Condicional — versão futura  
**Origem:** `IAS-DEC-010`

Quando uma operação for classificada como sensível, o IAS deverá permitir confirmação recente da identidade dentro da sessão existente.

**Critérios de aceite:**

- reautenticação válida não cria, por si só, uma sessão independente;
- falha não concede grant;
- o requisito pertence a versão futura; a V1 não expõe o fluxo.

### IAS-REQ-FUN-047 — Emitir grant de reautenticação

**Modalidade:** Condicional — versão futura  
**Origem:** `IAS-DEC-010`

Após reautenticação válida, o IAS deverá emitir grant curto, com escopo e vínculo com a sessão.

**Critérios de aceite:**

- o grant não substitui o access token;
- não amplia papéis ou capacidades;
- expira e é invalidado com a sessão;
- o requisito pertence a versão futura; a V1 não emite grant.

### IAS-REQ-FUN-048 — Classificar exigência da operação

**Modalidade:** Condicional — versão futura  
**Origem:** documento-base, seção 21; `IAS-PEND-020`, `IAS-PEND-032`

A V1 adota `local_validation` para a aplicação consumidora. `session_introspection` e `reauthenticated_session` somente serão formalizadas quando os módulos correspondentes entrarem no escopo.

---

## 12. Requisitos funcionais — segurança e auditoria

### IAS-REQ-FUN-049 — Aplicar rate limiting

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 6.6

O IAS deverá aplicar rate limiting aos fluxos sujeitos a abuso conforme política segura.

**Critérios de aceite:**

- endpoints protegidos e dimensões de contagem são explícitos;
- respostas não expõem informações sensíveis;
- valores e estratégia seguem `IAS-REQ-DEC-021`.

### IAS-REQ-FUN-050 — Proteger autenticação por cookie contra CSRF

**Modalidade:** Condicional  
**Origem:** documento-base, seções 6.6 e 13.3

Quando autenticação ou renovação utilizar cookie, o IAS deverá aplicar proteção contra CSRF adequada à topologia aprovada.

**Critérios de aceite:**

- requisições modificadoras não dependem apenas do envio automático do cookie;
- política de origem é aplicada conforme o contrato;
- o mecanismo da V1 segue `IAS-REQ-DEC-020`.

### IAS-REQ-FUN-051 — Validar origem

**Modalidade:** Condicional  
**Origem:** documento-base, seção 6.6

Quando aplicável à topologia e ao mecanismo de credenciais, o IAS deverá validar a origem das requisições e o referer nos casos formalmente definidos.

**Critérios de aceite:**

- origens permitidas são configuradas explicitamente;
- ausência ou divergência é tratada por política segura;
- as regras da V1 seguem `IAS-REQ-DEC-020`.

### IAS-REQ-FUN-052 — Proteger segredos e chaves privadas

**Modalidade:** Obrigatório  
**Origem:** documento-base, seções 6.6, 27 e 33

O IAS deverá proteger credenciais, segredos e chaves privadas contra exposição, registro indevido e distribuição a consumidores não autorizados.

**Critérios de aceite:**

- logs e eventos não contêm segredos;
- aplicações consumidoras recebem apenas material necessário;
- armazenamento e rotação serão detalhados no documento de segurança.

### IAS-REQ-FUN-053 — Registrar eventos de identidade e segurança

**Modalidade:** Obrigatório  
**Origem:** documento-base, seções 6.2 e 6.6

O IAS deverá registrar eventos relevantes de identidade, credencial, autenticação, sessão, autorização administrativa e segurança.

**Critérios de aceite:**

- evento identifica tipo, momento e contexto técnico mínimo;
- dados sensíveis são minimizados;
- catálogo mínimo, integridade e retenção seguem `IAS-REQ-DEC-027`.

### IAS-REQ-FUN-054 — Produzir alertas de segurança

**Modalidade:** Condicional  
**Origem:** documento-base, seção 6.6

O IAS deverá expor sinais que permitam gerar alertas para eventos de segurança definidos. Canais externos gerenciados pelo próprio IAS ficam fora da V1.

**Critérios de aceite:**

- condições de alerta são configuráveis dentro de limites seguros;
- alerta não contém credencial ou segredo;
- alertas externos ficam fora da V1; métricas e logs permitem configuração pela infraestrutura.

---

## 13. Requisitos funcionais — configuração e provisionamento

### IAS-REQ-FUN-055 — Configurar instância

**Modalidade:** Configurável  
**Origem:** `IAS-DEC-011`

Cada instância deverá permitir configurar papéis, capacidades, cadastro, políticas de sessão e demais opções aprovadas para o produto.

**Critérios de aceite:**

- configuração pertence exclusivamente à instância;
- configuração inválida é rejeitada;
- formato, fontes e precedência seguem `IAS-REQ-DEC-026`.

### IAS-REQ-FUN-056 — Impedir configuração insegura

**Modalidade:** Obrigatório  
**Origem:** `IAS-DEC-011`, documento-base, seção 33

O IAS não deverá permitir que configuração remova proteções mínimas obrigatórias ou viole decisões canônicas.

**Critérios de aceite:**

- limites mínimos são validados;
- falha de configuração impede ativação insegura;
- baselines de senha, token, cookie, algoritmo e isolamento não podem ser enfraquecidas por configuração.

### IAS-REQ-FUN-057 — Provisionar nova instância de modo previsível

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 30

O projeto deverá oferecer processo documentado e repetível para provisionar uma nova instância isolada.

**Critérios de aceite:**

- banco e migrations são preparados;
- segredos e chaves são configurados;
- políticas, papéis e capacidades iniciais são carregados;
- primeira conta administrativa é criada de forma segura;
- health checks e testes básicos são executáveis.

### IAS-REQ-FUN-058 — Verificar saúde da instância

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 30

O IAS deverá expor mecanismo de health check suficiente para validar prontidão operacional sem expor dados sensíveis.

**Critérios de aceite:**

- verificação distingue ao menos disponibilidade e prontidão conforme contrato futuro;
- não retorna segredos;
- prontidão verifica banco, migrations e material criptográfico necessário; disponibilidade verifica o processo HTTP.

---

## 14. Requisitos de integração e responsabilidades da aplicação consumidora

### IAS-REQ-INT-001 — Validar access token localmente

**Modalidade:** Consumidora  
**Origem:** `IAS-DEC-007`

A API consumidora deverá validar localmente access tokens nas operações comuns.

**Critérios de aceite:**

- valida assinatura, algoritmo permitido, emissor, audiência e expiração;
- rejeita token inválido;
- validações adicionais serão definidas no contrato especializado.

### IAS-REQ-INT-002 — Aplicar regra de domínio

**Modalidade:** Consumidora  
**Origem:** `IAS-DEC-002`, `IAS-DEC-004`

A aplicação consumidora deverá validar propriedade, vínculo, estado e demais regras contextuais necessárias à operação.

**Critério de aceite:** capacidade concedida pelo IAS não substitui a verificação contextual.

### IAS-REQ-INT-003 — Autenticar chamadas internas

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 28

O IAS deverá exigir autenticação própria de serviço para chamadas internas realizadas pela API consumidora.

**Critérios de aceite:**

- endpoint interno não é acessível apenas com identidade de usuário;
- mecanismo será único na primeira versão;
- o mecanismo segue `IAS-REQ-DEC-022`.

### IAS-REQ-INT-004 — Não entregar mecanismo de renovação à API consumidora

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 13.3; `IAS-DEC-008`

O mecanismo secreto de renovação deverá ser enviado somente ao IAS e não deverá ser recebido pelo servidor principal da aplicação.

**Critério de aceite:** contratos da API consumidora não aceitam nem propagam esse segredo.

### IAS-REQ-INT-005 — Manter vínculo lógico entre bancos

**Modalidade:** Obrigatório  
**Origem:** documento-base, seção 29; `IAS-DEC-003`

IAS e aplicação consumidora deverão correlacionar conta e perfil de domínio por identificador lógico, sem foreign key entre seus bancos independentes.

**Critérios de aceite:**

- a aplicação armazena referência ao identificador da conta quando necessário;
- o IAS não absorve o perfil para criar integridade física entre bancos;
- consistência e idempotência seguem `IAS-REQ-DEC-023`.

### IAS-REQ-INT-006 — Preservar direitos de domínio

**Modalidade:** Consumidora  
**Origem:** `IAS-DEC-012`

A aplicação consumidora deverá manter matrícula, assinatura, compra, propriedade e demais direitos de domínio independentemente da sessão e do access token.

**Critério de aceite:** expiração ou revogação da sessão não remove automaticamente o direito de negócio.

### IAS-REQ-INT-007 — Remover estado local após logout

**Modalidade:** Consumidora  
**Origem:** documento-base, seção 19

Após logout confirmado, o cliente deverá remover seu estado local relacionado à autenticação.

**Critério de aceite:** o cliente não continua apresentando o token removido como estado autenticado ativo.

---

## 15. Requisitos não funcionais

### IAS-REQ-NFR-001 — Segurança por padrão

O IAS deverá iniciar e operar com proteções mínimas habilitadas, sem depender de customização da aplicação para evitar configuração manifestamente insegura.

**Origem:** documento-base, seções 32 e 33.

### IAS-REQ-NFR-002 — Isolamento

Dados, segredos, chaves, sessões, configuração e operação de uma instância não deverão ser compartilhados com outra instância.

**Origem:** `IAS-DEC-001`.

### IAS-REQ-NFR-003 — Confidencialidade de credenciais

Credenciais, segredos e chaves privadas não deverão aparecer em logs, eventos, respostas públicas ou tokens destinados à aplicação consumidora.

**Origem:** documento-base, seções 6.6, 26, 27 e 33.

### IAS-REQ-NFR-004 — Minimização

Persistência, tokens, logs, auditoria e integrações deverão limitar dados ao necessário para sua finalidade documentada.

**Origem:** `IAS-DEC-003`.

### IAS-REQ-NFR-005 — Previsibilidade

Estados, políticas, erros, expiração e revogação deverão possuir comportamento explícito, determinístico e testável.

**Origem:** documento-base, seção 32.

### IAS-REQ-NFR-006 — Observabilidade

O IAS deverá produzir sinais operacionais e de segurança suficientes para diagnóstico, auditoria e alerta, sem expor dados sensíveis.

**Origem:** documento-base, seções 6.6 e 32.

### IAS-REQ-NFR-007 — Auditabilidade

Operações relevantes de identidade, credencial, sessão, autorização administrativa e segurança deverão ser rastreáveis de acordo com política futura de retenção.

**Origem:** documento-base, seções 6 e 32.

### IAS-REQ-NFR-008 — Testabilidade

Requisitos, estados, políticas e integrações deverão ser estruturados de forma verificável por testes automatizados e cenários de segurança.

**Origem:** documento-base, seção 32.

### IAS-REQ-NFR-009 — Versionamento

Produto, configuração, migrations e contratos deverão possuir estratégia de versionamento e compatibilidade, ainda a definir.

**Origem:** documento-base, seções 30, 32 e 35.

### IAS-REQ-NFR-010 — Implantação repetível

O provisionamento de uma instância deverá ser reproduzível, verificável e independente das demais instâncias.

**Origem:** `IAS-DEC-001`, documento-base, seção 30.

### IAS-REQ-NFR-011 — Resiliência da aplicação consumidora

Operações comuns autenticadas não deverão depender de chamada síncrona ao IAS, preservando validação local conforme `IAS-DEC-007`.

**Origem:** `IAS-DEC-007`, `IAS-DEC-009`.

### IAS-REQ-NFR-012 — Configurabilidade controlada

O IAS deverá permitir variação por instância sem admitir customizações que violem decisões canônicas ou proteções mínimas.

**Origem:** `IAS-DEC-011`.

### IAS-REQ-NFR-013 — Independência operacional

Cada instância deverá poder ser atualizada, operada, interrompida, recuperada e restaurada sem coordenação obrigatória com outras instâncias.

**Origem:** `IAS-DEC-001`.

### IAS-REQ-NFR-014 — Integração explícita

As comunicações entre navegador, cliente, IAS e API consumidora deverão utilizar contratos documentados e fronteiras autenticadas conforme sua natureza.

**Origem:** `IAS-DEC-002`, documento-base, seções 12, 17 a 21 e 28.

### IAS-REQ-NFR-015 — Compatibilidade evolutiva

Atualizações do IAS deverão seguir a política de compatibilidade e evolução de `IAS-REQ-DEC-030`.

**Origem:** documento-base, seções 5.2 e 35.

---

### IAS-REQ-NFR-016 — Desempenho e capacidade mensuráveis

Metas quantitativas de latência, throughput, volume, concorrência,
disponibilidade e recuperação seguirão `IAS-REQ-DEC-004` a
`IAS-REQ-DEC-006` e deverão ser demonstradas antes da prontidão para produção.

**Estado:** Aprovado

**Origem normativa:** `IAS-DEC-016` a `IAS-DEC-018`.

**Rastreabilidade:** `IAS-REQ-DEC-004` a `IAS-REQ-DEC-006`;
`IAS-PEND-004`, resolvida.

---

### IAS-REQ-NFR-017 — Privacidade e retenção mensuráveis

Prazos de retenção, anonimização e acesso a eventos seguirão
`IAS-REQ-DEC-027`; fluxos completos de exclusão serão aprofundados no
documento especializado antes da implementação correspondente.

**Estado:** Aprovado

**Origem normativa:** `IAS-DEC-039`.

**Rastreabilidade:** `IAS-REQ-DEC-027`; `IAS-PEND-048`, resolvida no nível
de baseline.

---

## 16. Requisitos explicitamente fora do IAS

Os itens seguintes são **Fora de escopo** para o IAS e permanecem sob responsabilidade da aplicação consumidora:

| ID | O IAS não deverá |
|---|---|
| `IAS-REQ-OOS-001` | decidir propriedade de recursos de domínio; |
| `IAS-REQ-OOS-002` | criar ou controlar matrículas; |
| `IAS-REQ-OOS-003` | controlar pagamentos ou assinaturas; |
| `IAS-REQ-OOS-004` | controlar pedidos ou reservas; |
| `IAS-REQ-OOS-005` | controlar disponibilidade profissional; |
| `IAS-REQ-OOS-006` | decidir direito contextual de acesso a conteúdo; |
| `IAS-REQ-OOS-007` | manter agenda, serviços, histórico operacional ou progresso; |
| `IAS-REQ-OOS-008` | tornar-se fonte de verdade de vínculos e estados do negócio; |
| `IAS-REQ-OOS-009` | usar sessão ou token como duração de direito de domínio; |
| `IAS-REQ-OOS-010` | armazenar perfil completo por conveniência de integração. |

**Origem:** `IAS-DEC-002`, `IAS-DEC-003`, `IAS-DEC-004`, `IAS-DEC-012`.

---

## 17. Resolução do catálogo de pendências

As 36 pendências da versão `0.1.0` foram resolvidas por decisão aprovada ou adiadas explicitamente para versão futura. Um item marcado como **Adiado** está resolvido quanto ao escopo da V1, mas seu projeto interno ainda dependerá de decisão antes da versão em que for incluído.

| ID | Situação para a V1 | Resolução |
|---|---|---|
| `IAS-REQ-PEND-001` | Resolvido | `IAS-REQ-DEC-001` — mínimo técnico. |
| `IAS-REQ-PEND-002` | Resolvido | `IAS-REQ-DEC-002` — quatro atores e casos de uso delimitados. |
| `IAS-REQ-PEND-003` | Resolvido | `IAS-REQ-DEC-003` — sem `remember_me`. |
| `IAS-REQ-PEND-004` | Resolvido | `IAS-REQ-DEC-004` a `IAS-REQ-DEC-006`. |
| `IAS-REQ-PEND-005` | Resolvido | `IAS-REQ-DEC-007` — e-mail normalizado. |
| `IAS-REQ-PEND-006` | Resolvido | `IAS-REQ-DEC-007` — dados mínimos definidos. |
| `IAS-REQ-PEND-007` | Resolvido | `IAS-REQ-DEC-008` — dimensões separadas; V1 administrativa. |
| `IAS-REQ-PEND-008` | Adiado | `IAS-REQ-DEC-011` preserva o estado; fluxo futuro. |
| `IAS-REQ-PEND-009` | Resolvido | `IAS-REQ-DEC-009` — política e Argon2id. |
| `IAS-REQ-PEND-010` | Adiado | `IAS-REQ-DEC-010` — recuperação fora da V1. |
| `IAS-REQ-PEND-011` | Adiado | `IAS-REQ-DEC-010` — MFA e provedores fora da V1. |
| `IAS-REQ-PEND-012` | Resolvido | `IAS-REQ-DEC-011` — dimensões e valores baseline. |
| `IAS-REQ-PEND-013` | Resolvido | `verification_status` é o nome canônico. |
| `IAS-REQ-PEND-014` | Resolvido | `IAS-REQ-DEC-012` — papéis e capacidades. |
| `IAS-REQ-PEND-015` | Resolvido | `IAS-REQ-DEC-013` — papéis e capacidades efetivas no token. |
| `IAS-REQ-PEND-016` | Resolvido | `IAS-REQ-DEC-013` — nova versão, renovação atualizada e janela máxima do token. |
| `IAS-REQ-PEND-017` | Adiado parcialmente | `IAS-REQ-DEC-014` — validação local na V1; categorias futuras não expostas. |
| `IAS-REQ-PEND-018` | Resolvido | `IAS-REQ-DEC-015` — durações baseline. |
| `IAS-REQ-PEND-019` | Resolvido | `IAS-REQ-DEC-016` — limites e eventos. |
| `IAS-REQ-PEND-020` | Resolvido | `IAS-REQ-DEC-017` — rotação, replay e concorrência. |
| `IAS-REQ-PEND-021` | Resolvido | `IAS-REQ-DEC-020` — cookie, CORS, CSRF e origem. |
| `IAS-REQ-PEND-022` | Resolvido | `IAS-REQ-DEC-018` — JWT ES256 e claims. |
| `IAS-REQ-PEND-023` | Resolvido | `IAS-REQ-DEC-019` — isolamento, JWKS e rotação. |
| `IAS-REQ-PEND-024` | Adiado | Introspecção fora da V1. |
| `IAS-REQ-PEND-025` | Adiado | Reautenticação fora da V1. |
| `IAS-REQ-PEND-026` | Resolvido | `IAS-REQ-DEC-021` — limites baseline e bloqueio. |
| `IAS-REQ-PEND-027` | Resolvido | `IAS-REQ-DEC-020` — topologia same-site. |
| `IAS-REQ-PEND-028` | Resolvido | `IAS-REQ-DEC-022` — credencial e token de serviço. |
| `IAS-REQ-PEND-029` | Resolvido | `IAS-REQ-DEC-023` — correlação e upsert idempotente. |
| `IAS-REQ-PEND-030` | Adiado | Eventos externos, outbox e reconciliação automatizada fora da V1. |
| `IAS-REQ-PEND-031` | Resolvido | `IAS-REQ-DEC-024` — Go, `net/http` e PostgreSQL. |
| `IAS-REQ-PEND-032` | Resolvido | `IAS-REQ-DEC-025` — REST, OpenAPI e versionamento. |
| `IAS-REQ-PEND-033` | Resolvido | `IAS-REQ-DEC-026` — configuração, migrations, bootstrap e container. |
| `IAS-REQ-PEND-034` | Resolvido | `IAS-REQ-DEC-027` e `IAS-REQ-DEC-028`. |
| `IAS-REQ-PEND-035` | Resolvido | `IAS-REQ-DEC-029` — estratégia multicamada. |
| `IAS-REQ-PEND-036` | Resolvido | `IAS-REQ-DEC-030` — compatibilidade e evolução. |

Não permanecem lacunas bloqueantes no nível de requisitos. Os detalhes encaminhados aos documentos especializados não poderão contrariar estas decisões após sua aprovação.

---

## 18. Capacidades futuras ainda não especificadas

Os itens seguintes pertencem à visão do produto, mas não integram a V1 e não possuem contrato implementável neste documento:

- cadastro público;
- convites e aprovação administrativa de cadastro;
- verificação de e-mail e de outros identificadores;
- recuperação de acesso e redefinição sem sessão autenticada;
- senha temporária e troca obrigatória;
- MFA, autenticação sem senha e provedores externos;
- autogestão de múltiplas sessões pelo usuário;
- introspecção para operações críticas;
- reautenticação e grants por escopo;
- atribuição direta de capacidades a contas;
- eventos externos, outbox e reconciliação automatizada;
- alertas externos e seus canais;
- SDK, CLI dedicada, middleware e painel administrativo;
- implantação web cross-site;
- escala e disponibilidade superiores às metas validadas da V1.

Os modelos da V1 deverão preservar a possibilidade de evolução, mas não poderão expor implementações parciais desses recursos. Antes de incluir qualquer item, será necessário aprovar requisitos, ameaças, estados, contratos, testes e compatibilidade aplicáveis.

---

## 19. Matriz de rastreabilidade

| Grupo | Decisões principais | Documento especializado de destino |
|---|---|---|
| Premissas e fronteiras | `IAS-DEC-001` a `IAS-DEC-004`, `IAS-DEC-012` | `06-arquitetura-e-integracoes.md` |
| Identidade e contas | `IAS-DEC-002`, `IAS-DEC-003`, `IAS-DEC-011` | `03-entidades-e-relacionamentos.md` |
| Credenciais e autenticação | `IAS-DEC-003`, `IAS-DEC-005`, `IAS-DEC-008` | `09-seguranca-e-ameacas.md` |
| Sessões e tokens | `IAS-DEC-005` a `IAS-DEC-010` | `10-sessoes-tokens-e-reauth.md` |
| Autorização | `IAS-DEC-004`, `IAS-DEC-010`, `IAS-DEC-011`, `IAS-DEC-024` a `IAS-DEC-026`, `IAS-DEC-043` a `IAS-DEC-052` | `05-modelo-de-autorizacao.md` |
| Integração e consistência | `IAS-DEC-001` a `IAS-DEC-004`, `IAS-DEC-007` a `IAS-DEC-009` | `06-arquitetura-e-integracoes.md` |
| Persistência | `IAS-DEC-001`, `IAS-DEC-003`, `IAS-DEC-005` | `07-esquema-do-banco.md` |
| Contratos | Todas conforme endpoint | `08-contratos-da-api.md` |
| Segurança | Todas conforme ameaça | `09-seguranca-e-ameacas.md` |
| Provisionamento | `IAS-DEC-001`, `IAS-DEC-011` | `11-provisionamento-e-configuracao.md` |
| Auditoria e retenção | `IAS-DEC-001` a `IAS-DEC-003` | `12-observabilidade-auditoria-e-retencao.md` |
| Testes | Todos os requisitos aprovados | `13-testes-e-validacao.md` |

---

## 20. Validação exigida nos documentos posteriores

Cada documento especializado deverá:

1. citar os requisitos que detalha;
2. preservar decisões canônicas e modalidades;
3. detalhar as decisões aprovadas pertencentes ao seu escopo sem alterar seu sentido;
4. registrar novas decisões canônicas quando alterar comportamento, arquitetura ou segurança;
5. definir cenários positivos, negativos e de abuso aplicáveis;
6. manter a fronteira entre IAS e aplicação consumidora;
7. não substituir baselines aprovadas por preferências técnicas;
8. indicar novas lacunas descobertas e interromper o módulo quando forem bloqueantes.

---

## 20.1 Referências técnicas externas

As referências externas não possuem precedência sobre as decisões canônicas. Elas fundamentam as baselines aprovadas e deverão ser revisitadas na revisão de segurança anterior à implementação:

- NIST SP 800-63B-4 — requisitos atuais para senhas, blocklist, comprimento, Unicode e ausência de composição ou troca periódica arbitrária: <https://pages.nist.gov/800-63-4/sp800-63b.html>;
- OWASP Password Storage Cheat Sheet — Argon2id, parâmetros mínimos, salt, pepper e evolução de work factor: <https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html>;
- RFC 7517 — JSON Web Key (JWK) e JWKS: <https://www.rfc-editor.org/rfc/rfc7517.html>;
- RFC 8725 — práticas atuais de segurança para JWT: <https://www.rfc-editor.org/rfc/rfc8725.html>;
- RFC 9457 — Problem Details para APIs HTTP: <https://www.rfc-editor.org/rfc/rfc9457.html>;
- RFC 9700 — proteção e rotação de refresh tokens: <https://www.rfc-editor.org/rfc/rfc9700.html>.

---

## 21. Critérios de manutenção da validade deste documento

Este documento permanece apto a exercer precedência sobre o documento-base enquanto:

- todos os requisitos obrigatórios possuírem origem rastreável;
- requisitos condicionais declararem sua condição;
- responsabilidades da aplicação consumidora estiverem separadas;
- itens fora de escopo estiverem explícitos;
- exemplos não tiverem sido promovidos a requisitos;
- as 36 pendências originais estiverem resolvidas ou explicitamente adiadas;
- não houver contradição com `00-decisoes-canônicas.md`;
- revisões semânticas continuarem sujeitas à aprovação expressa do responsável pelo projeto.

---

## 22. Gate histórico de continuidade

No fluxo original de elaboração, o próximo documento previsto era:

```text
02-casos-de-uso-e-atores.md
```

O gate foi satisfeito em 2026-09-09 mediante:

1. revisar os requisitos consolidados;
2. corrigir divergências ou omissões;
3. aprovar as modalidades e fronteiras registradas;
4. alteração do status deste documento para “aprovado”.

Esse gate histórico foi cumprido. A aprovação deste documento confirmou as resoluções da seção 17 no nível de requisitos e liberou, à época, o início de `02-casos-de-uso-e-atores.md`. Os documentos especializados deverão aprofundá-las; qualquer necessidade de mudança deverá retornar ao processo de decisão canônica antes de orientar implementação.

## 23. Requisitos adicionais da rodada de autorização

Estes requisitos estão aprovados pelas respostas expressas Q1–Q45, Q80/Q81 e pela promoção normativa de 00, versão 4.0.1. São independentes quando introduzem obrigação própria; não renumeram requisitos anteriores. R, C, E, A e D têm as definições de IAS-DEC-044. Critérios abaixo são documentais e deverão originar testes no documento 13.

### IAS-REQ-FUN-059 — Catálogo administrativo protegido

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-043; Q1/2/7, Q22–30.

**Requisito e critérios de aceite:** Exigir uma das 21 capacidades exatas de IAS-DEC-043 por operação; namespace reservado ao produto, sem criação, edição, desativação ou exclusão local das definições administrativas. Criar capacidade da aplicação não a concede. Sem bypass por nome de papel.

### IAS-REQ-FUN-060 — Delegação e criação composta

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-045, IAS-DEC-047; Q3/13/24/26/30/41/42, Q81.

**Requisito e critérios de aceite:** Atribuição de papel exige todas as capacidades ativas do papel, inclusive já possuídas pelo alvo; associação exige posse da capacidade. Remover capacidade ativa de papel ativo exige possuí-la, mesmo sem titulares. Remover papel ativo exige capacidades efetivamente perdidas. Desativar papel exige todas as suas capacidades ativas. Criar conta com papéis exige atribuição adicional; criar papel com capacidades exige associação adicional. Exceções inativas seguem FUN-072. Rejeitar integralmente se alguma guarda falhar.

### IAS-REQ-FUN-061 — Autoridade sobre contas e efeitos indiretos

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-045; Q4/14–16/40.

**Requisito e critérios de aceite:** Modificações sobre conta, credencial e sessões exigem A(alvo) contido em A(solicitante), além da capacidade específica. Substituir senha exige E(alvo) contido em E(solicitante), incluindo capacidades da aplicação. Mudanças indiretas verificam todas as contas cujo R/E mudar. Autoadministração segue as mesmas regras. Consultas não exigem comparação de privilégios.

### IAS-REQ-FUN-062 — Preservar administrador completo

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-046 e IAS-DEC-061; Q5/6 e Q71.

**Requisito e critérios de aceite:** Operações ordinárias preservam conta habilitada com credencial corrente ativa, estados fixos válidos e catálogo administrativo completo. Avaliar efeitos concorrentes e indiretos; sessão aberta e bloqueio temporário não são condições dessa preservação. Comprometimento confirmado e contenção obrigatória prevalecem. A recuperação posterior é exclusivamente o procedimento emergencial de `IAS-DEC-061` e não relaxa o invariante das operações ordinárias.

### IAS-REQ-FUN-077 — Recuperar autoridade administrativa emergencialmente

**Modalidade:** Obrigatório — V1  
**Origem:** `IAS-DEC-061`; Q71; rodada preparatória de 11, Q06 e Q14–Q17.

**Requisito e critérios de aceite:** O IAS deverá oferecer procedimento operacional emergencial, fora da API administrativa normal e no mesmo artefato executável, utilizável somente quando não existir caminho administrativo ordinário, legítimo e efetivamente utilizável capaz de restabelecer o controle necessário da instância. A mera conveniência ou preferência operacional não satisfaz a precondição.

A modalidade preferencial recupera conta administrativa existente somente se seu `account_status` já for apto e a recuperação não exigir transição proibida. O recovery não executa `Account.disabled → active`. Quando a modalidade preferencial for impossível ou insegura, poderá criar nova conta administrativa de recuperação sob precondições mais restritivas, sem criar categoria permanente de superusuário e sem conceder capacidades arbitrárias da aplicação.

Credencial comprometida, revogada, substituída ou não confiável não poderá ser reativada ou reutilizada. A recuperação de conta existente deverá estabelecer novo material seguro. Recovery confirmado deverá revogar as sessões administrativas existentes e invalidar ou substituir material administrativo que não possa permanecer confiável. Sessões normais serão preservadas salvo efeito obrigatório de outra regra vigente. `authorization_version` será alterada somente quando R ou E efetivamente mudar.

A operação deverá exigir acesso operacional privilegiado, configuração ou manifesto explícito e revisável, segredo por mecanismo seguro quando aplicável, validação do estado autoritativo atual, auditoria obrigatória e efetivação coordenada sem sucesso parcial. Mudança concorrente que invalide as precondições deverá impedir a confirmação. O procedimento deverá falhar fechado quando não puder comprovar precondições ou efeitos obrigatórios.

Recovery não poderá substituir bootstrap, primeira concessão operacional, administração ordinária, regras de domínio ou reativação de segredo anterior. Semântica operacional, repetição, locks, comportamento de falha e comandos ficam em 11; catálogo/schema de eventos e retenção em 12; validação executável em 13.


### IAS-REQ-FUN-063 — Separar contextos autenticados

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-044; Q9/17/20.

**Requisito e critérios de aceite:** Contexto explícito no login; normal admite conta apta sem capacidades, administrativo exige ao menos uma capacidade administrativa. Sessão normal não administra; novo login cria sessão administrativa distinta, sem converter categoria, respeitando teto total e subteto.

### IAS-REQ-FUN-064 — Projetar tokens por destinatário

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-044; Q10–12.

**Requisito e critérios de aceite:** Token humano normal destina-se à API consumidora com D(u); administrativo exclusivamente ao IAS com A(u). Somente papéis ativos que contribuam entram na projeção; listas deduplicadas e ordenadas; papéis mistos permitidos. Audiência/tipo contratuais ficam em 08, sem alterar baselines criptográficas/temporais ou criar introspecção.

### IAS-REQ-FUN-065 — Versionar autorização e revogar por perda

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-044; Q8/18/19, Q81.

**Requisito e critérios de aceite:** Mudança de R ou E gera nova authorization_version. Descrição, repetição sem mudança e vínculos sem efeito em R/E não incrementam. Perda de qualquer capacidade administrativa efetiva revoga todas as sessões administrativas/famílias, inclusive autora; sobreposição preservada não é perda. Concessões não reativam sessões e JWT local conserva sua janela aprovada.

### IAS-REQ-FUN-066 — Editar descrições com autoridade definida

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-047; Q43/Q80.

**Requisito e critérios de aceite:** Exigir `ias.roles.update_description` e todas as capacidades ativas associadas ao papel ativo ou inativo. Papel sem capacidades ativas associadas não exige comparação adicional. Capacidade ativa da aplicação exige `ias.capabilities.update_description` e posse da própria capacidade; inativa exige permissão da operação e guardas gerais, sem posse impossível. Não comparar titulares por descrição. Auditar sem alterar identificadores, vínculos, estado, versão ou sessões. Descrições do catálogo reservado `ias.` não são editáveis localmente.

### IAS-REQ-FUN-067 — Consultar catálogos e autorização

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-048; Q16/35/39/44.

**Requisito e critérios de aceite:** ias.roles.read consulta/lista papéis e capacidades associadas, sem titulares; ias.capabilities.read consulta/lista definições, inclusive administrativas. ias.accounts.read consulta identidade e autorização de conta individual; não pesquisa/lista contas. ias.sessions.read mantém consulta por conta. Paginação por cursor conforme baseline; estados distinguíveis. Capacidade antes de procurar/revelar alvo; leitura autorizada somente após auditoria durável.

### IAS-REQ-FUN-068 — Realizar concessão operacional explícita

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-051; Q27/28.

**Requisito e critérios de aceite:** Primeira concessão sem delegador apto ocorre fora da API por procedimento explícito do mesmo executável, configuração revisada, identificação de papéis/beneficiários, validação e auditoria. Não é efeito automático de repetir bootstrap. Procedimento físico permanece Q70.

### IAS-REQ-FUN-069 — Coordenar auditoria e contenção

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-050 e IAS-DEC-060; Q37–39 e Q74.

**Requisito e critérios de aceite:** Escrita ordinária só confirma com evento durável; consulta auditável só entrega após preservá-lo. Falha de coletor externo não impede sucesso se evento está durável no IAS. Quando o caminho normal de auditoria falhar mas a contenção ainda puder ser persistida, revogação/efeito de segurança e evidência mínima de contingência no próprio PostgreSQL serão confirmados na mesma transação. Se PostgreSQL não puder confirmar escrita, não alegar revogação concluída nem evidência recuperável; operações dependentes falham fechadas e readiness fica negativa. A fronteira interna permanece `IAS-DEC-054`/`IAS-REQ-FUN-076`; schema em 07 e reconciliação/operação em 12.

### IAS-REQ-FUN-070 — Efetivar alterações sob autoridade atual

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-049; Q32/33.

**Requisito e critérios de aceite:** Coordenar guardas, último administrador, versões, revogações e auditoria; concluir efeitos antes de sucesso. Revogação de autoridade anterior à efetivação impede confirmação com poderes antigos. Não basta segunda consulta isolada; operação já efetivada não é anulada retroativamente. Não fixa transação SQL.

### IAS-REQ-FUN-071 — Rejeitar autorização não representável

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-052; Q31.

**Requisito e critérios de aceite:** Validar tokens resultantes de todas as contas/contextos afetados; exceder limite rejeita alteração inteira. Sem truncamento; revalidar na emissão. Provisionamento/atualização respeitam integridade. Conforme `IAS-DEC-052`, sincronizada por 08-R6: Na V1, todo access token JWT, humano ou de serviço, deve ter serialização compacta JWS final de no máximo **4096 bytes ASCII**: `base64url(header).base64url(payload).base64url(signature)`. A medição inclui header, claims, os dois separadores, assinatura e codificação compacta final; exclui `Bearer `, o nome do header `Authorization`, CRLF e demais headers HTTP. Antes do commit de qualquer alteração de autorização que possa exceder esse orçamento, calcular a representação final pertinente de todos os tokens afetados e rejeitar integralmente se `len(compact_jws) > 4096`. Nunca truncar papéis, capacidades ou claims obrigatórios. Revalidar também na emissão. Limites de headers de proxy/server pertencem a `11`; `13` valida executavelmente o valor, não o escolhe.

### IAS-REQ-FUN-072 — Remover vínculos inativos sem reativação

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-047; Q81.

**Requisito e critérios de aceite:** Papel inativo de conta: ias.account_roles.remove, guardas gerais e autoridade sobre alvo, sem exigir capacidades do papel. Capacidade inativa de papel ou capacidade ativa de papel inativo: `ias.role_capabilities.remove` e guardas aplicáveis, sem exigir posse da capacidade retirada. A remoção de capacidade ativa de papel inativo constitui exceção expressa à regra geral de `IAS-DEC-045`; para papel ativo, essa regra permanece vigente. Sem novas associações envolvendo elementos inativos, reativação ou exclusão de definições; sem incremento de `authorization_version` quando o conjunto de papéis ativos e capacidades efetivas permanecer inalterado; auditar sem revogação por perda de privilégio inexistente.

### IAS-REQ-FUN-073 — Validar identificadores e ciclo do catálogo

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-043; Q36/45.

**Requisito e critérios de aceite:** Papéis ASCII minúsculos com números/underscore, início por letra, 1–64 caracteres; capacidades com segmentos equivalentes separados por ponto, até 128 no total. Primeiro segmento ias reservado. Valores inválidos rejeitados sem normalização; nomes/chaves imutáveis e únicos inclusive inativos. Descrições Unicode. Sem exclusão física administrativa nem reativação na V1.

### IAS-REQ-FUN-074 — Atualizar catálogo sem concessão silenciosa

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-051; Q21.

**Requisito e critérios de aceite:** Novas capacidades administrativas exigem atribuição explícita e administrador completo antes de liberar tráfego atualizado. Não conceder automaticamente ao papel inicial. Validar representação; preservar compatibilidade, com procedimento técnico e rollback em Q70/79.

### IAS-REQ-FUN-075 — Autorizar recuperação de resultado idempotente

**Modalidade:** Obrigatório — V1  
**Origem:** IAS-DEC-049 e IAS-DEC-059; Q34 e Q64.

**Requisito e critérios de aceite:** Exigir sessão/identidade e autorização atuais para acesso ao resultado, com vínculo ao solicitante e operação. Registro durável com identificador interno UUIDv7, sem prejuízo do escopo único solicitante + operação + chave durante a validade, fingerprint seguro, estado de processamento, resultado ou referência minimizada e instantes de criação, conclusão e expiração; TTL padrão de 24 horas. Reserva/conclusão concorrentes coordenadas com os efeitos obrigatórios impedem duplicação. Não repetir efeitos, reconstruir condição anterior consumida ou aceitar chave como autorização. Autorrevogação impede recuperação pela sessão encerrada. Não persistir segredos, tokens/cookies completos ou corpo HTTP completo indiscriminado. Contrato público em 08, segurança do fingerprint em 09 e schema em 07.

## 24. Sincronização e continuidade

**Continuidade atual:** Q46 encerrada por 10-Q01, incorporada em IAS-REQ-FUN-015; TTL/10-Q02 preservado em IAS-REQ-DEC-015/022. Pacote final 01–10 sujeito ao gate coordenado de `10` §14.4. O relato abaixo preserva os marcos anteriores; não declara o estado atual de 07 nem aprova esta versão.

### Registro histórico pré-07

A versão 2.0.0 sincronizou `IAS-DEC-043`–`IAS-DEC-052`; 2.1.0 sincronizou `IAS-DEC-053`–`IAS-DEC-055`; 2.1.1–2.1.3 trataram remissões e continuidade. A versão 2.2.0 sincronizou `IAS-DEC-056`–`IAS-DEC-060`; esta correção 2.2.1 explicita o identificador interno de Q64. Q52 está resolvida na parcela transacional (entrega/recovery HTTP em 08/10); Q60 e Q61 estão resolvidas; Q64 está resolvida para persistência, concorrência e TTL (contrato em 08 e fingerprint em 09); Q74 está resolvida para mecanismo durável (schema em 07 e operação em 12). As outras questões de Q46–Q79 não deliberadas preservam seus encaminhamentos; Q71 foi posteriormente resolvida por `IAS-DEC-061` e `IAS-REQ-FUN-077`; rotas, schema físico completo, escopos de serviço e efeito de `credential_status = disabled` sobre sessões não são inferidos. 00–06 mantêm seus marcos de aprovação, inclusive 06 v1.0.0; o gate histórico de elaboração documental de 07 agora aguarda revisão humana desta sincronização e autorização posterior. Os 107 requisitos formais permanecem; nenhum requisito novo foi criado. Implementação não autorizada; schema físico ainda não aprovado.

## 25. Requisitos arquiteturais sincronizados para o documento 06

### IAS-REQ-NFR-018 — Compartilhar estado crítico entre réplicas

**Modalidade:** Obrigatório — V1  
**Origem:** `IAS-DEC-053` e `IAS-DEC-057`; Q59 e Q61.

Uma instância poderá executar uma ou múltiplas réplicas substituíveis do IAS. PostgreSQL será o único mecanismo obrigatório de estado compartilhado. Sessão, renovação, autorização atual, idempotência com efeito observável, auditoria obrigatória, rate limiting, falhas consecutivas, bloqueios temporários e estado CSRF compartilhável não dependerão exclusivamente da memória de um processo. Perder ou reiniciar uma réplica não poderá apagar nem reverter esses estados.

**Critérios de aceite:** não existe afinidade de sessão como requisito de correção; memória local contém apenas estado reconstruível ou não autoritativo; Redis, fila ou cache distribuído não são dependências obrigatórias. A baseline física aprovada é UUIDv7 gerado pela aplicação em `uuid`, `timestamptz` tratado como UTC e constraints relacionais explícitas; a representação concreta será definida em 07.

### IAS-REQ-FUN-076 — Efetivar efeitos internos em transação local única

**Modalidade:** Obrigatório — V1  
**Origem:** `IAS-DEC-054`, `IAS-DEC-058`, `IAS-DEC-059` e `IAS-DEC-060`; Q62, Q52, Q64 e Q74.

Cada operação coordenará em uma única transação PostgreSQL todos os efeitos internos obrigatórios aplicáveis, incluindo autoridade atual, alvos, último administrador, versões, revogações, sessão e renovação, limites simultâneos, idempotência e auditoria. Falha de qualquer efeito impede sucesso e confirmação parcial.

**Critérios de aceite:** segunda leitura isolada não é garantia concorrente; não existe transação distribuída com a aplicação consumidora, observabilidade ou segredos; falha de coletor externo não impede sucesso após evento durável no IAS. Alteração própria de senha que preserve a sessão autora coordena verificador, sessão/família, consumo do membro corrente, sucessor único, revogações e auditoria; idempotência e contenção contingencial seguem a mesma fronteira quando aplicáveis. SQL, isolamento e bloqueios concretos permanecem em 07/10.

### IAS-REQ-FUN-077 — Falhar de modo fechado na proteção contra abuso

**Modalidade:** Obrigatório — V1  
**Origem:** `IAS-DEC-055`; Q67.

Rate limiting, falhas consecutivas e bloqueios temporários usarão estado PostgreSQL compartilhado. Se o controle obrigatório não puder ser avaliado ou persistido, login, renovação e operações administrativas dependentes serão rejeitados, e a prontidão será negativa.

**Critérios de aceite:** nenhuma réplica substitui o estado compartilhado por contador autoritativo local; liveness não é confundida com readiness; tokens já emitidos continuam sujeitos à validação local e validade temporal; IP encaminhado somente é confiado dentro de fronteira de proxy explicitamente configurada; mecanismos detalhados permanecem em 09/11.
