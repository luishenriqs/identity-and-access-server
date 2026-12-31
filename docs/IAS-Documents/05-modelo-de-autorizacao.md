# Identity and Access Server — IAS

## Modelo de autorização

**Versão:** `1.3.0-proposta`  
**Estado:** Aprovado  
**Data:** 2026-09-25  
**Data de aprovação histórica anterior:** 2026-09-21  
**Pré-requisito histórico da aprovação:** documentos 00 a 04 aprovados e sincronizados; 04 versão `2.0.0`  
**Fontes da aprovação:** 00 `4.0.1`; 01 `2.0.1`; 02 `2.0.1`; 03 `2.0.1`; 04 `2.0.0`; `historico/rodada-autorizacao-2026-09/rodada-de-decisoes-05.md`; `historico/rodada-autorizacao-2026-09/rodada-de-decisoes-05-analise.md`  
**Escopo:** autorização estrutural humana e administrativa da V1, fronteira com serviço e domínio, concessões, consultas, projeções, efeitos e critérios documentais de aceite

**Revisão editorial pós-aprovação do 05:** 2026-09-21 — continuidade, gate e rastreabilidade atualizados; versão documental e conteúdo técnico preservados.

**Registro da aprovação coordenada — 2026-09-25:** aprovado o conteúdo integral desta versão na baseline 01–10, sem alteração técnica. O identificador de versão revisado, inclusive o sufixo `-proposta`, é preservado para rastreabilidade e não indica o estado atual. Menções à proposta, à revisão ou à aprovação pendente nos registros anteriores documentam o ciclo encerrado; o estado vigente é **Aprovado**, conforme `10` §14.4. A aprovação abrange as especializações técnicas revisadas, sem reclassificá-las retroativamente como decisões humanas da rodada preparatória.

**Pacote final de sincronização — 2026-09-25:** Q01 foi incorporada em 01–09; Q07 em 08; CSRF e digest de refresh em 07/09. TTL de serviço e `expires_in` preservados. Esta versão está **Aprovada** por autorização expressa do responsável pelo projeto em 2026-09-25, após conclusão da revisão técnica independente com aprovação recomendada, conforme informado pelo responsável. A aprovação humana coordenada de 01–10 estabelece sua vigência documental conjunta; implementação não autorizada. Versões e evidências em `10` §§14.4–14.7.

### Histórico

| Versão | Data | Alteração |
|---|---|---|
| `1.3.0-proposta` | 2026-09-25 | IAS-REV-GLOBAL-001–005: Q46 encerrada por Q01; capacidades e autoridade preservadas. Proposta sujeita a nova revisão global e aprovação humana coordenada; sem autorização de implementação. |
| `1.2.0` | 2026-09-23 | 08-R6 pós-revisão independente: promoção normativa expressamente aprovada pelo responsável de 4096 bytes e método de medição em §11.2; não constitui aprovação de implementação nem aprovação de 08. |
| `1.1.1` | 2026-09-22 | Correção editorial do estado da versão, dos marcos de validação e da remissão à concretização transacional; modelo preservado. |
| `1.1.0` | 2026-09-22 | Sincronização normativa de idempotência e contingência com `IAS-DEC-059/060`; reservas e gate pré-07 atualizados, modelo de autorização preservado. |
| `1.0.3` | 2026-09-22 | Sincronização exclusivamente editorial da aprovação de 06 v1.0.0 e do gate de elaboração documental de 07; modelo de autorização preservado. |
| `1.0.2` | 2026-09-22 | Correção exclusiva de metadados e rastreabilidade após 1.0.1; modelo de autorização preservado. |
| `1.0.1` | 2026-09-22 | Sincronização editorial de Q59, Q62, Q67 e do gate 06/07; regras de autorização preservadas. |
| `1.0.0` | 2026-09-21 | Aprovação formal após revisão cruzada final contra 00–04; sem divergência material; Q1–Q45/Q80/Q81 consolidadas; Q46–Q79 preservadas como reservas especializadas naquele marco. |
| `0.2.0` | 2026-09-21 | Candidata à aprovação após sincronização de 00–04 e incorporação expressa de Q80/Q81; REV-05-001/002/003 encerradas; reservas técnicas Q46–Q79 preservadas. |
| `0.1.0` | 2026-09-21 | Primeira proposta após análise das 45 respostas; catálogo de 21 capacidades; sincronização normativa e duas clarificações de regra explicitamente pendentes. |

## 1. Autoridade e limites

Este documento detalha a autorização estrutural da V1 a partir das fontes normativas já sincronizadas. As escolhas Q1–Q45, Q80 e Q81 foram promovidas para `IAS-DEC-043` a `IAS-DEC-052` e requisitos correspondentes; portanto, esta versão não depende do registro de trabalho como fonte de precedência.

O modelo não define tabelas, bibliotecas, rotas, códigos HTTP, cookies ou escopos internos de serviço; aplica o limite numérico de token de `IAS-DEC-052`. Não autoriza implementação de reativação, recuperação autônoma, introspecção, reautenticação, negações de capacidades, herança, curingas ou concessão direta à conta.

**Estado atual:** **Aprovado** em 2026-09-25 na baseline documental coordenada 01–10; vigência conjunta conforme `10` §14.4. Os registros de aprovações anteriores permanecem históricos; implementação não autorizada.

Neste texto, “deverá” expressa requisito normativo detalhado a partir de fontes superiores aprovadas. A versão `1.0.0` foi **Aprovada** por autorização expressa do responsável pelo projeto após revisão cruzada final. As versões `1.0.1`–`1.0.3` atualizaram estado arquitetural, metadados e continuidade; `1.1.0` sincronizou idempotência e contingência aprovadas em `IAS-DEC-059/060`; `1.1.1` corrige rastreabilidade e redação. Essas revisões preservam a aprovação formal e o modelo de autorização, sem constituir nova aprovação humana ou aprovação de implementação.

## 2. Princípios preservados

- Uma instância por aplicação; não há tenant ou autorização entre instâncias.
- Conta possui papéis; papéis agrupam capacidades; capacidades ativas de papéis ativos produzem concessões.
- Papel não concede bypass pelo nome. Nem o papel inicial nem a posse de uma capacidade de gestão equivale a autoridade ilimitada.
- Chaves da aplicação são opacas para o IAS: `courses.read` não o autoriza a avaliar matrícula ou propriedade.
- A aplicação combina token válido, capacidade exigida, políticas aplicáveis e regra de domínio.
- IAS verifica estado atual em operações administrativas; API consumidora valida localmente seus tokens.
- Direitos de domínio não expiram com a sessão.

**Base:** `IAS-DEC-001`–`004`, `007`, `012`, `024`–`026`, `043`–`045`; `IAS-REQ-FUN-059`–`061`.

## 3. Vocabulário e cálculo

Considere uma conta `u`, um papel `r` e uma operação candidata `op`:

```text
R(u) = papéis ativos com vínculo AccountRole presente para u
C(r) = capacidades ativas com vínculo RoleCapability presente para r
E(u) = união de C(r) para todos os r em R(u), sem duplicatas
I = conjunto das 21 chaves administrativas reconhecidas pelo produto
A(u) = E(u) ∩ I
D(u) = E(u) − I
```

`E(u)` descreve concessões estruturais, não a aptidão da conta para usá-las. Conta desabilitada não autentica nem renova, mesmo que os vínculos existam. Bloqueio temporário de login não apaga papéis. Valores desconhecidos sob o namespace reservado são configuração inválida, não capacidades da aplicação.

Uma capacidade exigida é comparada por chave exata. Não há interpretação de prefixos como concessão, expansão de `*`, hierarquia de papéis, negação prioritária ou atribuição direta. Desativação não remove fisicamente vínculos. Elementos inativos não produzem concessões novas e não podem receber novas associações que dependam de disponibilidade.

Para comparar efeitos, calcular `R_antes`, `R_depois`, `E_antes` e `E_depois` sobre uma visão coerente do estado. O conjunto de contas efetivamente afetadas por autorização é aquele em que `R` ou `E` muda. Isso inclui perda de papel mesmo quando outro papel preserva suas capacidades.

**Base:** 03, seção 9; 04, seção 9; `IAS-DEC-044`; `IAS-REQ-FUN-063`–`065`.

## 4. Identificadores e catálogos

| Elemento | Regra |
|---|---|
| `Role.name` | ASCII, `[a-z][a-z0-9_]{0,63}`; nome técnico de 1 a 64 caracteres. |
| `Capability.key` | Um ou mais segmentos que correspondem a `[a-z][a-z0-9_]*`, separados por ponto; comprimento total entre 1 e 128 caracteres. |
| Namespace | Primeiro segmento `ias` reservado ao produto; não aceitar chave local `ias` ou `ias.*` fora do catálogo exato. |
| Comparação | Exata; maiúsculas, espaços ou caracteres inválidos são rejeitados, não normalizados silenciosamente. |
| Unicidade | Separada por catálogo, incluindo definições inativas. |
| Alteração | Nome/chave imutáveis. Descrições podem ser editadas conforme seção 6 e `IAS-DEC-047`. |

Descrições admitem Unicode, português e espaços. Seus limites de tamanho pertencem ao contrato posterior. Não são política executável. Não existe exclusão física administrativa na V1, nem reativação. Nomes de papéis não são obrigatoriamente `admin` ou `super_admin`; o papel inicial é configurado com capacidades explícitas.

O produto controla definições e descrições das capacidades administrativas. A instância pode associá-las a papéis dentro de sua autoridade, mas não criar, renomear, desativar, excluir ou editar as definições reservadas. Capacidades da aplicação têm criação, consulta, desativação e edição de descrição nas condições aprovadas.

**Base:** `IAS-DEC-024`, `IAS-DEC-043`, `IAS-DEC-047`; `IAS-REQ-FUN-059`, `066`, `073`.

## 5. Contextos e projeções de tokens

| Contexto | Admissão específica | Destino do token | Capacidades projetadas |
|---|---|---|---|
| Normal | Conta e credencial aptas; pode não haver capacidade efetiva | API consumidora configurada | `D(u)` |
| Administrativo | Contexto solicitado explicitamente e `A(u)` não vazio, além da aptidão para login | Exclusivamente IAS administrativo | `A(u)` |

A forma contratual do pedido e os identificadores de audiência permanecem em 08. Um pedido do cliente não estabelece autoridade. Sessão normal não executa operações administrativas, mesmo quando a conta possui capacidades `ias.`. Concessão posterior não muda a categoria de uma sessão. Iniciar administração exige novo login e nova sessão; não é grant de reautenticação.

As sessões dos dois contextos contam para o teto global de cinco, incluindo subteto de duas administrativas. Prazos, persistência e revogação seguem 00/04; não são redefinidos aqui. Coexistência de cookies no navegador permanece Q49.

Para um contexto `x`, seja `P(u,x)` o conjunto de capacidades projetadas da tabela. A lista de papéis emitida é:

```text
roles(u,x) = { r em R(u) | C(r) ∩ P(u,x) não é vazio }
capabilities(u,x) = P(u,x)
```

Listas são ordenadas deterministicamente por seus identificadores ASCII e sem duplicatas. Papel misto pode aparecer nos dois contextos, mas apenas as capacidades pertinentes são emitidas. Seu nome não concede as demais capacidades. Papel vazio não aparece no token. Token normal de conta sem concessões pode conter ambas as listas vazias.

Tokens continuam sujeitos a validação criptográfica e temporal, `typ`, algoritmo permitido, `kid`, emissor, audiência, identificadores e claims obrigatórios da baseline. Os valores contratuais que distinguirão tokens humanos e de serviço serão definidos em 08/09. Não aceitar token de destino distinto por possuir uma chave administrativa em seu conteúdo.

No IAS, claims não substituem consulta ao estado atual. Na consumidora, não exigir comparação remota de `authorization_version` ou introspecção na V1. Tokens já emitidos conservam sua janela de validade conforme a política temporal aprovada; alterações não produzem invalidação retroativa instantânea no consumidor.

**Base:** `IAS-DEC-006`, `007`, `025`–`032`, `044`; `IAS-REQ-FUN-063`–`065`; sincronização concluída em 00–04.

## 6. Catálogo administrativo e operações

Cada chave autoriza somente a operação indicada, sempre em conjunto com as guardas das seções 7 a 11. Não concede por implicação uma capacidade de leitura, concessão, revogação ou substituição diferente.

| Capacidade | Operação | Caso de uso / origem |
|---|---|---|
| `ias.accounts.create` | Criar conta com senha inicial; papéis iniciais exigem permissão adicional | ACCT-001; Q24 |
| `ias.accounts.read` | Consultar conta individual identificada e sua autorização | ACCT-002; Q24/44 |
| `ias.accounts.disable` | Desabilitar conta e aplicar revogações obrigatórias | ACCT-004; Q24 |
| `ias.credentials.replace` | Substituir senha administrativamente e revogar todas as sessões do alvo | CRED-002; Q25/40 |
| `ias.credentials.disable` | Desabilitar credencial e revogar todas as sessões ativas da conta e famílias no mesmo efeito auditado | CRED-003; Q25; Q46 encerrada por 10-Q01; 10 §8.1 |
| `ias.credentials.mark_compromised` | Registrar comprometimento e aplicar contenção obrigatória | CRED-003; Q25 |
| `ias.sessions.read` | Consultar sessões de uma conta | SESS-001; Q22 |
| `ias.sessions.revoke` | Revogar uma sessão específica | SESS-002; Q22 |
| `ias.sessions.revoke_all` | Revogar em lote por conta, com alcance explícito | SESS-003; Q22/23 |
| `ias.roles.create` | Criar papel; capacidades iniciais exigem associação adicional | AUTHZ-001; Q26 |
| `ias.roles.read` | Consultar/listar papéis e suas capacidades associadas | AUTHZ-001; Q26/44 |
| `ias.roles.deactivate` | Desativar papel e aplicar efeitos nas contas afetadas | AUTHZ-001; Q26/42 |
| `ias.roles.update_description` | Editar somente descrição sob as guardas de `IAS-DEC-047` | `IAS-UC-AUTHZ-007`; `IAS-REQ-FUN-066` |
| `ias.capabilities.create` | Cadastrar capacidade da aplicação, sem concedê-la | AUTHZ-002; Q27 |
| `ias.capabilities.read` | Consultar/listar definições, inclusive catálogo administrativo | AUTHZ-002; Q29/44 |
| `ias.capabilities.deactivate` | Desativar capacidade da aplicação e aplicar efeitos | AUTHZ-002; Q29 |
| `ias.capabilities.update_description` | Editar descrição de capacidade da aplicação sob as guardas de `IAS-DEC-047` | `IAS-UC-AUTHZ-008`; `IAS-REQ-FUN-066` |
| `ias.account_roles.assign` | Atribuir papel ativo à conta | AUTHZ-005; Q30/41 |
| `ias.account_roles.remove` | Remover vínculo conta–papel, inclusive papel inativo conforme `IAS-DEC-047` | `IAS-UC-AUTHZ-006`; `IAS-REQ-FUN-060/072` |
| `ias.role_capabilities.assign` | Associar capacidade ativa a papel ativo | AUTHZ-003; Q30/42 |
| `ias.role_capabilities.remove` | Remover vínculo papel–capacidade, inclusive hipóteses inativas de `IAS-DEC-047` | `IAS-UC-AUTHZ-004`; `IAS-REQ-FUN-060/072` |

Os casos de uso da tabela seguem os IDs já sincronizados no documento 02, inclusive `IAS-UC-AUTHZ-007` a `010`.

A criação de conta inclui estabelecer senha inicial, não substituir credencial existente. Alterar a própria senha segue CRED-001, com senha atual e demais controles, sem capacidade administrativa. Não se pode usar esse fluxo para alterar senha de outra conta.

Revogação em lote admite somente `todas`, `normais` ou `administrativas` como alcances lógicos nesta versão; valores de payload serão definidos em 08. Não cria filtros arbitrários, revogação entre contas ou autogestão pelo usuário. Efeitos automáticos de segurança não exigem a posse das capacidades de revogação separadamente da operação que os produz.

## 7. Autoridade do solicitante

Considere o solicitante `s` e o alvo `t`. A comparação usa concessões atuais anteriores à operação, jamais os poderes que a própria operação pretende criar.

### 7.1 Guardas comuns

1. Identidade e artefato válidos para o IAS, com sessão administrativa correspondente e temporalmente válida.
2. Conta apta e políticas da operação satisfeitas; estado atual verificado no IAS.
3. Capacidade exata da operação presente em `A(s)`.
4. Alvos e definições da mesma instância, com estados compatíveis.
5. Controles de origem/CSRF quando aplicáveis ao transporte, abuso, idempotência e integridade atendidos.
6. Limites de autoridade, último administrador, representação dos tokens e auditoria satisfeitos.

A decisão humana 10-Q01 encerrou Q46: a transição administrativa `active → disabled` da credencial de senha revoga todas as sessões ativas da conta, normais e administrativas, e suas `RefreshTokenFamily`, impede novos logins e refreshes e confirma credencial, revogações e auditoria obrigatória na mesma transação PostgreSQL. Não altera `account_status`; access tokens já emitidos podem continuar aceitos pela validação local da aplicação consumidora até `exp`. O estado e o motivo `credential_disabled` permanecem distintos de `compromised`/`credential_compromised`. Ver `10` §8.1; integração proposta sob o gate coordenado. As guardas de autoridade e de preservação do último administrador continuam aplicáveis à operação ordinária; não se estende a disabled a exceção própria de comprometimento.

### 7.2 Operações modificadoras sobre contas

Para modificar conta, credencial ou sessões do alvo:

```text
A(t) ⊆ A(s)
```

Para substituir administrativamente a senha da conta alvo, exigir adicionalmente:

```text
E(t) ⊆ E(s)
```

A segunda condição inclui capacidades da aplicação e implica a primeira. Nenhuma delas substitui a capacidade da operação. Consultas não exigem essas inclusões; exigem a capacidade específica e a auditoria.

Autoadministração é permitida. Alterações próprias que removam capacidades administrativas revogam também a sessão autora quando ela for administrativa. Não há exceção silenciosa para conservar a sessão que executou a redução.

### 7.3 Concessões e remoções

| Alteração | Condição adicional aprovada |
|---|---|
| Atribuir papel ativo `r` a conta | `C(r) ⊆ E(s)`, mesmo se o alvo já possuir essas capacidades. |
| Associar capacidade ativa `c` a papel ativo | `c ∈ E(s)`, mesmo sem titulares ou sem ganho efetivo devido a sobreposição. |
| Remover capacidade ativa de papel ativo | `c ∈ E(s)`, inclusive em papel sem titulares. |
| Remover capacidade inativa de papel, ou capacidade ativa de papel inativo | Exigir `ias.role_capabilities.remove` e guardas gerais, sem exigir posse da capacidade retirada; a segunda hipótese é exceção expressa de `IAS-DEC-047` à regra ordinária de `IAS-DEC-045`. |
| Remover papel ativo de conta | Capacidades efetivamente perdidas pelo alvo devem pertencer a `E(s)`; não estender a regra de atribuição silenciosamente à remoção. |
| Remover papel inativo de conta | Exigir `ias.account_roles.remove`, guardas gerais e `A(t) ⊆ A(s)`; não exigir capacidades do papel inativo. |
| Desativar papel | `C(r) ⊆ E(s)`, inclusive sem titulares. |
| Desativar capacidade ativa da aplicação | Solicitante possui a capacidade retirada. Catálogo reservado não é desativável. |

Para cada conta efetivamente afetada pela alteração indireta, exigir `A(t) ⊆ A(s)` no estado anterior. Se qualquer alvo não puder ser alcançado, rejeitar toda a operação. Mudanças em papéis sem titulares continuam sujeitas às verificações sobre seu conteúdo; ausência de contas não elimina o limite de gestão.

A edição de descrições segue `IAS-DEC-047`: papel ativo ou inativo exige `ias.roles.update_description` e todas as capacidades ativas associadas; papel sem capacidades ativas não exige comparação adicional. Capacidade ativa da aplicação exige `ias.capabilities.update_description` e posse da própria capacidade; capacidade inativa exige a permissão da operação e guardas gerais, sem posse efetiva impossível. Não comparar titulares apenas por edição de descrição. Nenhuma dessas operações altera `authorization_version`, vínculos, estados ou sessões.

Remoções envolvendo elementos inativos seguem a tabela acima. Elas não reativam elementos, não permitem novas associações com elementos inativos e não incrementam `authorization_version` nem revogam sessões quando `R(u)` e `E(u)` permanecem inalterados.

### 7.4 Criação composta

- Criar conta sem papéis requer `ias.accounts.create` e as guardas de criação.
- Criar conta com papéis também requer `ias.account_roles.assign` e autorização para cada papel pelo conjunto integral `C(r)`.
- Criar papel vazio requer `ias.roles.create`.
- Criar papel com capacidades também requer `ias.role_capabilities.assign` e posse das capacidades associadas.
- Criar capacidade da aplicação requer `ias.capabilities.create`, mas não a concede ao criador.

Todas as condições das operações componentes devem ser atendidas; falha não confirma parte da criação. Papéis ou capacidades inativos não podem ser introduzidos como novos vínculos por esse caminho.

**Base:** `IAS-DEC-045`, `IAS-DEC-047`; `IAS-REQ-FUN-060`–`062`, `066`, `072`.

## 8. Proteção do último administrador

Para o catálogo vigente `I`, uma conta preservada para manutenção administrativa deve ter:

```text
account_status = active
credencial de senha corrente com credential_status = active
demais valores fixos válidos da V1
I ⊆ E(u)
```

Ausência de sessão aberta e bloqueio temporário de login não removem essa condição por si sós. Não é um papel especial, conta hardcoded ou bypass. Operações ordinárias não podem transformar um estado com administrador completo em outro sem nenhum. A verificação considera o resultado composto e concorrente, inclusive alterações em papéis compartilhados.

Comprometimento confirmado e demais contenções obrigatórias continuam aplicáveis, mesmo ao último administrador. Classificar uma ação como segurança não elimina sua autorização: uma declaração administrativa de comprometimento exige a capacidade e o alcance próprios, motivo/evidência e auditoria. Eventos automáticos confirmados seguem seus controles específicos.

Após perda por segurança, não criar administrador, reabilitar conta ou repetir bootstrap para recuperar acesso implicitamente. Q71 foi resolvida por `IAS-DEC-061`/`IAS-REQ-FUN-077`; o procedimento operacional pertence a 11 (remissão editorial de 2026-09-26). O sistema não pode declarar preservação de administração completa nessa situação.

Ter todas as capacidades administrativas não garante poder substituir a senha de qualquer usuário: Q40 também exige suas capacidades da aplicação. Essa limitação é intencional.

**Base:** `IAS-DEC-046`; `IAS-REQ-FUN-062`; contenção obrigatória preservada por `IAS-DEC-050`.

## 9. Versão e efeitos sobre sessões

`authorization_version` é monotônica por conta. Uma operação efetiva que altere `R(u)` ou `E(u)` produz nova versão; o passo numérico e tipo físico serão definidos em 07. Não inferir incrementos por subetapa de uma única operação composta.

| Evento | Versão | Sessões administrativas |
|---|---|---|
| Papel ativo adicionado/removido, inclusive sem mudar capacidades | Nova versão | Revogar somente se houver perda administrativa efetiva. |
| Capacidades efetivas adicionadas/removidas | Nova versão | Revogar todas da conta se `A_antes − A_depois` não for vazio. |
| Remoção de uma concessão com outra fonte preservando capacidade e sem mudança de `R` | Sem nova versão por esse efeito | Sem revogação por perda inexistente. |
| Repetição sem mudança | Sem incremento | Sem novos efeitos indevidos. |
| Edição somente de descrição | Sem incremento | Sem revogação. |

Uma alteração de papel vazio pode mudar `R` e versão, sem mudar listas projetadas no token. Uma mudança de capacidades da aplicação pode mudar a versão também observada por contexto administrativo. A versão é da conta, não de cada audiência.

Perder qualquer capacidade administrativa efetiva revoga todas as sessões administrativas e famílias pertinentes, inclusive a autora. Sessões normais não são revogadas apenas por esse motivo; continuam sujeitas aos outros eventos canônicos. Concessões adicionais não promovem sessões normais nem revivem sessões revogadas.

Desabilitação de conta, credencial comprometida e substituição administrativa de senha preservam seus efeitos distintos. A alteração própria de senha pode preservar a autora somente com novos artefatos e sucessor único na mesma família, conforme 03/04. Q46 foi encerrada por 10-Q01: disabled revoga todas as sessões ativas e famílias na mesma transação auditada, sem mudar account_status nem prometer revogação global imediata de JWT; ver §7.1 e 10 §8.1.

**Base:** `IAS-DEC-044`, `IAS-DEC-047`, `IAS-DEC-049`; `IAS-REQ-FUN-065`, `070`, `072`.

## 10. Consultas e minimização

- `ias.accounts.read`: consulta individual por identificador admitido, identidade mínima, estados permitidos, papéis e capacidades efetivas; sem pesquisa ou listagem geral.
- `ias.sessions.read`: sessões de conta identificada, paginadas conforme contrato, identificadores e contexto técnico mínimo; sem segredo de renovação.
- `ias.roles.read`: catálogo paginado, definição individual e capacidades associadas; não enumera contas titulares.
- `ias.capabilities.read`: catálogo paginado e definições, inclusive as administrativas; não concede permissão de alteração.

Vínculos inativos podem ser distinguidos dos efetivos para evitar interpretar desativação como exclusão. Rotas, filtros permitidos, cursores e campos completos permanecem em 08. Uma capacidade de consulta explicitamente inclui a leitura instrumental descrita aqui, sem exigir outra capacidade para cada definição embutida.

Verificar capacidade da operação antes de procurar ou revelar alvo. Depois disso, o IAS pode ler internamente os dados necessários a verificar autoridade; não deve divulgá-los ao solicitante antes da autorização final. O contrato distinguirá inexistência para solicitantes autorizados; mensagens não fornecem detalhes de privilégios a quem não tem acesso.

Toda leitura administrativa auditável preserva seu evento antes de entregar dados. Senhas, verificadores, digests, cookies e tokens completos não integram respostas de consulta, logs ou auditoria.

**Base:** `IAS-DEC-048`, `IAS-DEC-050`; `IAS-REQ-FUN-067`.

## 11. Consistência, representação e idempotência

### 11.1 Efetivação

Autorização do solicitante, estado dos alvos, conjunto afetado, administrador remanescente, versões e efeitos devem ser coordenados no momento de efetivação. Uma segunda leitura desprotegida não estabelece essa garantia. Operações confirmadas antes de uma revogação concorrente não são retroativamente anuladas; as posteriores não podem usar os poderes retirados.

O sucesso somente é confirmado depois dos efeitos obrigatórios. Não oferecer processamento parcial por conta ou resposta de sucesso enquanto revogações obrigatórias estão pendentes. A transação PostgreSQL única já foi fixada em `IAS-DEC-054`; isolamento, bloqueios, ordem de locks, retries, deadlocks e SQL concretos pertencem a 07/10, assim como a recuperação técnica aplicável.

### 11.2 Limites de representação

Antes de confirmar mudança de autorização, verificar a representação completa resultante dos tokens nos contextos pertinentes para todas as contas afetadas. Se exceder limites, rejeitar integralmente. Não truncar papéis/capacidades, nem devolver token com autorização parcial.

Na V1, todo access token JWT, humano ou de serviço, deve ter serialização compacta JWS final de no máximo **4096 bytes ASCII**: `base64url(header).base64url(payload).base64url(signature)`. A medição inclui header, claims, os dois separadores, assinatura e codificação compacta final; exclui `Bearer `, o nome do header `Authorization`, CRLF e demais headers HTTP. Antes do commit de qualquer alteração de autorização que possa exceder esse orçamento, calcular a representação final pertinente de todos os tokens afetados e rejeitar integralmente se `len(compact_jws) > 4096`. Nunca truncar papéis, capacidades ou claims obrigatórios. Revalidar também na emissão. Limites de headers de proxy/server pertencem a `11`; `13` valida executavelmente o valor, não o escolhe. A verificação considera o token completo, não apenas as listas. Atualização do catálogo e concessão operacional obedecem à mesma integridade. O orçamento e a medição de Q47 estão resolvidos por 08-R6 e `IAS-DEC-052`.

### 11.3 Repetição

Pedidos idempotentes são vinculados ao solicitante e à operação. Antes de devolver um resultado anterior, validar a autorização atual para acessá-lo. Não executar a ação novamente, exigir estado anterior que a própria ação já consumiu ou usar a chave como credencial.

Após autorrevogação, a sessão antiga não recupera o resultado por possuir a chave. Novo acesso exige autenticação válida e autorização atual pertinente. `IAS-DEC-059` exige registro durável único no escopo solicitante + operação + chave durante a validade, fingerprint seguro, estado e resultado/referência minimizada, com TTL padrão de 24 horas; reserva e conclusão coordenadas com os efeitos impedem duplicação concorrente. Não persistir senha, verificador, tokens/cookies completos, segredo, chave privada ou corpo HTTP completo indiscriminado. A distinção entre autorização para executar e para recuperar resultado será concretizada no contrato HTTP de 08, sem tornar um resultado acessível depois da perda de seu acesso.

**Base:** `IAS-DEC-049`, `IAS-DEC-052`, `IAS-DEC-059`; `IAS-REQ-FUN-070`, `071`, `075`; 04, seção 14.

## 12. Auditoria e contenção

| Situação | Garantia |
|---|---|
| Alteração administrativa ordinária | Coordenar efeito com evento durável; não confirmar alteração sem auditoria obrigatória. |
| Consulta administrativa auditável | Preservar evento antes de entregar dados. |
| Coletor externo indisponível | Não bloquear por isso se evento obrigatório estiver duravelmente preservado no IAS. |
| Contenção obrigatória, revogação persistível e caminho normal de auditoria falho | Confirmar efeito de segurança e registro contingencial mínimo no próprio PostgreSQL na mesma transação. |
| PostgreSQL incapaz de confirmar escrita | Negar operações dependentes, readiness negativa; não declarar revogação concluída nem evidência recuperável. |

Não prometer recuperação garantida de evidências se PostgreSQL não confirmar escrita. `IAS-DEC-060` resolve Q74 quanto ao mecanismo durável sem segunda infraestrutura; a fronteira interna permanece `IAS-DEC-054`. O schema fica em 07 e reconciliação, retenção e operação em 12. Não guardar evidência sensível em memória como substituto de durabilidade, nem introduzir eventos externos/outbox de integração fora da V1.

Eventos registram operação, resultado, ator e alvo conhecidos, sessão aplicável, instante UTC, `request_id` e metadados minimizados. Consultas recusadas e abuso também geram eventos conforme a baseline. O schema e o tratamento de falhas da própria auditoria não permitem recursão infinita de gravações.

A contenção no IAS não remove a janela de aceitação de tokens pela API consumidora. Auditoria atrasada não pode reescrever eventos append-only já existentes; detalhes de reconciliação pertencem a 12.

**Base:** `IAS-DEC-050`, `IAS-DEC-054`, `IAS-DEC-060`; `IAS-REQ-FUN-069`, `IAS-REQ-FUN-076`; `REV-05-004` tem baseline durável resolvida, com schema em 07 e operação em 12.

## 13. Provisionamento, catálogo e autorização de serviço

### 13.1 Concessão operacional

Criar capacidade da aplicação não a concede. Quando não houver administrador capaz de delegá-la, a primeira concessão depende de procedimento operacional explícito no mesmo artefato executável IAS, com configuração revisada, identificação dos papéis e de todos os beneficiários, validação e auditoria.

Esse caminho não é API administrativa irrestrita, nem uma capacidade oculta, nem efeito de repetir bootstrap. Preserva os limites ordinários na API. Q70 detalhará execução e falhas sem assumir substituição silenciosa da credencial inicial.

### 13.2 Atualização de catálogo

Novas capacidades administrativas não são concedidas automaticamente ao papel inicial. A atualização exige atribuição explícita e validação de conta apta com catálogo completo antes de liberar o tráfego da versão atualizada. Também valida limites de tokens e consistência do catálogo.

Procedimento de atualização, versões coexistentes, migrations e rollback ficam em 07/11/79. A exigência de atribuição não autoriza contrariar a compatibilidade de DEC-042 sem registrar como ela será preservada.

### 13.3 Serviço

Identidade de serviço não é conta humana e não recebe o catálogo `ias.`. Tokens de serviço têm audiência e escopos explícitos e não substituem sessão administrativa. Identidade humana isolada não satisfaz autenticação de serviço em endpoints internos.

O catálogo de escopos e sua matriz de endpoints/prontidão permanecem em Q55; efeitos de desativação em Q56. Não derivar escopos por semelhança textual com capacidades humanas. Este documento não afirma fechar integralmente a autorização de serviço.

**Base:** `IAS-DEC-014`, `034`, `038`, `042`, `051`; `IAS-REQ-FUN-068`, `074`; Q55/Q56 permanecem especializados.

## 14. Cenários documentais de aceite

Estes são cenários especificados, não testes executados.

| ID | Cenário e resultado exigido |
|---|---|
| AZ-001 | Dois papéis concedem a mesma capacidade: união sem duplicatas; remover uma fonte não revoga por perda inexistente. |
| AZ-002 | Capacidade de gestão sem autoridade sobre conteúdo/alvo: negar a alteração. |
| AZ-003 | Atribuir papel contendo capacidade já possuída pelo alvo, mas ausente no solicitante: negar mesmo sem acréscimo dessa capacidade. |
| AZ-004 | Associar/remover capacidade ativa de papel sem titulares sem possuí-la: negar. |
| AZ-005 | Alteração compartilhada atinge conta administrativa fora do alcance: rejeitar integralmente. |
| AZ-006 | Substituir senha de alvo com capacidade da aplicação ausente no solicitante: negar. |
| AZ-007 | Consultar conta mais privilegiada com capacidade de leitura: permitir dados mínimos após auditoria. |
| AZ-008 | Duas alterações concorrentes removeriam, em conjunto, os últimos administradores completos: não confirmar estado sem remanescente por operações ordinárias. |
| AZ-009 | Comprometimento confirmado do último administrador: aplicar contenção; não conservar acesso para satisfazer o invariante ordinário. |
| AZ-010 | Sessão normal apresenta capacidades administrativas em token indevido: rejeitar administração; categoria e audiência não são supridas pelo claim. |
| AZ-011 | Conta normal sem papéis/capacidades, mas apta: login permitido; operação que exige capacidade negada. |
| AZ-012 | Papel misto: cada token inclui apenas capacidades pertinentes e papéis contribuintes. |
| AZ-013 | Perda de uma capacidade administrativa: revogar todas as sessões administrativas; nova autorização não ressuscita as revogadas. |
| AZ-014 | Editar descrição de papel ativo ou inativo sem possuir todas as capacidades ativas associadas: negar; com autoridade completa, permitir sem mudar versão, vínculos, estados ou sessões. |
| AZ-015 | Alteração de papel vazio atribuído: mudar versão quando R muda, mesmo sem mudança de projeção. |
| AZ-016 | Remover capacidade redundante sem mudar R ou E: sem incremento por esse efeito. |
| AZ-017 | Alteração excede orçamento de token em uma conta afetada: rejeitar tudo, sem truncar. Limite de 4096 bytes do JWS compacto final conforme `IAS-DEC-052` e 08-R6. |
| AZ-018 | Autoridade revogada antes da efetivação: não confirmar a operação com autorização antiga. |
| AZ-019 | Repetição idempotente após perda de acesso: não devolver resultado indevidamente nem repetir efeitos. |
| AZ-020 | Falha na auditoria durável ordinária: sem confirmação de escrita e sem entrega de dados de consulta. |
| AZ-021 | Falha em coletor externo com evento já durável: não impedir sucesso somente por essa falha. |
| AZ-022 | Contenção e falha de persistência: não declarar revogação concluída sem confirmação PostgreSQL; fronteira em `IAS-DEC-054`, contingência durável em `IAS-DEC-060`, schema em 07 e operação em 12. |
| AZ-023 | Criar/desativar/editar definição `ias.` pela API local: negar, mesmo a administrador completo. |
| AZ-024 | Nome inválido, maiúsculo ou nome já usado por inativo: rejeitar; não normalizar nem reutilizar. |
| AZ-025 | Catálogo de papéis não revela titulares; consulta de conta não oferece descoberta geral. |
| AZ-026 | Capacidade recém-criada não aparece automaticamente em E do criador; concessão inicial exige procedimento explícito. |
| AZ-027 | Atualização com nova capacidade sem atribuição e sem administrador completo: não liberar tráfego atualizado. |
| AZ-028 | Token de serviço tenta administrar conta: rejeitar, sem herdar capacidades humanas. |
| AZ-029 | Editar descrição de capacidade ativa da aplicação sem possuir a própria capacidade: negar; capacidade inativa pode ser editada com a permissão específica e guardas gerais, sem reativação. |
| AZ-030 | Remover papel inativo de conta com autoridade sobre o alvo: permitir sem exigir capacidades do papel e sem incrementar versão ou revogar sessões por perda inexistente. |
| AZ-031 | Remover capacidade ativa de papel inativo sem possuir a capacidade: permitir sob `ias.role_capabilities.remove` e guardas gerais; não aplicar essa exceção a papel ativo. |
| AZ-032 | Remover vínculo envolvendo elemento inativo nunca cria associação nova, reativa definição ou altera autorização efetiva inexistente. |

## 15. Rastreabilidade das respostas

| Questões | Seções principais |
|---|---|
| Q1–Q4 | 2, 4, 6, 7 |
| Q5–Q8 | 4, 8, 9, 13 |
| Q9–Q12 | 5 |
| Q13–Q16 | 7, 10 |
| Q17–Q20 | 3, 5, 9 |
| Q21 | 13 |
| Q22–Q26 | 6, 7 |
| Q27–Q30 | 6, 7, 13 |
| Q31–Q35 | 10, 11 |
| Q36 | 4 |
| Q37–Q39 | 12 |
| Q40–Q42 | 7 |
| Q43–Q45 | 4, 6, 10 |
| Q80 | 6, 7, 9, 14 |
| Q81 | 3, 6, 7, 9, 14 |

Requisitos diretamente detalhados incluem `IAS-REQ-FUN-007`, `019`, `021`, `026`–`033`, `038`–`043`, `049`–`053`, `055`–`075` conforme seu escopo de autorização; `IAS-REQ-INT-001`–`004`; e requisitos não funcionais aplicáveis. A referência inclui restrições e encaminhamentos e não promove funcionalidades futuras como `IAS-REQ-FUN-041` a implementáveis.

Criação e credenciais mantêm FUN-001–004, 009–011, 015–018 e respectivos casos de uso. FUN-044 e 046–048 continuam futuros; não são satisfeitos por verificações administrativas locais do próprio IAS. INT-002/006 e OOS-001–010 continuam preservando domínio e direitos do consumidor.

## 16. Pendências, validação e gate

### 16.1 Achados da revisão do documento 05

| Achado | Estado nesta versão |
|---|---|
| `REV-05-001` — sincronização normativa de 00–04 | **Resolvido.** `IAS-DEC-043` a `IAS-DEC-052` foram promovidas e 01–04 foram sincronizados. |
| `REV-05-002` — autoridade adicional para descrições | **Resolvido por Q80 / IAS-DEC-047.** Regras incorporadas nas seções 6, 7, 9 e cenários. |
| `REV-05-003` — remoção de vínculos envolvendo inativos | **Resolvido por Q81 / IAS-DEC-047.** Exceções incorporadas nas seções 6, 7 e 9. |
| `REV-05-004` — durabilidade em contenção degradada | **Baseline durável resolvida.** `IAS-DEC-060` fixa registro mínimo no PostgreSQL; schema em 07, reconciliação/retenção/operação em 12. |
| `REV-05-005` — administrador completo não implica autoridade universal sobre senha | **Intencional e preservado.** `E(t) ⊆ E(s)` continua exigido na substituição administrativa. |
| `REV-05-006` — `authorization_version` não é versão por contexto | **Resolvido documentalmente.** A versão é da conta; não cria introspecção ou revogação instantânea de JWT local. |
| `REV-05-007` — catálogo de escopos de serviço | **Encaminhado.** Q55 permanece em 08/09 e não bloqueia o modelo humano/administrativo. |
| `REV-05-008` — custo das verificações amplas | **Encaminhado à validação.** Metas de desempenho existem, mas não foram demonstradas nesta fase documental. |

### 16.2 Reservas especializadas preservadas

| Item | Natureza / destino |
|---|---|
| Q46 | Encerrada por 10-Q01 humana; efeito de disabled incorporado em §§6, 7.1 e 9, conforme 10 §8.1. Revisão/aprovação coordenada pendentes. |
| Q47 | Orçamento e medição resolvidos por 08-R6 / `IAS-DEC-052`; limites HTTP operacionais em 11 e validação executável em 13. |
| Q48–Q51, Q53–Q54 | Durações configuráveis, coexistência de contextos, CSRF, concorrência e retenção — documentos 08–12 conforme registro. Q52 tem fronteira transacional resolvida em `IAS-DEC-058`; entrega/recuperação HTTP em 08/10. |
| Q55–Q58 | Serviço, credenciais e chaves — documentos 08/09/11. |
| Q59 e Q62 | Resolvidas arquiteturalmente em `IAS-DEC-053/054`; representação física, concorrência e falhas detalhadas em 07/10. |
| Q60–Q61 | Resolvidas em `IAS-DEC-056/057`; SQL, schema e constraints concretas em 07. |
| Q63, Q65–Q66 | Contrato HTTP, paginação e validação de entrada — documentos 07/08/09. Q64: persistência, concorrência e TTL resolvidos em `IAS-DEC-059`; contrato HTTP em 08 e fingerprint em 09. |
| Q67 | Parcela arquitetural resolvida em `IAS-DEC-055`; algoritmos, IP e configuração em 09/11. |
| Q68–Q73, Q75 | Criptografia, configuração, provisionamento, recuperação, backup, auditoria e retenção — documentos 09/11/12. Q74: contingência durável resolvida em `IAS-DEC-060`; schema em 07, operação em 12. |
| Q76–Q79 | Observabilidade, ambiente de referência, validação de release e política de evolução — documentos 12–15. |

Essas reservas não autorizam inferir comportamento ausente. Quando uma operação depender diretamente de uma delas para implementação segura, o módulo correspondente deverá aguardar o documento especializado.

### 16.3 Validação documental final

Na revisão e aprovação original da versão `1.0.0`, foram verificados:

- alinhamento com `00` v4.0.1 e `01` v2.0.1;
- correspondência comportamental com `02` v2.0.1;
- compatibilidade conceitual com `03` v2.0.1;
- compatibilidade de estados e efeitos com `04` v2.0.0;
- presença das 21 capacidades administrativas canônicas;
- incorporação de Q80/Q81;
- preservação da fronteira entre autorização estrutural e domínio;
- preservação, na aprovação original, das reservas Q46–Q79 sem preenchimento silencioso; Q59, Q62 e a parcela arquitetural de Q67 foram resolvidas posteriormente;
- consistência dos cenários AZ-001 a AZ-032 com as regras desta versão.

A validação é exclusivamente documental. Não foram executados testes de software, benchmark, análise de banco, validação criptográfica ou implementação.

**Nota de rastreabilidade pós-aprovação:** `01` v2.0.2 e `04` v2.0.1 são sucessoras exclusivamente editoriais das versões utilizadas na aprovação do 05 e não alteram sua base normativa ou técnica. As versões listadas acima identificam a revisão final de aprovação, e não uma exigência de retorno às versões anteriores. Nesta correção `1.1.1`, foram confrontados 00 v4.2.1, 01 v2.2.1, 02 v2.1.1, 03 v2.1.1, 04 v2.1.1 e 06 v1.1.1 quanto a Q52/Q60/Q61/Q64/Q74, sem repetir a aprovação original nem executar testes de software.

### 16.4 Aprovação e gate

**Estado atual:** **Aprovado** em 2026-09-25 na baseline documental coordenada 01–10; vigência conjunta conforme `10` §14.4. Os registros de aprovações anteriores permanecem históricos; implementação não autorizada.

**Registro histórico da aprovação e do fluxo pré-07:**

A versão `1.0.0` foi expressamente **Aprovada**. As versões editoriais `1.0.1` a `1.0.3` preservaram essa aprovação. A versão `1.1.0` sincronizou as decisões posteriormente aprovadas sem alterar o modelo de autorização; `1.1.1` corrige rastreabilidade e redação. A revisão cruzada original não identificou divergência material entre este documento e as fontes então vigentes `00` a `04`.

A aprovação confirma:

- a semântica da autorização estrutural humana e administrativa da V1;
- a incorporação de Q1–Q45, Q80 e Q81 conforme `IAS-DEC-043` a `IAS-DEC-052`;
- o catálogo exato de 21 capacidades administrativas;
- os contextos normal e administrativo e suas projeções distintas;
- as regras de autoridade, delegação, último administrador, versionamento e auditoria descritas nesta versão.

A aprovação **não**:

- resolve por si outras questões Q46–Q79 além das deliberações expressas Q52, Q59–Q62, Q64, parcela arquitetural de Q67 e Q74, registradas em 00;
- aprova implementação;
- define contratos HTTP completos;
- define esquema físico;
- define SQL, locks ou isolamento concreto;
- define detalhes ainda delegados aos documentos 06–13;
- aprova antecipadamente `06-arquitetura-e-integracoes.md`.

O fluxo documental vigente passa a ser:

```text
00 aprovado
→ 01 aprovado
→ 02 aprovado
→ 03 aprovado
→ 04 aprovado
→ 05 aprovado
→ 06-arquitetura-e-integracoes.md aprovado na versão 1.0.0
→ sincronização 00–06 pronta para revisão humana pré-07
→ elaboração de 07 depende de autorização humana posterior
```

O gate histórico para 06 foi liberado e exercido; 06 v1.0.0 foi aprovado. A liberação anterior de elaboração documental de 07 é marco histórico, mas esta rodada exige revisão humana da sincronização 00–06 e autorização posterior antes de elaborar 07. O modelo de autorização permanece inalterado. Implementação não autorizada; schema físico ainda não aprovado.
