# Identity and Access Server — IAS

## Decisões canônicas

**Status do documento:** aprovado  
**Versão:** 4.4.0  
**Data de aprovação:** 2026-09-09  
**Data da revisão normativa:** 2026-09-26  
**Fonte de origem:** `IAS-arquitetura-proposta.md`  
**Escopo:** formalizar as decisões arquiteturais e de produto aprovadas, delimitar a V1 e manter o estado vigente das decisões adiadas ou parcialmente resolvidas

**Revisão editorial pós-aprovação do 05:** 2026-09-21 — continuidade, gate e rastreabilidade atualizados; versão documental e conteúdo técnico preservados.

### Histórico de versões

| Versão | Data | Síntese |
|---|---|---|
| `4.4.0` | 2026-09-26 | Promoção normativa expressamente autorizada da resolução de Q71 em `IAS-DEC-061`: recuperação administrativa emergencial como último recurso, duas modalidades conservadoras, proibição de `disabled → active`, contenção administrativa global e separação de bootstrap/administração/concessão. Sem autorização de implementação. |
| `4.3.0` | 2026-09-23 | 08-R6 pós-revisão independente: promoção normativa expressamente aprovada pelo responsável de 4096 bytes e método de medição em IAS-DEC-052; não constitui aprovação de implementação nem aprovação de 08. |
| `4.2.1` | 2026-09-22 | Correção normativa de completude em `IAS-DEC-059`: identificador interno aprovado em Q64 explicitado; decisões e gate preservados. |
| `4.2.0` | 2026-09-22 | Promoção normativa expressamente aprovada de Q60, Q61, Q52, Q64 e Q74 em `IAS-DEC-056` a `IAS-DEC-060`; sincronização das pendências e suspensão do gate de 07 até revisão humana. |
| `4.1.2` | 2026-09-22 | Sincronização exclusivamente editorial da aprovação expressa de 06 v1.0.0 e da liberação do gate somente para elaboração documental de 07; 55 decisões preservadas. |
| `4.1.1` | 2026-09-22 | Correção de remissões históricas de Q62 e Q46–Q79 após promoção de `IAS-DEC-053` a `IAS-DEC-055`; decisões preservadas. |
| `4.1.0` | 2026-09-22 | Promoção expressamente autorizada de Q59, Q62 e Q67 em `IAS-DEC-053` a `IAS-DEC-055`; definição da topologia compartilhada, fronteira de consistência e falha fechada dos controles de abuso. |
| `4.0.1` | 2026-09-21 | Correção editorial de numeração, precisão de Q81 e atualização da leitura dos critérios/gates; conteúdo normativo de `4.0.0` preservado. |
| `4.0.0` | 2026-09-21 | Promoção expressamente autorizada de Q1–Q45, Q80/Q81 em IAS-DEC-043 a 052; alterações semânticas rastreadas; aprovação de 05 ainda pendente. |
| `3.0.0` | 2026-09-20 | Revisão normativa aprovada de `IAS-DEC-028`: cinco sessões ativas no total por conta, com subteto de duas administrativas; esclarecimento da admissão e revogação aplicáveis. |
| `2.0.0` | 2026-09-09 | Incorporação das decisões aprovadas na consolidação dos requisitos e resolução do catálogo inicial de pendências da V1. |

---

## 1. Finalidade

Este documento registra as decisões canônicas do Identity and Access Server — IAS.

Este documento é a fonte de maior precedência do projeto para decisões de produto, arquitetura, segurança e integração. Documentos especializados deverão detalhar estas decisões sem contradizê-las ou substituí-las silenciosamente.

Este documento não substitui contratos completos, esquemas físicos ou procedimentos operacionais dos documentos especializados. Ele registra as decisões aprovadas que esses documentos deverão detalhar sem alteração de sentido.

---

## 2. Estado de aprovação

As decisões `IAS-DEC-001` a `IAS-DEC-012` foram extraídas sem alteração semântica do documento-base. Na versão `2.0.0`, as decisões `IAS-DEC-013` a `IAS-DEC-042` promoveram, sem alteração semântica à época, as deliberações `IAS-REQ-DEC-001` a `IAS-REQ-DEC-030` aprovadas em `01-requisitos-consolidados.md`. A versão `3.0.0` revisou posteriormente `IAS-DEC-028` por deliberação expressa do responsável pelo projeto; `IAS-REQ-DEC-016` foi sincronizada na versão `1.1.0` dos requisitos.

A versão `4.0.0` incorpora 47 respostas expressamente aprovadas e sua promoção normativa autorizada. Preserva-se o marco original de aprovação. O documento 05 recebeu posteriormente aprovação própria, na versão `1.0.0`, em 2026-09-21.

A versão `4.1.0` incorporou as respostas expressamente aprovadas para Q59, Q62 e a parcela arquitetural de Q67 e promoveu `IAS-DEC-053` a `IAS-DEC-055`. A promoção definiu o estado compartilhado da V1, a fronteira interna de consistência e o comportamento fechado dos controles distribuídos de abuso. As versões `4.1.1` e `4.1.2` são editoriais; esta última registra a aprovação documental de 06 e o gate de elaboração de 07, sem aprovar schema físico ou implementação.

A versão `4.2.0` promove as cinco deliberações expressamente aprovadas para Q60, Q61, Q52, Q64 e Q74 em `IAS-DEC-056` a `IAS-DEC-060`. São **60 decisões canônicas vigentes**. O marco de aprovação de 06 permanece histórico; a elaboração de 07 aguarda revisão humana desta sincronização e autorização posterior. Não há aprovação de schema físico ou implementação.

A versão `4.4.0` promove a deliberação expressamente aprovada para Q71 em `IAS-DEC-061`. A decisão fecha a política transversal de recuperação administrativa emergencial, preserva `IAS-DEC-046` para operações ordinárias, não autoriza `Account.disabled → active` e não transforma recovery em bootstrap, concessão operacional ou administração paralela. São **61 decisões canônicas vigentes**. A promoção é exclusivamente documental e não autoriza implementação, migration, deploy ou validação executável.

O presente arquivo está **aprovado**. A aprovação confirma:

- a formalização das 12 decisões arquiteturais originais;
- a incorporação das 30 decisões aprovadas durante a consolidação dos requisitos;
- a incorporação das decisões arquiteturais `IAS-DEC-053` a `IAS-DEC-055`;
- a incorporação das decisões `IAS-DEC-056` a `IAS-DEC-060` aprovadas nas rodadas anteriores;
- a incorporação de `IAS-DEC-061`, que resolve Q71 por deliberação humana expressa de 2026-09-26;
- os limites e as consequências derivados diretamente dessas decisões;
- o processo de governança definido neste documento;
- a resolução do catálogo inicial de decisões pendentes para o escopo da V1.

Desde a aprovação, este documento passa a ser a fonte vigente das decisões canônicas. O documento-base permanece como fonte histórica e conceitual subordinada à hierarquia definida a seguir.

---

## 3. Hierarquia documental

A ordem de precedência é:

1. decisões canônicas;
2. requisitos consolidados;
3. documento especializado do tema;
4. backlog por fases;
5. plano mestre de implementação;
6. `README.md`;
7. documento-base de arquitetura e proposta.

Um documento de menor precedência pode detalhar uma decisão, mas não pode alterá-la. Alterações de decisão exigem atualização prévia deste documento.

---

## 4. Classificação do conteúdo

Este documento utiliza as seguintes classificações:

- **Decisão canônica:** regra aprovada e obrigatória para o projeto.
- **Consequência:** efeito necessário ou diretamente derivado da decisão.
- **Restrição:** limite que implementações e documentos posteriores devem respeitar.
- **Decisão pendente:** matéria ainda não definida e que não pode ser preenchida por inferência.
- **Exemplo:** conteúdo ilustrativo, sem força normativa.

Termos como “poderá”, “possível”, “plausível”, “preferencialmente” e “futuramente” no documento-base não constituem decisões canônicas, salvo quando incorporados expressamente a uma decisão aprovada.

---

## 5. Resumo das decisões

| ID | Título | Estado de origem |
|---|---|---|
| `IAS-DEC-001` | Instância isolada | Consolidada no documento-base |
| `IAS-DEC-002` | Independência de domínio | Consolidada no documento-base |
| `IAS-DEC-003` | Dados mínimos | Consolidada no documento-base |
| `IAS-DEC-004` | Autorização em duas camadas | Consolidada no documento-base |
| `IAS-DEC-005` | Sessão persistente | Consolidada no documento-base |
| `IAS-DEC-006` | Access token curto | Consolidada no documento-base |
| `IAS-DEC-007` | Validação local | Consolidada no documento-base |
| `IAS-DEC-008` | Renovação silenciosa | Consolidada no documento-base |
| `IAS-DEC-009` | Introspecção opcional | Consolidada no documento-base |
| `IAS-DEC-010` | Reautenticação por escopo | Consolidada no documento-base |
| `IAS-DEC-011` | Configuração por aplicação | Consolidada no documento-base |
| `IAS-DEC-012` | Direito de acesso separado da sessão | Consolidada no documento-base |
| `IAS-DEC-013` | Escopo mínimo técnico | Consolidada nos requisitos |
| `IAS-DEC-014` | Atores da V1 | Consolidada nos requisitos |
| `IAS-DEC-015` | Persistência sem `remember_me` | Consolidada nos requisitos |
| `IAS-DEC-016` | Capacidade mínima validada | Consolidada nos requisitos |
| `IAS-DEC-017` | Latência | Consolidada nos requisitos |
| `IAS-DEC-018` | Disponibilidade e recuperação | Consolidada nos requisitos |
| `IAS-DEC-019` | Identificador e dados mínimos | Consolidada nos requisitos |
| `IAS-DEC-020` | Criação, convite e aprovação | Consolidada nos requisitos |
| `IAS-DEC-021` | Política de senha | Consolidada nos requisitos |
| `IAS-DEC-022` | Alteração, recuperação e métodos adicionais | Consolidada nos requisitos |
| `IAS-DEC-023` | Dimensões e nomes canônicos | Consolidada nos requisitos |
| `IAS-DEC-024` | Papéis e capacidades | Consolidada nos requisitos |
| `IAS-DEC-025` | Informação de autorização no token | Consolidada nos requisitos |
| `IAS-DEC-026` | Classificação de operações na V1 | Consolidada nos requisitos |
| `IAS-DEC-027` | Durações padrão | Consolidada nos requisitos |
| `IAS-DEC-028` | Sessões simultâneas e revogação | Consolidada nos requisitos |
| `IAS-DEC-029` | Renovação segura | Consolidada nos requisitos |
| `IAS-DEC-030` | Access token | Consolidada nos requisitos |
| `IAS-DEC-031` | Chaves e JWKS | Consolidada nos requisitos |
| `IAS-DEC-032` | Topologia web da V1 | Consolidada nos requisitos |
| `IAS-DEC-033` | Rate limiting e força bruta | Consolidada nos requisitos |
| `IAS-DEC-034` | Autenticação de serviço | Consolidada nos requisitos |
| `IAS-DEC-035` | Conta e perfil de domínio | Consolidada nos requisitos |
| `IAS-DEC-036` | Stack de referência | Consolidada nos requisitos |
| `IAS-DEC-037` | Contratos e erros | Consolidada nos requisitos |
| `IAS-DEC-038` | Configuração e bootstrap | Consolidada nos requisitos |
| `IAS-DEC-039` | Auditoria | Consolidada nos requisitos |
| `IAS-DEC-040` | Observabilidade | Consolidada nos requisitos |
| `IAS-DEC-041` | Estratégia de testes | Consolidada nos requisitos |
| `IAS-DEC-042` | Compatibilidade evolutiva | Consolidada nos requisitos |
| `IAS-DEC-043` | Catálogo e identificadores | Rodada aprovada de 2026-09-21 |
| `IAS-DEC-044` | Cálculo, contextos e versão | Rodada aprovada de 2026-09-21 |
| `IAS-DEC-045` | Autoridade e delegação | Rodada aprovada de 2026-09-21 |
| `IAS-DEC-046` | Último administrador | Rodada aprovada de 2026-09-21 |
| `IAS-DEC-047` | Descrições e inativos | Rodada aprovada de 2026-09-21 |
| `IAS-DEC-048` | Consultas administrativas | Rodada aprovada de 2026-09-21 |
| `IAS-DEC-049` | Efetivação e idempotência | Rodada aprovada de 2026-09-21 |
| `IAS-DEC-050` | Auditoria coordenada | Rodada aprovada de 2026-09-21 |
| `IAS-DEC-051` | Concessão operacional e atualização | Rodada aprovada de 2026-09-21 |
| `IAS-DEC-052` | Autorização representável | Rodada aprovada de 2026-09-21 |
| `IAS-DEC-053` | Estado compartilhado da V1 | Rodada arquitetural aprovada de 2026-09-22 |
| `IAS-DEC-054` | Fronteira interna de consistência | Rodada arquitetural aprovada de 2026-09-22 |
| `IAS-DEC-055` | Proteção distribuída contra abuso com falha fechada | Rodada arquitetural aprovada de 2026-09-22 |
| `IAS-DEC-056` | Acesso ao PostgreSQL e migrations | Rodada pré-07 aprovada de 2026-09-22 |
| `IAS-DEC-057` | Representações físicas fundamentais | Rodada pré-07 aprovada de 2026-09-22 |
| `IAS-DEC-058` | Rotação na alteração própria de senha | Rodada pré-07 aprovada de 2026-09-22 |
| `IAS-DEC-059` | Persistência idempotente | Rodada pré-07 aprovada de 2026-09-22 |
| `IAS-DEC-060` | Contingência durável de auditoria | Rodada pré-07 aprovada de 2026-09-22 |

---

## 6. Decisões canônicas

### IAS-DEC-001 — Instância isolada

**Estado:** aprovada.

**Contexto**

O IAS deve ser reutilizável por aplicações de domínios diferentes, sem criar dependência operacional ou compartilhamento de dados entre elas.

**Decisão**

Cada aplicação consumidora terá sua própria instância do IAS.

Cada instância possuirá, de forma independente:

- deploy;
- banco de dados;
- usuários;
- credenciais;
- sessões;
- papéis;
- capacidades;
- segredos;
- chaves;
- configuração;
- políticas de sessão;
- ciclo de atualização.

As instâncias compartilharão o produto e a base de código, mas não compartilharão dados nem operação.

**Consequências**

- Falhas e indisponibilidade de uma instância não devem afetar diretamente as demais.
- Cada aplicação poderá atualizar sua instância em ritmo próprio.
- Backup, restauração, segredos e chaves serão administrados por instância.
- O provisionamento deverá ser repetível para cada nova aplicação consumidora.

**Restrições**

- O IAS não será inicialmente uma plataforma central multi-tenant.
- Dados de aplicações diferentes não poderão coexistir na mesma instância.
- A implementação não poderá exigir identificação de tenant como substituto do isolamento por instância.

**Documentos impactados**

- `06-arquitetura-e-integracoes.md`
- `07-esquema-do-banco.md`
- `09-seguranca-e-ameacas.md`
- `11-provisionamento-e-configuracao.md`
- `12-observabilidade-auditoria-e-retencao.md`
- `15-plano-mestre-de-implementacao.md`

**Condição de revisão**

Esta decisão somente deverá ser revista mediante proposta formal para transformar o IAS em plataforma compartilhada ou multi-tenant, com análise específica de isolamento, segurança, operação e compatibilidade.

---

### IAS-DEC-002 — Independência de domínio

**Estado:** aprovada.

**Contexto**

O IAS deve atender aplicações de agendamento, cursos, comércio eletrônico e outros domínios sem absorver as regras particulares de cada negócio.

**Decisão**

O IAS não incorporará regras específicas do domínio da aplicação consumidora.

O IAS será responsável por identidade, credenciais, autenticação, sessões, papéis, capacidades, restrições genéricas de acesso, reautenticação, segurança e auditoria genérica.

A aplicação consumidora será responsável por dados, vínculos, estados e regras específicas de seu domínio.

**Consequências**

- A integração entre o IAS e a aplicação terá uma fronteira explícita.
- A aplicação continuará responsável pela autorização contextual.
- O IAS poderá ser reutilizado sem conhecer o modelo de negócio da aplicação.

**Restrições**

O IAS não deverá decidir sozinho sobre:

- propriedade de recursos;
- matrículas;
- pagamentos ou assinaturas;
- pedidos ou reservas;
- disponibilidade profissional;
- direito de acesso a conteúdo;
- vínculos ou estados específicos do domínio.

**Documentos impactados**

- `01-requisitos-consolidados.md`
- `02-casos-de-uso-e-atores.md`
- `03-entidades-e-relacionamentos.md`
- `05-modelo-de-autorizacao.md`
- `06-arquitetura-e-integracoes.md`
- `08-contratos-da-api.md`

**Condição de revisão**

Qualquer proposta para armazenar ou decidir uma regra de negócio no IAS exige revisão formal desta decisão e demonstração de que o conceito é realmente genérico de identidade e acesso.

---

### IAS-DEC-003 — Dados mínimos

**Estado:** aprovada.

**Contexto**

A independência de domínio requer que o IAS não se transforme em repositório de perfis completos ou informações operacionais das aplicações consumidoras.

**Decisão**

O IAS armazenará apenas os dados necessários à identidade e ao acesso.

O conjunto conceitual inclui identificadores, dados mínimos de identidade, estados de acesso, papéis e credenciais. A lista exata de campos ainda deverá ser definida nos documentos de entidades e banco de dados.

Perfis completos e dados do negócio permanecerão na aplicação consumidora.

**Consequências**

- Existirá vínculo lógico entre a conta do IAS e os registros correspondentes na aplicação.
- Dados necessários apenas ao domínio não serão duplicados no IAS.
- Tokens e eventos também deverão observar minimização de dados.

**Restrições**

- A lista ilustrativa do documento-base não constitui esquema definitivo.
- Dados de domínio não poderão ser adicionados por conveniência técnica sem decisão formal.
- A ausência de foreign key entre bancos deverá ser tratada pela integração, não pela absorção do perfil de domínio pelo IAS.

**Documentos impactados**

- `03-entidades-e-relacionamentos.md`
- `07-esquema-do-banco.md`
- `08-contratos-da-api.md`
- `09-seguranca-e-ameacas.md`
- `12-observabilidade-auditoria-e-retencao.md`

**Condição de revisão**

Qualquer novo dado persistido deverá demonstrar necessidade direta para identidade, acesso, segurança ou auditoria genérica.

---

### IAS-DEC-004 — Autorização em duas camadas

**Estado:** aprovada.

**Contexto**

O IAS conhece o estado genérico de acesso, mas não possui os dados necessários para decidir regras contextuais do negócio.

**Decisão**

A autorização final será composta por duas camadas:

```text
acesso permitido =
  sessão válida
  AND conta habilitada
  AND capacidade presente
  AND política genérica satisfeita
  AND regra de domínio satisfeita
```

O IAS validará:

- sessão válida;
- conta habilitada;
- capacidade presente;
- política genérica satisfeita.

A aplicação consumidora validará:

- regra de domínio satisfeita.

**Consequências**

- Uma decisão positiva do IAS não será suficiente quando a operação depender de contexto de domínio.
- A aplicação deverá combinar as informações de acesso com seus próprios dados e regras.
- Papéis não substituirão capacidades nem regras contextuais.

**Restrições**

- O IAS não poderá conceder acesso definitivo a um recurso de domínio apenas com base em sessão, papel ou capacidade.
- A aplicação não poderá ignorar os controles genéricos que lhe forem aplicáveis.
- O modelo da V1 é definido por `IAS-DEC-024` a `IAS-DEC-026`; detalhes de entidades, transições e contratos permanecem nos documentos especializados.

**Documentos impactados**

- `02-casos-de-uso-e-atores.md`
- `04-estados-e-transicoes.md`
- `05-modelo-de-autorizacao.md`
- `06-arquitetura-e-integracoes.md`
- `08-contratos-da-api.md`
- `09-seguranca-e-ameacas.md`

**Condição de revisão**

Qualquer proposta que transfira autorização contextual ao IAS ou elimine uma das camadas exige revisão formal desta decisão.

---

### IAS-DEC-005 — Sessão persistente

**Estado:** aprovada.

**Contexto**

O IAS deve conciliar permanência autenticada de longo prazo com expiração, revogação e controle central de segurança.

**Decisão**

O IAS manterá sessões persistidas, stateful, revogáveis e sujeitas a expiração por inatividade e por limite absoluto.

A sessão representará o vínculo autenticado de longo prazo entre a conta e o IAS. Ela será distinta do access token e estará associada ao mecanismo de renovação.

**Consequências**

- O IAS será a fonte de verdade do estado da sessão.
- Logout, expiração e eventos de segurança poderão impedir novas renovações.
- O modelo de dados deverá persistir o ciclo de vida da sessão.
- A duração percebida pelo usuário poderá ser superior à duração do access token.

**Restrições**

- Sessões não poderão ser infinitas ou não revogáveis.
- Durações padrão, limites simultâneos e eventos de revogação da V1 são definidos por IAS-DEC-027 e IAS-DEC-028; os detalhes operacionais permanecem nos documentos especializados.
- A persistência da sessão não autoriza armazenar dados de domínio.

**Documentos impactados**

- `03-entidades-e-relacionamentos.md`
- `04-estados-e-transicoes.md`
- `07-esquema-do-banco.md`
- `08-contratos-da-api.md`
- `09-seguranca-e-ameacas.md`
- `10-sessoes-tokens-e-reauth.md`

**Condição de revisão**

Uma proposta de sessões integralmente stateless ou sem controle de revogação exige revisão formal desta decisão.

---

### IAS-DEC-006 — Access token curto

**Estado:** aprovada.

**Contexto**

A API consumidora precisa validar requisições comuns com baixa latência e baixa dependência síncrona do IAS, limitando simultaneamente a janela de exposição de tokens emitidos.

**Decisão**

O IAS emitirá access tokens humanos assinados e de curta duração, destinados à API consumidora no contexto normal e exclusivamente ao IAS no administrativo, conforme IAS-DEC-044. A descrição original somente da consumidora foi ampliada na versão 4.0.0.

Os tokens conterão apenas claims mínimos de identidade e acesso necessários à validação. Não serão usados como armazenamento de perfil.

**Consequências**

- A API consumidora deverá validar assinatura e claims obrigatórios.
- A curta validade limitará, mas não eliminará, a janela entre revogação da sessão e expiração do token já emitido.
- A continuidade da experiência dependerá de renovação enquanto a sessão permanecer válida.

**Restrições**

- O formato, algoritmo, claims e duração da V1 são definidos por `IAS-DEC-027`, `IAS-DEC-030` e `IAS-DEC-031`.
- O token não deverá conter senha, endereço, perfil completo, dados de domínio ou dados pessoais desnecessários.
- A codificação do token não deverá ser tratada como mecanismo de confidencialidade.

**Documentos impactados**

- `05-modelo-de-autorizacao.md`
- `06-arquitetura-e-integracoes.md`
- `08-contratos-da-api.md`
- `09-seguranca-e-ameacas.md`
- `10-sessoes-tokens-e-reauth.md`

**Condição de revisão**

Mudanças para tokens não assinados, de longa duração ou usados como perfil completo exigem revisão formal desta decisão.

---

### IAS-DEC-007 — Validação local

**Estado:** aprovada.

**Contexto**

Introspecção em todas as requisições aumentaria latência, carga e dependência do IAS, além de criar impacto amplo em caso de indisponibilidade.

**Decisão**

A API consumidora validará localmente o access token nas operações comuns.

A validação deverá considerar, no mínimo, assinatura, algoritmo permitido, emissor, audiência e expiração. Os requisitos definitivos de validação ainda serão formalizados no documento especializado.

**Consequências**

- A aplicação precisará obter e atualizar material público de verificação.
- Requisições comuns não dependerão de chamada síncrona ao IAS.
- Revogações poderão não ser percebidas localmente até a expiração do token vigente.

**Restrições**

- A API não deverá aceitar algoritmos ou emissores fora da configuração permitida.
- Validação local não substitui introspecção ou reautenticação quando a política da operação exigir controle atualizado.
- Distribuição, cache e rotação de chaves da V1 seguem `IAS-DEC-031`; procedimentos operacionais completos permanecem no documento especializado.

**Documentos impactados**

- `06-arquitetura-e-integracoes.md`
- `08-contratos-da-api.md`
- `09-seguranca-e-ameacas.md`
- `10-sessoes-tokens-e-reauth.md`

**Condição de revisão**

Uma proposta de introspecção obrigatória para todas as requisições ou de validação exclusiva pelo IAS exige revisão formal desta decisão.

---

### IAS-DEC-008 — Renovação silenciosa

**Estado:** aprovada.

**Contexto**

Access tokens curtos não devem obrigar o usuário a reapresentar sua senha continuamente enquanto sua sessão persistente permanecer válida.

**Decisão**

A sessão persistente permitirá renovar access tokens sem solicitar novamente a senha enquanto permanecer válida e a conta continuar apta.

A renovação será controlada pelo IAS e vinculada à sessão persistida.

**Consequências**

- O cliente poderá manter uma experiência autenticada contínua.
- O IAS deverá validar a sessão e a aptidão da conta antes de emitir novo token.
- O mecanismo de renovação deverá ser revogável e impedir novas emissões após encerramento da sessão.

**Restrições**

- O mecanismo de renovação será enviado apenas ao IAS e não deverá ser recebido pela API consumidora.
- Formato, armazenamento, rotação, detecção de reutilização, concorrência e política de cookies da V1 seguem `IAS-DEC-029` e `IAS-DEC-032`.
- Renovação silenciosa não poderá ultrapassar a expiração ou a revogação da sessão.

**Documentos impactados**

- `04-estados-e-transicoes.md`
- `06-arquitetura-e-integracoes.md`
- `08-contratos-da-api.md`
- `09-seguranca-e-ameacas.md`
- `10-sessoes-tokens-e-reauth.md`

**Condição de revisão**

Eliminar a renovação silenciosa ou permitir renovação independente de sessão válida exige revisão formal desta decisão.

---

### IAS-DEC-009 — Introspecção opcional

**Estado:** aprovada.

**Contexto**

Algumas operações precisam de confirmação atual do estado de segurança, embora a validação remota em todas as requisições seja incompatível com a arquitetura escolhida.

**Decisão**

Operações críticas poderão consultar o IAS para confirmar o estado atual da sessão e demais condições genéricas relevantes.

A introspecção será seletiva e não obrigatória para todas as requisições autenticadas.

**Consequências**

- Operações críticas poderão observar revogações e mudanças recentes.
- A aplicação deverá classificar as operações que exigem confirmação remota.
- Essas operações dependerão da disponibilidade do IAS no momento da introspecção.

**Restrições**

- A introspecção permanece fora da V1. Seu contrato e seu comportamento em falhas exigirão decisão antes da versão em que for incluída.
- Cache de introspecção não poderá ser introduzido sem análise de sua janela de desatualização.
- Introspecção não substitui as regras de domínio da aplicação.

**Documentos impactados**

- `05-modelo-de-autorizacao.md`
- `06-arquitetura-e-integracoes.md`
- `08-contratos-da-api.md`
- `09-seguranca-e-ameacas.md`
- `10-sessoes-tokens-e-reauth.md`

**Condição de revisão**

Tornar a introspecção obrigatória em todas as requisições ou removê-la das operações críticas exige revisão formal desta decisão.

---

### IAS-DEC-010 — Reautenticação por escopo

**Estado:** aprovada.

**Contexto**

Uma sessão válida por longo período não fornece, isoladamente, confirmação suficientemente recente para todas as operações sensíveis.

**Decisão**

Operações sensíveis poderão exigir reautenticação recente por meio de grant com escopo, validade curta e vínculo com a sessão.

O grant de reautenticação não substituirá o access token comum e será invalidado quando a sessão for revogada.

**Consequências**

- A aplicação poderá solicitar confirmação recente da identidade sem encerrar toda a sessão.
- O escopo deverá limitar a utilização do grant à finalidade autorizada.
- A validação da operação continuará combinada com a autorização genérica e a regra de domínio aplicável.

**Restrições**

- A reautenticação permanece fora da V1. Formato, transporte, consumo, validação e taxonomia de escopos exigirão decisão antes da versão em que forem incluídos.
- Um grant não poderá ampliar capacidades nem substituir autorização contextual.
- A reautenticação não deverá criar uma sessão independente.

**Documentos impactados**

- `04-estados-e-transicoes.md`
- `05-modelo-de-autorizacao.md`
- `06-arquitetura-e-integracoes.md`
- `08-contratos-da-api.md`
- `09-seguranca-e-ameacas.md`
- `10-sessoes-tokens-e-reauth.md`

**Condição de revisão**

Eliminar vínculo com sessão, escopo ou validade curta exige revisão formal desta decisão.

---

### IAS-DEC-011 — Configuração por aplicação

**Estado:** aprovada.

**Contexto**

Aplicações de domínios diferentes precisam de políticas próprias, embora compartilhem o mesmo produto IAS.

**Decisão**

Papéis, capacidades, cadastro e políticas de sessão serão configuráveis por instância.

A configuração poderá variar entre aplicações dentro dos limites de segurança e das decisões canônicas do produto.

**Consequências**

- Cada instância precisará de processo previsível de configuração e validação.
- Alterações de configuração deverão ser versionáveis, observáveis e testáveis.
- O bootstrap precisará criar configuração inicial coerente para a instância.

**Restrições**

- Configuração não poderá remover proteções mínimas de segurança nem violar decisões canônicas.
- O baseline de configuração e provisionamento da V1 segue `IAS-DEC-038`; schemas completos e mutabilidade em runtime permanecem sujeitos ao documento especializado.
- Exemplos de papéis, capacidades, durações e arquivos YAML do documento-base não são valores canônicos.

**Documentos impactados**

- `01-requisitos-consolidados.md`
- `04-estados-e-transicoes.md`
- `05-modelo-de-autorizacao.md`
- `07-esquema-do-banco.md`
- `09-seguranca-e-ameacas.md`
- `11-provisionamento-e-configuracao.md`

**Condição de revisão**

Uma proposta de configuração global compartilhada entre instâncias ou de customização capaz de violar proteções mínimas exige revisão formal desta decisão.

---

### IAS-DEC-012 — Direito de acesso separado da sessão

**Estado:** aprovada.

**Contexto**

Direitos adquiridos no domínio possuem ciclo de vida próprio e não correspondem à duração da autenticação ou do token.

**Decisão**

Matrícula, assinatura, compra e demais direitos de domínio permanecerão na aplicação consumidora e serão independentes da sessão e do access token.

```text
duração do acesso ao produto
≠ duração da sessão
≠ duração do access token
```

**Consequências**

- Expirar ou revogar uma sessão não elimina automaticamente direitos de domínio.
- Expirar um access token não altera matrícula, assinatura, compra ou propriedade.
- O usuário poderá autenticar novamente e continuar utilizando um direito de domínio ainda válido.

**Restrições**

- O IAS não será fonte de verdade para a duração ou validade de direitos de negócio.
- Tokens não deverão carregar o ciclo de vida completo desses direitos.
- A aplicação continuará responsável por validar o direito no momento apropriado.

**Documentos impactados**

- `01-requisitos-consolidados.md`
- `03-entidades-e-relacionamentos.md`
- `05-modelo-de-autorizacao.md`
- `06-arquitetura-e-integracoes.md`
- `08-contratos-da-api.md`

**Condição de revisão**

Qualquer proposta para usar expiração de sessão ou token como duração de direito de domínio exige revisão formal desta decisão.

---


## 7. Decisões canônicas complementares da V1

As decisões desta seção foram aprovadas durante a consolidação dos requisitos. A correspondência de IDs é direta: `IAS-REQ-DEC-001` originou `IAS-DEC-013`, seguindo-se a mesma ordem até `IAS-REQ-DEC-030`, que originou `IAS-DEC-042`. O conteúdo normativo foi preservado.

### Escopo e atores da V1

### IAS-DEC-013 — Escopo mínimo técnico

**Revisão 4.0.0:** aplicar as especializações e alterações expressas de IAS-DEC-043 a IAS-DEC-052, conforme a matriz de impactos da seção 7.1; o histórico anterior permanece preservado.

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

### IAS-DEC-014 — Atores da V1

**Revisão 4.0.0:** aplicar as especializações e alterações expressas de IAS-DEC-043 a IAS-DEC-052, conforme a matriz de impactos da seção 7.1; o histórico anterior permanece preservado.

Os atores da V1 serão:

- usuário final;
- administrador humano do IAS;
- aplicação consumidora autenticada como serviço;
- operador da instância.

A administração humana será realizada por API, sem painel. A aplicação consumidora não receberá poderes administrativos automaticamente. O operador provisionará de forma segura a primeira conta administrativa.

### IAS-DEC-015 — Persistência sem `remember_me`

A V1 não aceitará `remember_me` nem escolha equivalente no login. A persistência será determinada pela política da instância e pela categoria de acesso. Sessões administrativas usarão política mais restritiva.

### Metas não funcionais

### IAS-DEC-016 — Capacidade mínima validada

Uma instância da V1 deverá ser validada para:

```text
100.000 contas cadastradas
20.000 usuários ativos mensais
20.000 sessões simultaneamente ativas
100 requisições por segundo sustentadas
300 requisições por segundo em pico temporário
```

Os testes deverão documentar infraestrutura, duração, distribuição da carga, taxa de erro e resultados. Esses valores não constituem teto estrutural permanente.

### IAS-DEC-017 — Latência

Sob a carga aprovada e em ambiente de referência documentado:

```text
Login com senha: p95 <= 600 ms
Renovação: p95 <= 250 ms
Logout: p95 <= 250 ms
Consulta administrativa simples: p95 <= 400 ms
Escrita administrativa: p95 <= 600 ms
```

A medição incluirá IAS e banco, excluirá a rede pública do usuário e não poderá reduzir a segurança do hash de senha para atingir a meta.

### IAS-DEC-018 — Disponibilidade e recuperação

```text
Disponibilidade mensal: >= 99,5%
RTO: <= 2 horas
RPO: <= 15 minutos
```

Indisponibilidade das dependências obrigatórias da instância contará como indisponibilidade do IAS. Backup e restore deverão ser testados. Uma restauração não poderá reativar silenciosamente sessões ou credenciais previamente revogadas; o procedimento conservador deverá invalidar sessões quando a preservação segura do estado de revogação não puder ser demonstrada.

### Identidade e credenciais

### IAS-DEC-019 — Identificador e dados mínimos

O e-mail será o único identificador de login da V1. A conta conterá:

- identificador interno estável e opaco;
- e-mail e valor normalizado;
- nome de exibição opcional;
- dimensões de estado aplicáveis;
- origem da criação;
- datas de criação e atualização.

Telefone, nome de usuário e dados de perfil ou domínio não serão armazenados na V1.

O e-mail será normalizado removendo espaços externos e convertendo o valor para minúsculas. Serão rejeitados formato, tamanho, caracteres de controle e espaços internos inválidos. A unicidade será aplicada ao valor normalizado. O IAS não removerá pontos, sufixos `+` nem aplicará regras particulares de provedores.

### IAS-DEC-020 — Criação, convite e aprovação

Origem da criação, política de criação, convite e aprovação serão dimensões conceitualmente separadas. Na V1:

```text
creation_policy = administrator_only
creation_origin = administrator
invitation = não suportado
approval = não requerido
```

Os contratos futuros poderão acrescentar outras origens e políticas sem reutilizar um único campo para significados diferentes.

### IAS-DEC-021 — Política de senha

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

### IAS-DEC-022 — Alteração, recuperação e métodos adicionais

A criação administrativa da V1 receberá uma senha inicial pelo canal administrativo protegido. O IAS não a persistirá em texto claro, não a retornará após a criação e não a registrará. A entrega dessa senha ao usuário ocorrerá por canal externo sob responsabilidade operacional da instância.

A alteração autenticada de senha fará parte da V1 e exigirá a senha atual. Após a alteração, as demais sessões da conta serão revogadas; a sessão que realizou a mudança poderá permanecer ativa mediante emissão de novos artefatos.

Recuperação de acesso, redefinição sem sessão autenticada, senha temporária, troca obrigatória, MFA e provedores externos ficam para versões futuras. A V1 não deverá expor endpoints parciais desses fluxos.

Essa limitação implica que perda da senha exigirá substituição administrativa da credencial, com revogação de todas as sessões e entrega externa da nova senha; não haverá recuperação autônoma na V1. A operação deverá ser explicitamente autorizada e auditada. Essa restrição constará da documentação de implantação e impedirá que a V1 seja apresentada como ciclo completo de autosserviço.

### Estados e autorização

### IAS-DEC-023 — Dimensões e nomes canônicos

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

### IAS-DEC-024 — Papéis e capacidades

**Revisão 4.0.0:** aplicar as especializações e alterações expressas de IAS-DEC-043 a IAS-DEC-052, conforme a matriz de impactos da seção 7.1; o histórico anterior permanece preservado.

- papel será um agrupador nomeado de capacidades;
- capacidade será uma permissão atômica com chave estável;
- contas poderão possuir múltiplos papéis;
- papéis e capacidades terão relacionamento muitos-para-muitos;
- atribuição direta de capacidades a contas ficará fora da V1;
- nomes serão únicos por instância;
- exclusão física de papel ou capacidade em uso será proibida; desativação e remoção de vínculos serão auditadas;
- o papel administrativo inicial será provisionado com capacidades explícitas, sem bypass implícito de autorização;
- a aplicação consumidora continuará responsável pelas regras de domínio.

### IAS-DEC-025 — Informação de autorização no token

**Revisão 4.0.0:** aplicar as especializações e alterações expressas de IAS-DEC-043 a IAS-DEC-052, conforme a matriz de impactos da seção 7.1; o histórico anterior permanece preservado.

O access token da V1 conterá papéis e capacidades efetivas necessários à validação local. O IAS deverá minimizar, ordenar deterministicamente e limitar seu tamanho. Dados de domínio e dados pessoais desnecessários serão proibidos.

Alterações de papéis ou capacidades produzirão uma nova versão de autorização da conta. Renovações posteriores usarão a versão atual. Tokens já emitidos poderão permanecer válidos somente até sua expiração curta. Ao remover privilégios administrativos, o IAS também revogará todas as sessões administrativas da conta.

### IAS-DEC-026 — Classificação de operações na V1

**Revisão 4.0.0:** aplicar as especializações e alterações expressas de IAS-DEC-043 a IAS-DEC-052, conforme a matriz de impactos da seção 7.1; o histórico anterior permanece preservado.

Na V1, APIs consumidoras usarão validação local. Endpoints administrativos do próprio IAS validarão sessão, conta, papel, capacidade e política diretamente no IAS. As categorias públicas de introspecção e reautenticação não serão expostas até os respectivos módulos serem implementados.

### Sessões, tokens e renovação

### IAS-DEC-027 — Durações padrão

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

Token de serviço: 5 minutos
```

Os valores poderão ser configurados por instância apenas dentro de limites seguros definidos posteriormente. O mecanismo de renovação nunca poderá ultrapassar a expiração da sessão persistente.

### IAS-DEC-028 — Sessões simultâneas e revogação

```text
Por conta: máximo de 5 sessões ativas no total.
Dentro desse total: máximo de 2 sessões administrativas ativas.
```

Sessões administrativas integram o teto total de cinco; duas administrativas constituem um subteto, não uma cota adicional independente. Na admissão de sessão normal, verifica-se o teto total. Na admissão de sessão administrativa, verificam-se simultaneamente o teto total e o subteto administrativo. Se a nova sessão excederia algum teto, a sessão ativa mais antiga do conjunto que precisa ser reduzido será revogada antes da criação, com auditoria. Se ambos os tetos seriam excedidos por uma nova sessão administrativa, a revogação da administrativa ativa mais antiga reduz ambos os conjuntos. Admissões concorrentes devem preservar os dois invariantes. Esta é a interpretação aprovada pelo responsável pelo projeto em 2026-09-20, após a ambiguidade identificada no detalhamento dos estados e transições; não redefine os demais efeitos desta decisão.

Logout revogará a sessão atual. Desabilitação da conta, credencial comprometida e remoção de privilégio administrativo revogarão todas as sessões pertinentes. A alteração de senha revogará as demais sessões.

A listagem e a revogação de outras sessões pelo próprio usuário ficam fora da V1; a revogação administrativa por identificador de conta ou sessão permanece incluída.

### IAS-DEC-029 — Renovação segura

O mecanismo de renovação será um token opaco com pelo menos 256 bits aleatórios, entregue exclusivamente em cookie protegido. Somente seu digest será persistido. Ele será:

- vinculado à sessão e à família de renovação;
- rotacionado atomicamente a cada uso bem-sucedido;
- de uso único;
- invalidado com a sessão;
- protegido por detecção de reutilização.

Reutilização confirmada fora da janela técnica de concorrência revogará toda a família e a sessão. Requisições concorrentes dentro de uma janela máxima de 5 segundos não receberão novamente o token emitido; retornarão erro seguro e recuperável. O cliente deverá serializar renovações entre abas. Estado e transações não poderão depender da memória de um único processo.

### IAS-DEC-030 — Access token

**Revisão 4.0.0:** aplicar as especializações e alterações expressas de IAS-DEC-043 a IAS-DEC-052, conforme a matriz de impactos da seção 7.1; o histórico anterior permanece preservado.

O access token será JWT assinado com JWS e algoritmo `ES256`. O cabeçalho exigirá `typ`, `alg` e `kid`; o validador usará lista positiva de algoritmo e não inferirá o algoritmo da própria entrada.

Claims mínimos:

```text
iss, aud, sub, exp, iat, nbf, jti, sid,
roles, capabilities, authorization_version
```

Emissão e validação deverão verificar emissor, audiência, tipo, algoritmo, validade temporal e identificadores. O token não será usado para armazenar segredos ou perfil de domínio.

### IAS-DEC-031 — Chaves e JWKS

- cada instância possuirá suas próprias chaves;
- chaves privadas ficarão em mecanismo de segredos, fora do banco e do repositório;
- chaves públicas serão distribuídas por endpoint JWKS;
- rotação ordinária ocorrerá no máximo a cada 90 dias;
- chave anterior permanecerá publicada durante período superior à validade máxima do token mais clock skew;
- consumidores deverão atualizar JWKS em `kid` desconhecido e respeitar cache máximo de 5 minutos;
- rotação emergencial poderá remover uma chave comprometida e exigirá atualização imediata dos consumidores;
- geração, ativação, substituição e remoção serão auditadas.

Introspecção e grant de reautenticação permanecem fora da V1.

### Segurança web e proteção contra abuso

### IAS-DEC-032 — Topologia web da V1

Na V1, navegador e IAS deverão operar no mesmo contexto de site, preferencialmente em origens HTTPS distintas sob o mesmo domínio registrável. O navegador chamará diretamente os endpoints de login, renovação e logout do IAS. A API consumidora receberá somente o access token e nunca receberá o token de renovação.

O access token será mantido em memória pelo frontend. Persistência em `localStorage` ou `sessionStorage` será proibida como padrão do IAS.

O cookie de renovação será `HttpOnly`, `Secure`, com domínio host-only, `SameSite=Lax`, caminho restrito aos endpoints necessários e duração limitada pela sessão. A V1 não suportará implantação web cross-site que exija `SameSite=None`.

CORS usará allowlist exata, sem origem curinga com credenciais. Requisições modificadoras autenticadas por cookie exigirão validação de `Origin`; ausência ou divergência será rejeitada. Será usado token CSRF vinculado à sessão como defesa adicional, enviado fora do cookie e validado pelo IAS. `Referer` será apenas sinal complementar.

### IAS-DEC-033 — Rate limiting e força bruta

Os limites serão aplicados de forma combinada e distribuída, sem depender exclusivamente de um processo:

```text
Login por conta normalizada: 5 tentativas em 15 minutos
Login por IP: 100 tentativas em 15 minutos
Renovação por sessão: 30 tentativas por minuto
Operações administrativas por conta: 60 por minuto
```

Após 10 falhas consecutivas por conta, novas tentativas válidas serão bloqueadas por 15 minutos. O contador será zerado após autenticação válida ou término seguro da janela. Respostas não revelarão existência da conta. Bloqueios, limites excedidos e recuperações serão auditados. Limites poderão ser ajustados somente dentro de pisos e tetos seguros.

### Integração entre serviços

### IAS-DEC-034 — Autenticação de serviço

Cada aplicação consumidora possuirá `client_id` e segredo aleatório exclusivo, armazenado no IAS somente como digest. A aplicação trocará essas credenciais por token de serviço assinado, com duração de 5 minutos, audiência e escopos explícitos. Segredos não serão enviados ao navegador nem reutilizados como tokens de acesso.

Na V1, a identidade de serviço não concederá administração de contas. JWKS e health check de disponibilidade poderão ser públicos e não sensíveis; prontidão detalhada e endpoints internos exigirão autenticação apropriada.

### IAS-DEC-035 — Conta e perfil de domínio

A correlação usará o identificador opaco da conta (`sub`) sem foreign key entre bancos. Na V1, a aplicação consumidora criará ou atualizará seu perfil de modo idempotente quando receber uma identidade válida, usando `sub` como chave lógica única.

O IAS não coordenará transação distribuída com o banco consumidor. Falha ao criar o perfil não removerá a conta automaticamente; a aplicação deverá repetir a operação com segurança e impedir acesso a recursos que dependam do perfil até concluir sua própria regra de domínio.

Eventos externos de integração, outbox e reconciliação automatizada ficam para versões futuras. Eventos internos de auditoria continuam obrigatórios.

### Tecnologia, API e provisionamento

### IAS-DEC-036 — Stack de referência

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

A biblioteca de acesso a dados, a ferramenta de migrations e o uso de SQL explícito foram fixados posteriormente por `IAS-DEC-056`: `pgx/v5` + `pgxpool` no runtime e `golang-migrate/migrate` para migrations versionadas, com rollback documentado quando tecnicamente seguro. SQL, isolamento e bloqueios concretos permanecem em 07/10.

### IAS-DEC-037 — Contratos e erros

**Revisão 4.0.0:** aplicar as especializações e alterações expressas de IAS-DEC-043 a IAS-DEC-052, conforme a matriz de impactos da seção 7.1; o histórico anterior permanece preservado.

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

### IAS-DEC-038 — Configuração e bootstrap

**Revisão 4.0.0:** aplicar as especializações e alterações expressas de IAS-DEC-043 a IAS-DEC-052, conforme a matriz de impactos da seção 7.1; o histórico anterior permanece preservado.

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

### Auditoria, privacidade e observabilidade

### IAS-DEC-039 — Auditoria

**Revisão 4.0.0:** aplicar as especializações e alterações expressas de IAS-DEC-043 a IAS-DEC-052, conforme a matriz de impactos da seção 7.1; o histórico anterior permanece preservado.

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

### IAS-DEC-040 — Observabilidade

- logs estruturados em JSON;
- `request_id` recebido ou gerado e propagado;
- métricas de latência, volume, erros, autenticação, renovação, rate limiting e pool de banco;
- traces para operações essenciais, sem conteúdo sensível;
- dashboards externos não fazem parte do IAS;
- cardinalidade será limitada;
- health checks não retornarão segredos nem detalhes exploráveis.

### Testes e compatibilidade

### IAS-DEC-041 — Estratégia de testes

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

### IAS-DEC-042 — Compatibilidade evolutiva

**Revisão 4.0.0:** aplicar as especializações e alterações expressas de IAS-DEC-043 a IAS-DEC-052, conforme a matriz de impactos da seção 7.1; o histórico anterior permanece preservado.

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


## 7.1 Decisões da rodada de autorização — 2026-09-21

A versão 4.0.0 promove Q1–Q45, Q80 e Q81 por respostas e instrução expressas do responsável pelo projeto. A aprovação das escolhas não aprova antecipadamente o documento 05. Novos IDs preservam os anteriores; a matriz ao final identifica alterações semânticas e complementações.

### IAS-DEC-043 — Catálogo administrativo e identificadores

Uma capacidade explícita por operação, sem bypass de papel ou nome. O primeiro segmento `ias` é reservado ao catálogo do produto; somente chaves reconhecidas concedem poderes. O catálogo possui 21 capacidades:

- `ias.accounts.create`.
- `ias.accounts.read`.
- `ias.accounts.disable`.
- `ias.credentials.replace`.
- `ias.credentials.disable`.
- `ias.credentials.mark_compromised`.
- `ias.sessions.read`.
- `ias.sessions.revoke`.
- `ias.sessions.revoke_all`.
- `ias.roles.create`.
- `ias.roles.read`.
- `ias.roles.deactivate`.
- `ias.roles.update_description`.
- `ias.capabilities.create`.
- `ias.capabilities.read`.
- `ias.capabilities.deactivate`.
- `ias.capabilities.update_description`.
- `ias.account_roles.assign`.
- `ias.account_roles.remove`.
- `ias.role_capabilities.assign`.
- `ias.role_capabilities.remove`.

O produto controla definições e descrições administrativas; a instância pode associá-las a papéis, mas não criar, renomear, desativar, excluir ou editar essas definições. Papéis: ASCII minúsculo, números e underscore, início por letra, 1–64 caracteres. Capacidades: segmentos separados por ponto, mesmos caracteres e início por letra por segmento, até 128 caracteres totais. Rejeitar valores inválidos sem normalização silenciosa; unicidade por catálogo inclui inativos; nomes/chaves são imutáveis. Descrições admitem português, acentos e espaços. Não há exclusão física administrativa de papéis/capacidades nem reativação na V1. Desativação preserva vínculos.

**Origem:** Q1/2/7, Q22–30, Q36, Q43–45. **Impacto:** especializa DEC-024 e amplia escopo conforme DEC-047/048; escopos de serviço não pertencem ao catálogo humano.

### IAS-DEC-044 — Cálculo, contextos e versão de autorização

`R(u)` reúne papéis ativos vinculados; `C(r)` reúne capacidades ativas associadas ao papel, inclusive quando se examina papel inativo. `E(u)` é a união de C(r) para r em R(u), sem duplicatas. Sendo I o catálogo administrativo, `A(u)=E(u)∩I` e `D(u)=E(u)−I`. Não há negações, herança, curingas ou concessão direta. Concessão estrutural não substitui aptidão de conta e sessão.

Contexto normal/administrativo é solicitado no login e validado no IAS. Login normal admite conta apta sem capacidades; administrativo exige A(u) não vazio. Sessão normal não administra. Novo contexto administrativo exige novo login e sessão distinta; não converter categoria. Ambos contam nos limites de DEC-028.

Token humano normal destina-se à API consumidora e projeta D(u); administrativo destina-se exclusivamente ao IAS e projeta A(u). Emitir apenas papéis ativos que contribuam com capacidade nesse contexto. Listas deduplicadas e ordenadas deterministicamente; papéis mistos permitidos sem conceder capacidades omitidas. Mantêm-se assinatura, algoritmo, claims e baselines temporais de DEC-027/030. Identificadores contratuais de audiência/tipo permanecem em 08.

Alterar R ou E produz nova authorization_version da conta; metadados, repetições sem mudança e vínculos sem mudança de R/E não incrementam. Perder qualquer capacidade administrativa efetiva revoga todas as sessões administrativas/famílias, inclusive a autora. Sobreposição preservada não é perda; ganho não reativa sessão. Tokens locais mantêm sua janela temporal; não há introspecção nova.

**Origem:** Q8–12, Q17–20. **Impacto:** amplia DEC-006/030 para token humano administrativo e especializa DEC-025/026.

### IAS-DEC-045 — Autoridade, delegação e criação composta

Exigir sessão administrativa, conta e artefato aptos, capacidade exata, políticas e controles gerais. Usar estado atual anterior à operação, nunca os poderes que ela criaria. Modificar conta, credencial ou sessões exige A(alvo) contido em A(solicitante). Substituir senha administrativamente exige também E(alvo) contido em E(solicitante), incluindo aplicação. Consultas exigem só a capacidade específica, sem comparação de privilégios com o alvo.

Atribuir papel exige todas as suas capacidades ativas, mesmo já possuídas pelo alvo. Associar capacidade ativa exige possuí-la. Remover capacidade ativa de papel ativo exige possuí-la, inclusive sem titulares; remover papel ativo de conta exige possuir as capacidades efetivamente perdidas. Desativar papel exige todas as suas capacidades ativas; desativar capacidade ativa da aplicação exige sua posse. DEC-047 contém as exceções aprovadas para inativos.

Mudanças indiretas exigem autoridade sobre todas as contas cujo R/E mudar; rejeitar integralmente se alguma estiver fora do alcance. Autoadministração é permitida sob as mesmas regras. Criação de conta com papéis exige também atribuição; criação de papel com capacidades exige associação. Cadastrar capacidade não a concede. Senha inicial pertence à criação; alteração própria de senha exige senha atual e controles, sem capacidade administrativa.

**Origem:** Q3/4, Q13–16, Q24/26–30, Q40–42. **Impacto:** políticas novas de DEC-014/024/026, sem administração por identidade de serviço.

### IAS-DEC-046 — Último administrador apto

Operações ordinárias preservam ao menos uma conta habilitada, com credencial de senha corrente ativa, valores fixos válidos da V1 e todas as capacidades administrativas vigentes. Não exigir sessão aberta nem contar bloqueio temporário como perda dessa condição. Avaliar o resultado composto e concorrente, inclusive papéis compartilhados.

Contenção obrigatória por comprometimento confirmado continua aplicável mesmo ao último administrador. Declaração administrativa exige autorização, alcance, motivo/evidência e auditoria; não é bypass. A recuperação após perda de autoridade administrativa ordinária é regida por `IAS-DEC-061`; não inventar reativação, repetição do bootstrap ou caminho administrativo paralelo. Administrador completo em I não possui automaticamente capacidades da aplicação.

**Origem:** Q5/6, Q21, Q40. **Impacto:** novo invariante, preservadas contenções de DEC-028.

### IAS-DEC-047 — Descrições e vínculos inativos

Editar descrição é operação própria auditada sem alterar identificadores, vínculos, estados, versão ou sessões. Papel ativo/inativo exige ias.roles.update_description e todas as capacidades ativas associadas; papel sem tais capacidades não exige comparação adicional. Capacidade ativa da aplicação exige ias.capabilities.update_description e sua posse; inativa exige essa permissão e guardas gerais, sem posse impossível. Não comparar titulares por mera descrição. Catálogo reservado não é editável localmente.

Remover papel inativo de conta exige ias.account_roles.remove, guardas gerais e autoridade sobre o alvo, sem exigir capacidades do papel. Remover capacidade inativa de papel ou ativa de papel inativo exige ias.role_capabilities.remove e guardas aplicáveis, sem posse da capacidade retirada. A remoção de capacidade ativa de papel inativo é exceção expressa a Q42; para papel ativo, Q42 permanece vigente. Não reativar elementos nem permitir nova associação envolvendo elemento inativo. Sem mudança de R/E, não incrementar versão nem revogar por perda inexistente. Estado/autoridade devem ser verificados coordenadamente.

**Origem:** Q43, Q80/Q81 expressamente aprovadas. **Impacto:** ampliação funcional de DEC-013/024 e definição das guardas anteriormente abertas.

### IAS-DEC-048 — Consultas administrativas

ias.roles.read inclui catálogo paginado, papel individual e capacidades associadas, sem revelar titulares. ias.capabilities.read inclui catálogo e definições, inclusive reservadas. ias.accounts.read inclui conta individual, papéis e capacidades efetivas, sem pesquisa/listagem geral. ias.sessions.read consulta sessões por conta. Distinguir ativos/inativos quando aplicável.

Verificar capacidade da operação antes de procurar/revelar alvo; leitura interna para comparar autoridade não é divulgação. Autorizado pode receber inexistência; não autorizado não recebe confirmação. Preservar evento durável antes de entregar leitura auditável; nunca expor senha, verificador, digest, cookie ou token completo.

**Origem:** Q16, Q35, Q39/44. **Impacto:** ampliação explícita de catálogos em DEC-013, preservando minimização.

### IAS-DEC-049 — Efetivação e idempotência

Concluir efeitos obrigatórios antes do sucesso: versões, revogações e auditoria aplicável. Autoridade deve ser válida na efetivação e coordenada com concorrência; segunda leitura isolada não basta. Sem aplicação parcial por conta. Operação já efetivada antes de revogação permanece válida.

Recuperar resultado idempotente exige identidade, sessão e autorização atuais pertinentes ao acesso, com vínculo entre solicitante, chave e operação. Não repetir efeitos nem exigir o estado anterior consumido. Autorrevogação não permite recuperação pela sessão encerrada. Persistência, concorrência e TTL foram especializadas por `IAS-DEC-059`; contrato HTTP permanece em 08.

**Origem:** Q32–35. **Impacto:** complementa DEC-025/026/037, sem escolher mecanismo físico.

### IAS-DEC-050 — Auditoria coordenada e contenção

Escrita administrativa ordinária só confirma com evento obrigatório durável coordenado; consulta auditável só entrega dados após preservar evento. Falha de coletor externo não bloqueia se evento já estiver durável no IAS.

Contenção obrigatória prioriza revogação persistível e recuperação durável de evidências conforme `IAS-DEC-060`. Se revogação não puder ser persistida, negar operações dependentes e não declarar conclusão. Não prometer recuperação garantida sem armazenamento durável. A fronteira de consistência está fixada em `IAS-DEC-054`; a contingência de Q74 foi especializada em `IAS-DEC-060` sem alterar essa fronteira. Não se aprova infraestrutura alternativa, memória de processo como fonte crítica ou outbox externa de integração por inferência. Preservar append-only, minimização e janela de tokens locais.

**Origem:** Q37–39. **Impacto:** complementa DEC-039 com política de falha; implementação permanece reservada.

### IAS-DEC-051 — Concessão operacional e atualização

Primeira concessão de capacidade sem administrador apto a delegá-la exige procedimento explícito fora da API, no mesmo executável, com configuração revisada, papéis/beneficiários identificados, validação e auditoria. Aplica-se também à ausência posterior de delegador. Não é efeito de repetir bootstrap nem bypass na API.

Atualização com novas capacidades administrativas exige atribuição explícita e conta apta com catálogo completo antes do tráfego atualizado; não conceder automaticamente ao papel inicial. Validar representação e consistência. Comandos, falhas, compatibilidade e retorno seguro permanecem Q70/79; sem CLI dedicada nem relaxamento de DEC-042.

**Origem:** Q21, Q27/28. **Impacto:** complementa DEC-014/038/042 e amplia escopo operacional explicitamente.

### IAS-DEC-052 — Autorização representável

Rejeitar integralmente, antes de confirmar, alteração que exceda o limite de representação dos tokens de qualquer conta afetada nos contextos pertinentes. Não truncar listas; validar também na emissão. Provisionamento/atualização seguem a mesma integridade. Na V1, todo access token JWT, humano ou de serviço, deve ter serialização compacta JWS final de no máximo **4096 bytes ASCII**: `base64url(header).base64url(payload).base64url(signature)`. A medição inclui header, claims, os dois separadores, assinatura e codificação compacta final; exclui `Bearer `, o nome do header `Authorization`, CRLF e demais headers HTTP. Antes do commit de qualquer alteração de autorização que possa exceder esse orçamento, calcular a representação final pertinente de todos os tokens afetados e rejeitar integralmente se `len(compact_jws) > 4096`. Nunca truncar papéis, capacidades ou claims obrigatórios. Revalidar também na emissão. Limites de headers de proxy/server pertencem a `11`; `13` valida executavelmente o valor, não o escolhe. Desempenho precisa ser demonstrado sem reduzir garantias.

**Origem:** Q31. **Impacto:** detalha obrigação de limitar tamanho em DEC-025.

### IAS-DEC-053 — Estado compartilhado da V1

**Estado:** aprovada.

Na V1, PostgreSQL será o único mecanismo obrigatório de estado compartilhado da instância. Uma instância poderá executar uma ou múltiplas réplicas substituíveis do processo IAS, sem afinidade de sessão como requisito de correção. Contas, credenciais, autorização atual, sessões, renovação, idempotência com efeito observável, auditoria obrigatória, rate limiting, falhas consecutivas, bloqueios temporários e qualquer estado CSRF que exija compartilhamento terão representação autoritativa ou durável no PostgreSQL conforme sua natureza.

Memória de processo poderá manter somente dados reconstruíveis ou otimizações não autoritativas. Sua perda não poderá reativar sessão ou credencial, permitir reutilização de renovação, apagar limite ou bloqueio, repetir efeito idempotente, alterar autorização nem eliminar auditoria obrigatória.

Chaves privadas, peppers e segredos operacionais permanecerão em mecanismo externo de segredos conforme `IAS-DEC-031` e `IAS-DEC-038`. Essa separação não transforma memória local em fonte alternativa. Redis, cache distribuído e fila não são dependências obrigatórias da V1. A eventual introdução posterior de outro mecanismo compartilhado exigirá evidência, decisão formal e revisão de disponibilidade, recuperação e operação.

**Origem:** Q59, aprovada expressamente em 2026-09-22.  
**Impacto:** especializa `IAS-DEC-005`, `IAS-DEC-018`, `IAS-DEC-029`, `IAS-DEC-033`, `IAS-DEC-036`, `IAS-DEC-039` e `IAS-DEC-040`; a representação física permanece em 07.

### IAS-DEC-054 — Fronteira interna de consistência

**Estado:** aprovada.

Cada operação do IAS coordenará em uma única transação local PostgreSQL todos os efeitos internos obrigatórios que componham sua efetivação. Conforme a operação, essa fronteira incluirá estado principal, autoridade atual, estado dos alvos, preservação do último administrador completo, versões de autorização, revogações, sessões e renovação, limites simultâneos, idempotência e evento obrigatório de auditoria.

Se qualquer efeito obrigatório falhar, a operação não retornará sucesso e não confirmará alteração interna parcial. Segunda leitura isolada não substitui coordenação concorrente. O nível de isolamento, bloqueios, constraints, SQL, retries e tratamento de deadlocks serão definidos em 07 e 10 sem reduzir esta garantia.

Não haverá transação distribuída com o banco da aplicação consumidora, observabilidade externa ou mecanismo de segredos. Eventos já duráveis no IAS permitem exportação posterior; falha do coletor externo não desfaz a operação. Integrações com segredos ou material criptográfico usarão preparação e ativação segura, sem anunciar estado ativo ou sucesso antes dos efeitos obrigatórios. O protocolo operacional será detalhado em 11.

**Origem:** Q62, aprovada expressamente em 2026-09-22.  
**Impacto:** concretiza arquiteturalmente `IAS-DEC-035`, `IAS-DEC-049` e `IAS-DEC-050`; a concretização transacional permanece em 07, 10, 11 e 12.

### IAS-DEC-055 — Proteção distribuída contra abuso com falha fechada

**Estado:** aprovada.

Rate limiting, falhas consecutivas e bloqueios temporários usarão estado compartilhado no PostgreSQL e funcionarão de forma consistente entre réplicas. Nenhuma réplica poderá usar contador exclusivamente local como substituto autoritativo.

Quando um controle obrigatório não puder ser avaliado ou persistido, login, renovação e operações administrativas dependentes serão rejeitados de forma segura. A prontidão da instância será negativa, embora a disponibilidade do processo possa continuar positiva. APIs consumidoras poderão continuar validando localmente access tokens já emitidos enquanto válidos. JWKS somente poderá continuar disponível se o material público vigente estiver acessível de modo seguro, sem representar prontidão inexistente.

Informações encaminhadas sobre IP somente serão consideradas dentro de fronteira explicitamente configurada de proxies ou balanceadores confiáveis. Fora dela, prevalecerá o endereço observado na conexão. Headers, saltos confiáveis, spoofing, algoritmo de limitação e configuração operacional serão definidos em 09 e 11.

**Origem:** Q67, aprovada expressamente em 2026-09-22.  
**Impacto:** especializa `IAS-DEC-018`, `IAS-DEC-033`, `IAS-DEC-038` e `IAS-DEC-040`; preserva os limites quantitativos já aprovados.

### IAS-DEC-056 — Acesso ao PostgreSQL e migrations

**Estado:** aprovada. **Origem:** Q60, aprovada expressamente em 2026-09-22.

**Contexto:** `IAS-DEC-053` e `IAS-DEC-054` já fixam PostgreSQL como estado compartilhado obrigatório e a transação local como fronteira de efetivação; faltava definir a camada de acesso e a ferramenta de migrations.

**Decisão:** utilizar `pgx/v5` com `pgxpool` no runtime e `golang-migrate/migrate` para migrations versionadas. A persistência empregará SQL explícito e parametrizado, sem ORM como camada principal.

**Consequências:** transações, isolamento e locking serão controlados explicitamente; separar a ferramenta de migrations da biblioteca de runtime; documentar rollback quando tecnicamente seguro.

**Restrições:** SQL concreto, ordem de locks, nível final de isolamento, retries e tratamento de deadlocks pertencem a 07/10. A aprovação desta escolha não aprova schema ou implementação.

**Documentos impactados:** 01 e 06; detalhamento em 07/10. **Revisão:** substituição da stack exige nova aprovação canônica expressa.

### IAS-DEC-057 — Representações físicas fundamentais

**Estado:** aprovada. **Origem:** Q61, aprovada expressamente em 2026-09-22.

**Contexto:** a modelagem conceitual define identidade estável e opaca, mas a baseline física para 07 ainda não havia sido aprovada.

**Decisão:** identificadores internos serão UUIDv7 gerados pela aplicação e persistidos como `uuid` no PostgreSQL. Timestamps persistentes usarão `timestamptz` e serão tratados conceitualmente como UTC. A integridade relacional será expressa por constraints explícitas, incluindo `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `CHECK`, índices, índices parciais e unicidade composta conforme aplicável.

**Consequências:** identificadores externos permanecem opacos; não utilizar `bigint` sequencial como identificador público; não criar foreign key entre bancos do IAS e da aplicação consumidora. Estados derivados não ganham coluna persistida apenas por conveniência. A condição de `ServiceCredential` corrente terá garantia estrutural, não booleano genérico sem invariante.

**Restrições:** tabelas, colunas, constraints e índices concretos pertencem a 07; 03 permanece conceitual/lógico. Esta decisão não aprova schema físico completo.

**Documentos impactados:** 01, 03 e 06; concretização em 07. **Revisão:** alteração da baseline exige nova aprovação canônica expressa.

### IAS-DEC-058 — Rotação na alteração própria de senha

**Estado:** aprovada. **Origem:** Q52, parcela necessária a 07 aprovada expressamente em 2026-09-22.

**Contexto:** a política preserva a sessão autora da alteração autenticada da própria senha e revoga as demais sessões exigidas; a efetivação do membro de renovação precisava de fronteira atômica explícita.

**Decisão:** na mesma transação PostgreSQL de `IAS-DEC-054`, coordenar atualização do verificador, preservação da `Session` autora e da mesma `RefreshTokenFamily`, consumo do membro corrente, criação de exatamente um sucessor vinculado ao predecessor, revogação das demais sessões exigida pela política e auditoria obrigatória.

**Consequências:** nunca haverá dois sucessores válidos do mesmo predecessor nem intervalo confirmado com dois membros utilizáveis na mesma família. Falha em efeito obrigatório impede confirmação parcial e sucesso.

**Restrições:** SQL, locks e retries ficam em 07/10; entrega HTTP do novo refresh token e recuperação após perda da resposta depois do commit ficam em 08/10. Não se altera a política de sessões.

**Documentos impactados:** 01–06; detalhamento em 07/08/10. **Revisão:** mudança da fronteira ou dos invariantes exige nova aprovação canônica expressa.

### IAS-DEC-059 — Persistência idempotente

**Estado:** aprovada. **Origem:** Q64, persistência, concorrência e TTL aprovados expressamente em 2026-09-22.

**Contexto:** `IAS-DEC-049` já exige recuperação sob autoridade atual e proíbe repetição de efeitos; faltava a representação persistente básica.

**Decisão:** manter registro durável de idempotência com identificador interno UUIDv7, sem prejuízo da unicidade lógica de solicitante, operação e chave durante a validade, fingerprint seguro da requisição, estado de processamento, resultado ou referência mínima para recuperação e instantes de criação, conclusão e expiração. A chave poderá ter representação segura. O TTL padrão é 24 horas. Reserva e conclusão concorrentes serão coordenadas com os efeitos obrigatórios para que requisições simultâneas não dupliquem efeitos.

**Consequências:** recuperar resultado exige identidade, sessão e autorização atuais aplicáveis; chave não é credencial nem autorização; perda de autoridade pode impedir recuperação; autorrevogação não permite replay pela sessão encerrada. O registro não persiste senha, verificador, tokens completos, cookie, segredo de cliente, chave privada, material equivalente ou corpo HTTP completo indiscriminado.

**Restrições:** endpoints, códigos, replay/conflito/andamento e formato de respostas ficam em 08; aspectos criptográficos do fingerprint em 09; schema e coordenação concreta em 07. Configurabilidade futura do TTL requer limites seguros e decisão correspondente.

**Documentos impactados:** 01–06; detalhamento em 07–09. **Revisão:** mudança de escopo, prazo padrão ou garantias exige nova aprovação canônica expressa.

### IAS-DEC-060 — Contingência durável de auditoria

**Estado:** aprovada. **Origem:** Q74, mecanismo durável de contingência aprovado expressamente em 2026-09-22.

**Contexto:** uma contenção de segurança pode ser persistível quando o caminho normal de auditoria falha, desde que PostgreSQL ainda consiga confirmar escrita durável.

**Decisão:** nessa situação específica, persistir efeito de segurança/revogação e registro mínimo de contingência no próprio PostgreSQL, na mesma transação. O registro comportará identificador UUIDv7, tipo e resultado da contenção, ator e alvo conhecidos, sessão quando aplicável, `request_id`, instante UTC, correlação, metadados mínimos não sensíveis, estado e instante de reconciliação quando houver.

**Consequências:** o registro é evidência durável mínima, não segunda infraestrutura de auditoria. Se PostgreSQL não confirmar escrita, não há fallback persistente na V1: não declarar revogação concluída nem evidência recuperável; operações dependentes falham de modo fechado e readiness é negativa.

**Restrições:** memória, arquivo local, coletor externo, Redis, broker, fila ou outbox externo não substituem a transação. Tabela/colunas ficam em 07; reconciliação, retenção, acesso, pseudonimização, operação e exportação em 12. Reconciliação não reescreve silenciosamente eventos append-only.

**Documentos impactados:** 01, 02, 03, 04, 05 e 06; detalhamento em 07/12. **Revisão:** mudança do mecanismo ou da garantia exige nova aprovação canônica expressa.

### Impactos, alternativas e compatibilidade

| Fonte examinada | Decisões desta rodada |
|---|---|
| IAS-DEC-006, IAS-DEC-030 | IAS-DEC-044 amplia destino humano para administração; preserva baselines. |
| IAS-DEC-013, IAS-DEC-014 | IAS-DEC-043/045/047/048/051 ampliam e delimitam administração e operação. |
| IAS-DEC-024 | IAS-DEC-043/045/047 restringem ciclo e definem delegação/metadados/inativos. |
| IAS-DEC-025, IAS-DEC-026 | IAS-DEC-044/045/049/052 fixam cálculo, autoridade, versão e representação. |
| IAS-DEC-037 | IAS-DEC-049 exige autorização atual para recuperar resultado. |
| IAS-DEC-038, IAS-DEC-042 | IAS-DEC-051 separa bootstrap, concessão intencional e atualização. |
| IAS-DEC-039 | IAS-DEC-048/050 fixam leitura auditada e durabilidade/contingência. |
| IAS-DEC-036, IAS-DEC-053/054 | IAS-DEC-056 fixa biblioteca, pool, migrations e SQL explícito sem alterar a fronteira transacional. |
| IAS-DEC-019, IAS-DEC-035 | IAS-DEC-057 fixa a baseline física sem transformar identificadores externos em sequenciais nem criar FK entre bancos. |
| IAS-DEC-022, IAS-DEC-029, IAS-DEC-054 | IAS-DEC-058 fixa a rotação atômica da alteração própria, preservando sessão autora e família. |
| IAS-DEC-037, IAS-DEC-049, IAS-DEC-054 | IAS-DEC-059 fixa persistência, concorrência e TTL; autoridade atual permanece obrigatória. |
| IAS-DEC-039, IAS-DEC-050, IAS-DEC-054 | IAS-DEC-060 fixa evidência contingencial no PostgreSQL sem criar estado compartilhado adicional. |

As alternativas consideradas e respostas expressas estão no registro: agrupamento versus granularidade, delegação irrestrita versus limitada, administrador mínimo/coletivo versus completo, token amplo versus projeção, auditoria posterior versus coordenada, manutenção versus proibição de vínculos inativos. Os riscos assumidos são concentração administrativa, custo de mudanças amplas, dependência de auditoria e intervenção operacional para primeira concessão. Não há evidência de desempenho ou prontidão produtiva decorrente da aprovação documental.

**Documentos afetados:** 01–06 nesta sincronização; 07–13, backlog, plano mestre e README conforme seu detalhamento futuro. Não há código de produto neste workspace. Contratos/migrations futuros devem preservar DEC-042, evitar concessão silenciosa e não restaurar segredos revogados. Revisão dessas regras exige aprovação expressa e registro conforme seção 9. Entre Q46–Q79, Q52, Q59–Q62, Q64, a parcela arquitetural de Q67, Q71 e Q74 foram resolvidas pelas decisões correspondentes; as demais questões preservam seus encaminhamentos.

## 8. Estado das pendências originais

A classificação abaixo substitui o catálogo de pendências da versão `1.0.0`. **Resolvida** significa que existe decisão canônica vigente. **Adiada** significa que o item está fora da V1 e exigirá decisão antes de ser implementado. **Parcialmente resolvida** significa que a V1 está definida, mas o desenho da capacidade futura permanece aberto.

| ID | Situação | Resolução canônica |
|---|---|---|
| `IAS-PEND-001` | Resolvida | `IAS-DEC-013` |
| `IAS-PEND-002` | Resolvida | `IAS-DEC-014` |
| `IAS-PEND-003` | Resolvida para a V1 | `IAS-DEC-015` |
| `IAS-PEND-004` | Resolvida no nível de requisitos | `IAS-DEC-013` a `IAS-DEC-042` |
| `IAS-PEND-005` | Resolvida | `IAS-DEC-019` |
| `IAS-PEND-006` | Resolvida | `IAS-DEC-019` |
| `IAS-PEND-007` | Resolvida para a V1 | `IAS-DEC-020` |
| `IAS-PEND-008` | Adiada | `IAS-DEC-020` e `IAS-DEC-023` |
| `IAS-PEND-009` | Adiada | `IAS-DEC-013`, `IAS-DEC-019` e `IAS-DEC-023` |
| `IAS-PEND-010` | Adiada | `IAS-DEC-013` e `IAS-DEC-020` |
| `IAS-PEND-011` | Resolvida | `IAS-DEC-021` |
| `IAS-PEND-012` | Adiada | `IAS-DEC-022` e `IAS-DEC-023` |
| `IAS-PEND-013` | Adiada | `IAS-DEC-022` |
| `IAS-PEND-014` | Adiada | `IAS-DEC-013` e `IAS-DEC-022` |
| `IAS-PEND-015` | Resolvida para a V1 | `IAS-DEC-023` |
| `IAS-PEND-016` | Resolvida | `IAS-DEC-023` |
| `IAS-PEND-017` | Resolvida para a V1 | `IAS-DEC-024` |
| `IAS-PEND-018` | Resolvida | `IAS-DEC-025` |
| `IAS-PEND-019` | Resolvida | `IAS-DEC-025` e `IAS-DEC-028` |
| `IAS-PEND-020` | Parcialmente resolvida | `IAS-DEC-026`; introspecção e reautenticação adiadas |
| `IAS-PEND-021` | Resolvida | `IAS-DEC-027` |
| `IAS-PEND-022` | Resolvida | `IAS-DEC-028` |
| `IAS-PEND-023` | Resolvida | `IAS-DEC-028` |
| `IAS-PEND-024` | Resolvida | `IAS-DEC-029` |
| `IAS-PEND-025` | Resolvida | `IAS-DEC-029` |
| `IAS-PEND-026` | Resolvida | `IAS-DEC-029` |
| `IAS-PEND-027` | Resolvida | `IAS-DEC-032` |
| `IAS-PEND-028` | Resolvida | `IAS-DEC-030` |
| `IAS-PEND-029` | Resolvida | `IAS-DEC-031` |
| `IAS-PEND-030` | Adiada | `IAS-DEC-026` e `IAS-DEC-031` |
| `IAS-PEND-031` | Adiada | `IAS-DEC-026` e `IAS-DEC-031` |
| `IAS-PEND-032` | Adiada | `IAS-DEC-026` |
| `IAS-PEND-033` | Resolvida para a V1 | `IAS-DEC-032` |
| `IAS-PEND-034` | Resolvida | `IAS-DEC-034` |
| `IAS-PEND-035` | Resolvida para a V1 | `IAS-DEC-035` |
| `IAS-PEND-036` | Parcialmente resolvida | `IAS-DEC-035`; reconciliação automatizada adiada |
| `IAS-PEND-037` | Parcialmente resolvida | `IAS-DEC-028` e `IAS-DEC-035`; detalhamento permanece especializado |
| `IAS-PEND-038` | Adiada | `IAS-DEC-035` |
| `IAS-PEND-039` | Resolvida | `IAS-DEC-036` |
| `IAS-PEND-040` | Parcialmente resolvida | PostgreSQL em `IAS-DEC-036`; biblioteca e ferramenta de migrations permanecem especializadas |
| `IAS-PEND-041` | Pendente de detalhamento | `03-entidades-e-relacionamentos.md` e `07-esquema-do-banco.md` |
| `IAS-PEND-042` | Resolvida no nível de baseline | `IAS-DEC-037`; schemas completos permanecem especializados |
| `IAS-PEND-043` | Resolvida no nível de baseline | `IAS-DEC-042` |
| `IAS-PEND-044` | Adiada | `IAS-DEC-013` |
| `IAS-PEND-045` | Resolvida | `IAS-DEC-033` |
| `IAS-PEND-046` | Pendente de detalhamento | Baselines em `IAS-DEC-021`, `IAS-DEC-029` a `IAS-DEC-033`; modelo completo em `09-seguranca-e-ameacas.md` |
| `IAS-PEND-047` | Resolvida no nível de baseline | `IAS-DEC-039` |
| `IAS-PEND-048` | Resolvida no nível de baseline | `IAS-DEC-039` |
| `IAS-PEND-049` | Resolvida no nível de baseline | `IAS-DEC-039` e `IAS-DEC-040` |
| `IAS-PEND-050` | Resolvida no nível de baseline | `IAS-DEC-038` |
| `IAS-PEND-051` | Resolvida para a V1 | `IAS-DEC-038` |
| `IAS-PEND-052` | Resolvida no nível de metas | `IAS-DEC-018` e `IAS-DEC-041` |
| `IAS-PEND-053` | Resolvida no nível de estratégia | `IAS-DEC-041` |
## 9. Governança das decisões

### 9.1 Aprovação

Uma decisão passa a ser canônica somente quando:

1. seu problema e seu escopo estiverem explícitos;
2. as alternativas relevantes tiverem sido avaliadas;
3. os impactos de produto, arquitetura, segurança e operação estiverem registrados;
4. suas dependências e documentos afetados estiverem identificados;
5. houver aprovação expressa do responsável pelo projeto;
6. a decisão for registrada neste documento.

### 9.2 Alteração

Uma decisão canônica não poderá ser alterada silenciosamente por código, requisito, contrato, backlog ou documento especializado.

Uma proposta de alteração deverá registrar:

- decisão afetada;
- motivo da mudança;
- evidências;
- alternativas consideradas;
- impacto nos documentos e na implementação;
- compatibilidade e migração;
- riscos;
- aprovação expressa.

### 9.3 Revogação ou substituição

Uma decisão revogada não deverá ser apagada do histórico. Ela deverá receber estado explícito e indicar:

- decisão substituta, quando houver;
- data ou versão da mudança;
- justificativa;
- impacto de migração;
- documentos e implementações afetados.

### 9.4 Divergências

Quando um documento ou implementação contradizer uma decisão canônica:

1. o trabalho no módulo afetado deverá ser interrompido;
2. a divergência deverá ser identificada com evidências;
3. o impacto deverá ser avaliado;
4. a decisão canônica deverá prevalecer até eventual alteração aprovada;
5. a correção deverá ser registrada nos arquivos afetados.

### 9.5 Numeração

- Decisões canônicas utilizam `IAS-DEC-NNN`.
- Decisões pendentes utilizam `IAS-PEND-NNN` apenas para rastreamento.
- Identificadores não deverão ser reutilizados.
- Uma decisão substituta deverá receber novo identificador e referenciar a anterior.


### IAS-DEC-061 — Recuperação administrativa emergencial

**Estado:** aprovada.

A recuperação administrativa emergencial é mecanismo excepcional de último recurso, distinto de bootstrap, administração normal e primeira concessão operacional. Ela somente poderá ser iniciada quando não existir caminho administrativo ordinário, legítimo e efetivamente utilizável capaz de restabelecer o controle necessário da instância. Mera conveniência, dificuldade operacional ou preferência pelo mecanismo emergencial não satisfaz essa precondição.

A recuperação possui duas modalidades conservadoras e ordenadas:

1. **recuperar uma conta administrativa existente**, preferencialmente, quando a conta já estiver em `account_status` apto e puder receber novo material seguro sem transição de estado proibida;
2. **criar uma nova conta administrativa de recuperação**, somente quando a primeira modalidade for impossível ou insegura e as demais precondições do recovery estiverem satisfeitas.

A recuperação **não** executa `Account.disabled → active`. Credencial comprometida, revogada, substituída ou de confiança perdida não é reativada nem reutilizada; a recuperação de conta existente estabelece novo material seguro segundo a política vigente. A criação de nova conta não estabelece categoria permanente de superusuário e não concede capacidades arbitrárias da aplicação: restaura somente autoridade administrativa compatível com o catálogo vigente e necessária ao controle legítimo da instância.

Uma recuperação confirmada estabelece nova fronteira de confiança administrativa. Deve revogar as sessões administrativas existentes e invalidar ou substituir material administrativo anterior que não possa permanecer confiável. Sessões normais não são revogadas apenas pela ocorrência do recovery, salvo quando outro invariante aprovado exigir a revogação. `authorization_version` continua obedecendo `IAS-DEC-044`: somente muda quando R ou E efetivamente mudar.

A operação exige acesso operacional privilegiado, configuração ou manifesto explícito e revisável, material secreto por mecanismo seguro quando aplicável, validação do estado autoritativo atual, precondições específicas, efeitos mínimos necessários, auditoria obrigatória e efetivação coordenada sem sucesso parcial. O procedimento deve falhar fechado diante de precondição não comprovada, concorrência que torne a intenção inválida ou impossibilidade de confirmar os efeitos obrigatórios.

O recovery não pode ser usado para alterar regras de domínio, restaurar segredos antigos, contornar autoridade administrativa ordinária disponível, substituir a primeira concessão operacional de `IAS-DEC-051` nem repetir o bootstrap de `IAS-DEC-038`. Sintaxe de comandos, locks, repetição segura, tratamento de falha, material operacional e detalhes de execução pertencem a `11-provisionamento-e-configuracao.md`; eventos e retenção a 12; evidência executável a 13.

**Origem:** Q71, resolvida por deliberação humana expressa em 2026-09-26 na rodada preparatória do documento 11 (Q06, Q14–Q17).  
**Impacto:** especializa `IAS-DEC-038`, `IAS-DEC-046`, `IAS-DEC-049`, `IAS-DEC-050`, `IAS-DEC-051` e `IAS-DEC-054`; fecha a política transversal de recovery sem autorizar `disabled → active` nem implementação.

---

## 10. Rastreabilidade para o documento-base

| Decisão | Seções principais de origem no documento-base |
|---|---|
| `IAS-DEC-001` | 1, 4, 5 e 34 |
| `IAS-DEC-002` | 2, 6, 9, 10, 32, 33 e 34 |
| `IAS-DEC-003` | 7, 26, 33 e 34 |
| `IAS-DEC-004` | 9, 10, 13.4, 20, 21 e 34 |
| `IAS-DEC-005` | 12, 13.1, 16, 17, 18, 19, 22, 24 e 34 |
| `IAS-DEC-006` | 12, 13.2, 15, 16, 17, 26 e 34 |
| `IAS-DEC-007` | 12, 13.2, 14, 15, 17, 21 e 34 |
| `IAS-DEC-008` | 12, 13.3, 15, 17, 18, 22 e 34 |
| `IAS-DEC-009` | 12, 13.4, 14, 19, 21 e 34 |
| `IAS-DEC-010` | 6.5, 20, 21, 22 e 34 |
| `IAS-DEC-011` | 1, 5.3, 11, 23, 25, 30, 31, 32 e 34 |
| `IAS-DEC-012` | 7, 9.2, 10, 16, 23.3, 33 e 34 |
| `IAS-DEC-013` a `IAS-DEC-042` | Deliberações aprovadas em `01-requisitos-consolidados.md`, originalmente identificadas como `IAS-REQ-DEC-001` a `IAS-REQ-DEC-030` |

---

## 11. Itens deliberadamente não promovidos a decisão

Os seguintes conteúdos permanecem sem especificação implementável para a V1:

- exemplos de papéis como `student`, `instructor`, `admin` e `super_admin`;
- formato YAML de configuração;
- cadastro público, convites, aprovação e verificação de identificadores;
- recuperação autônoma, senha temporária e troca obrigatória;
- MFA e provedores externos;
- introspecção e reautenticação;
- atribuição direta de capacidades a contas;
- eventos externos, outbox e reconciliação automatizada;
- SDK, middleware, CLI dedicada e painel administrativo;
- taxonomias, contratos e fluxos internos das capacidades futuras adiadas.

Esses itens não poderão orientar implementação antes de decisão formal na versão em que forem incluídos.

---

## 12. Critérios de manutenção da validade canônica

Este documento permanece apto a exercer sua precedência canônica enquanto:

- as decisões preservarem suas fontes aprovadas, com revisões posteriores expressamente rastreadas;
- nenhuma proposta ou exemplo tiver sido transformado em requisito sem aprovação;
- as consequências e restrições forem compatíveis com as decisões de origem;
- o estado das pendências refletir as decisões vigentes e os adiamentos aprovados;
- a hierarquia e a governança documental forem aprovadas;
- divergências em relação ao documento-base deverão ser rastreáveis a decisões posteriores aprovadas;
- revisões semânticas continuarem sujeitas à aprovação expressa do responsável pelo projeto.

---

## 13. Gate histórico de continuidade

No momento da aprovação original deste fluxo, o próximo documento previsto era:

```text
02-casos-de-uso-e-atores.md
```

Historicamente, o gate para `02-casos-de-uso-e-atores.md` foi liberado mediante:

1. consolidação da proposta histórica que originou IAS-DEC-001 a IAS-DEC-012;
2. aprovação de `01-requisitos-consolidados.md`;
3. promoção das decisões `IAS-REQ-DEC-001` a `IAS-REQ-DEC-030` para `IAS-DEC-013` a `IAS-DEC-042`;
4. classificação das pendências originais como resolvidas, adiadas, parcialmente resolvidas ou pendentes de detalhamento.

Esse gate histórico foi cumprido e permanece registrado apenas para rastreabilidade; não representa o próximo passo vigente do projeto.

Nenhuma escolha de tecnologia, contrato público ou implementação deverá ser iniciada com base em uma decisão ainda pendente.

## 14. Continuidade vigente após a rodada

Os gates históricos permanecem registrados. A rodada de autorização foi promovida em 4.0.0 e a sincronização de 01–04 precedeu a revisão final do 05. O documento `05-modelo-de-autorizacao.md` foi formalmente aprovado na versão `1.0.0`, em 2026-09-21. Em 2026-09-22, Q59 e Q62, bem como a parcela arquitetural de Q67, foram promovidas em `IAS-DEC-053` a `IAS-DEC-055`, liberando a elaboração de 06. Após revisão completa, o responsável pelo projeto aprovou expressamente `06-arquitetura-e-integracoes.md` v1.0.0 e liberou historicamente a elaboração documental de 07. Esta rodada acrescentou `IAS-DEC-056` a `IAS-DEC-060` e exige revisão humana da sincronização 00–06 antes de posterior autorização para elaborar 07. Q52 está resolvida na parcela transacional; entrega e recuperação HTTP ficam em 08/10. Q64 está resolvida quanto a persistência, concorrência e TTL; contrato HTTP em 08 e fingerprint em 09. Q74 está resolvida quanto ao mecanismo durável; schema em 07 e operação em 12. As demais questões não deliberadas permanecem encaminhadas. Implementação não autorizada; schema físico ainda não aprovado.
