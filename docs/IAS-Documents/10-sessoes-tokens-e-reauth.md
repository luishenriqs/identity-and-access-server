# Identity and Access Server — IAS

## 10 — Sessões, tokens e reautenticação

**Status do documento:** Aprovado  
**Versão:** `0.4.2-proposta`  
**Data:** 2026-09-25  
**Documento anterior:** 09 v1.0.0 é a baseline aprovada histórica; 09 v1.2.0-proposta integra o pacote final sujeito ao gate coordenado  
**Base preparatória:** `rodada-de-decisoes-10.md`, v0.1.0; apreciação técnica subsequente e autorização expressa para elaboração desta proposta  
**Gate:** elaboração documental liberada por 09; nenhuma implementação, migration ou validação executável autorizada por este documento.

**Registro da aprovação coordenada — 2026-09-25:** aprovado o conteúdo integral desta versão na baseline 01–10, sem alteração técnica. O identificador de versão revisado, inclusive o sufixo `-proposta`, é preservado para rastreabilidade e não indica o estado atual. Menções à proposta, à revisão ou à aprovação pendente nos registros anteriores documentam o ciclo encerrado; o estado vigente é **Aprovado**, conforme `10` §14.4. A aprovação abrange as especializações técnicas revisadas, sem reclassificá-las retroativamente como decisões humanas da rodada preparatória.

**Pacote final de sincronização — 2026-09-25:** Q01 foi incorporada em 01–09; Q07 em 08; CSRF e digest de refresh em 07/09. TTL de serviço e `expires_in` preservados. Esta versão está **Aprovada** por autorização expressa do responsável pelo projeto em 2026-09-25, após conclusão da revisão técnica independente com aprovação recomendada, conforme informado pelo responsável. A aprovação humana coordenada de 01–10 estabelece sua vigência documental conjunta; implementação não autorizada. Versões e evidências em `10` §§14.4–14.7.

**Registro histórico de REV-10-009/010 (2026-09-24; não descreve o pacote atual):** `0.3.0-proposta` é proposta, não aprovada. A versão anterior `0.2.0-proposta` também não estava aprovada; seu histórico permanece preservado e não aprova esta revisão. A sincronização de TTL de serviço está escrita no pacote 01 v2.4.0-proposta, 02 v2.2.0-proposta, 04 v2.2.0-proposta, 06 v1.2.0-proposta, 08 v0.3.0-proposta, 09 v1.1.0-proposta e 10 v0.3.0-proposta, subordinada a `00` v4.3.0, à consolidação proposta em `01` e a 10-Q02 humana. O fluxo obrigatório é: correção documental do pacote → revisão técnica do pacote completo → aprovação humana coordenada das versões alteradas → vigência conjunta. Até esse gate, as alterações não são baseline aprovada. Ver `10` §§14.4–14.6. As demais integrações de Q01, Q07, refresh e CSRF não são executadas nesta revisão; não há autorização de implementação.

### Registro da versão

| Versão | Data | Descrição |
|---|---|---|
| `0.4.2-proposta` | 2026-09-25 | Rastreabilidade da correção pontual de 04 §8 em v2.3.2-proposta; documento-base incluído no pacote para conferência independente. Sem alteração de política ou aprovação. |
| `0.4.1-proposta` | 2026-09-25 | Parecer complementar registrado: alinhamento semântico de refresh em 08 v0.4.1-proposta, confronto com o documento-base e nova conferência cruzada; políticas e autoridade de Q09 preservadas. Revisão/aprovação coordenadas pendentes. |
| `0.4.0-proposta` | 2026-09-25 | IAS-REV-GLOBAL-001–005: Registro das sincronizações efetivamente incorporadas em 01–09 e gate global; políticas preservadas. Proposta sujeita a nova revisão global e aprovação humana coordenada; sem autorização de implementação. |
| `0.3.0-proposta` | 2026-09-24 | REV-10-009/010: correção efetiva do pacote 01/02/04/06/08/09/10, parecer de autoridade, restrição contratual de expires_in e gate coordenado. Demais sincronizações de §14.5 permanecem pendentes. Proposta sujeita a revisão e aprovação humana coordenada; aprovação anterior não transferida. |
| `0.2.0-proposta` | 2026-09-24 | Revisão crítica de REV-10-001 a REV-10-008: admissão sem dupla revogação, coordenação obrigatória da emissão humana, ordem contextual CSRF, assinatura sem I/O externo sob locks e rastreabilidade/autoridade corrigidas. Sincronizações de 01–09 preparadas em §14.5, sem modificar versões aprovadas. Divergência de duração do token de serviço identificada e encaminhada para sincronização com Q02 em §14.6. Permanece proposta, sem aprovação documental ou validação executável. |
| `0.1.0-proposta` | 2026-09-24 | Primeira versão integral: ciclos de sessão e refresh, durações configuráveis, concorrência/reuse, entrega e perda de artefatos, catálogo de revogação, digest de refresh, prova CSRF e fronteira da reautenticação. Explicita conflito com o esquema atual de 07 e necessidade de sincronizar 07/09/08 antes de aprovação implementável. |

---

## 1. Finalidade e limite

Este documento especifica a semântica de sessões humanas normais e administrativas, dos access tokens e refresh tokens, da prova CSRF associada à sessão, do logout e dos eventos que afetam sessões vigentes na V1. Também delimita os conceitos futuros de introspecção e reautenticação, sem criar fluxos implementáveis para eles.

O IAS mantém uma instância isolada por aplicação consumidora. Identidade, autenticação, credenciais, sessão, autorização estrutural e controles genéricos pertencem ao IAS; direitos e regras contextuais pertencem à aplicação. A API consumidora valida localmente os access tokens comuns e aplica suas regras de domínio. PostgreSQL é a fonte compartilhada autoritativa, inclusive com várias réplicas do IAS.

Esta é uma **baseline documental aprovada**. Nenhum trecho descreve código, migration, teste, benchmark ou operação efetivamente executados. Exemplos SQL/algoritmos abaixo indicam invariantes e sequência lógica; as representações físicas vigentes constam de 07, aprovado no mesmo ato coordenado.

### 1.1 Hierarquia e fontes

A precedência é: `00-decisoes-canônicas.md` → `01-requisitos-consolidados.md` → documentos especializados do tema → documentos de planejamento → documento-base histórico. A leitura integral anterior à correção confrontou as seguintes baselines: `IAS-arquitetura-proposta.md` (base histórica); `00` v4.3.0; `01` v2.3.0; `02` v2.1.1; `03` v2.1.1; `04` v2.1.1; `05` v1.2.0; `06` v1.1.1; `07` v0.2.5; `08` v0.2.1; `09` v1.0.0; `rodada-de-decisoes-10.md` v0.1.0; e a apreciação técnica posterior aprovada pelo responsável para **redigir esta proposta**.

As escolhas humanas da rodada são Q01, Q02 (faixas), Q07, Q12 e Q14–Q16. A autorização posterior de execução da recomendação técnica inclui adotar na **proposta** a regra `absolute_timeout > idle_timeout` e `SHA-256` integral para refresh; registrar essa interpretação não transforma a presente versão em documento aprovado. A marcação histórica `D` não prova derivação inevitável: esta revisão distingue inferências técnicas de especializações propostas. Q05 e Q09 pertencem à segunda categoria e somente se tornam normativas mediante aprovação documental expressa da versão que as contiver (§14.1). O registro preparatório permanece intacto, sem atribuição retroativa de decisão humana. Em caso de incompatibilidade com fonte superior, prevalece a fonte superior e o item dependente não recebe estado aprovado por silêncio.

As versões desta sincronização final constam de §14.5: 01–10 estão aprovados pelo ato humano coordenado de 2026-09-25, sem aprovação herdada. Q01, Q07, CSRF e digest de refresh foram incorporados documentalmente, preservando a correção de TTL de serviço. `00` v4.3.0 permanece inalterado e superior; 01 consolida os requisitos e explicita a autoridade especializada de 10-Q01/Q02. Vigência documental conjunta estabelecida pelo gate concluído de §14.4. Documento-base e rodada preparatória permanecem intactos.

### 1.2 Entregas e dependências

- 07: layout corrente/antecessora incorporado na v0.3.0-proposta e aprovado na baseline 01–10; versão vigente v0.3.1-proposta **Aprovada**, incluindo a sincronização Q19.
- 08: contrato HTTP, cookies, respostas, erros, schemas e recuperação pública; não redefinir rotas ou payloads aqui.
- 09: propriedades criptográficas, ameaças e proteção web; corrente/antecessora e digest de refresh sincronizados na proposta v1.2.0-proposta.
- 11: validação e implantação de configuração, segredos e operação.
- 12: catálogo de auditoria, privacidade e purga operacional.
- 13: ensaios de concorrência, relógio, replay, rotação e falhas.

---

## 2. Vocabulário e invariantes

| Termo | Semântica |
|---|---|
| `Session` | vínculo humano persistido e revogável, de categoria `normal` ou lógica `administrativa` (`administrative` no banco/contrato); não é o access token. |
| `RefreshTokenFamily` | uma família por sessão durante a fase renovável; não é substituída para contornar reuse. |
| `RefreshToken` | membro opaco, aleatório, de uso único, ligado à família; somente um membro corrente estruturalmente utilizável por família. |
| Access token humano | JWT JWS ES256 curto, projetado do estado confirmado; validação local pela API consumidora, respeitada a audiência. |
| Prova CSRF | valor opaco fora do cookie, associado à sessão para operações autenticadas por cookie; não autentica, não substitui `Origin` nem mitiga XSS. |
| Contexto | seleção explícita `normal` ou `administrative`; sessão normal não se converte em administrativa. |

Toda operação confirma em **uma transação PostgreSQL** seus efeitos internos obrigatórios, incluindo estado, quotas/controles aplicáveis e evento/auditoria exigidos, conforme `IAS-DEC-054`. Uma recusa que consumiu quota confirma apenas seus controles e auditoria obrigatórios; não confirma parcialmente um efeito de negócio. Preparar material criptográfico antes da transação não concede autoridade; a aptidão e projeção devem ser revalidadas sob coordenação antes do commit. O segredo/cookie e os tokens de resposta são entregues **somente após commit**. Nenhuma réplica usa memória local como estado autoritativo da sessão, prova ou janela de replay (`IAS-DEC-053/055` e 07 §§6, 8.3, 11.1).

Material/capacidade de assinatura que dependa de mecanismo externo deve estar disponível **antes dos locks**. A projeção final é determinada ou revalidada sob `authorization_coordination`; assinatura durante locks somente pode ocorrer **localmente, sem I/O externo**, e deve corresponder a essa projeção. Não executar Argon2id nem esperar coletor sob locks (07 §11.1). Falha de preparação ou assinatura impede confirmar a emissão. Um futuro assinador remoto exige estratégia específica revista, compatível com essas garantias, sem selecionar cofre, HSM ou fornecedor aqui. Fontes: 06 §§10–12, 19 e 24; 09 §§22, 29 e 31. A matéria operacional está documentada em `11-provisionamento-e-configuracao.md`, **Aprovado**.

Expiração temporal não é revogação persistida. Família com `revoked_at IS NULL` fica indisponível quando a sessão expira, sem gravar revogação fictícia. Sessão ou família explicitamente revogada nunca volta a ficar utilizável; novo login cria nova sessão/família.

---

## 3. Parâmetros e validação de configuração

### 3.1 Faixas aprovadas

| Parâmetro por instância | Padrão | Mínimo | Máximo |
|---|---:|---:|---:|
| TTL de access token humano | 10 min | 5 min | 15 min |
| Inatividade da sessão normal | 30 dias | 1 dia | 30 dias |
| Limite absoluto da sessão normal | 90 dias | 7 dias | 90 dias |
| Inatividade da sessão administrativa | 12 h | 30 min | 12 h |
| Limite absoluto da sessão administrativa | 7 dias | 1 h | 7 dias |
| TTL de token de serviço | 5 min | 1 min | 10 min |

**Estado da sincronização de serviço:** Q02 humana preenche a delegação de DEC-027, mantendo cinco minutos como padrão. As ocorrências conflitantes foram corrigidas nas propostas de 01, 02, 04, 06, 08 e 09 (§14.6). A correção escrita não autoriza aplicar o máximo de dez minutos: a vigência da faixa depende da revisão técnica do pacote completo e da aprovação humana coordenada de todas as versões alteradas (§14.4). Não há nova escolha de faixa a deliberar.

Cada categoria exige, além dos limites individuais, **`absolute_timeout > idle_timeout`**. Um par que não satisfaz essa relação não é uma configuração válida, ainda que cada valor isolado pertença à sua faixa. Esta regra torna ambos os prazos operacionais e evita configuração de inatividade inócua. Não altera os mínimos, padrões nem máximos escolhidos na rodada. 11 deverá fixar formato, unidades, rejeição da configuração inválida e procedimento seguro de alteração; este documento não introduz hot reload nem aplica retroativamente nova duração a sessões criadas sob uma política anterior por inferência.

Permanecem: clock skew máximo aprovado para verificação de token de **60 segundos**; até **cinco sessões ativas totais** por conta, com até **duas administrativas dentro desse total** (`IAS-DEC-027/028`). Nenhuma margem de clock estende prazos persistidos da sessão, do membro ou das janelas técnicas de refresh/CSRF.

### 3.2 Prazos de sessão

No login em instante efetivo `T`, após guardas e locks aplicáveis:

```text
created_at = T
last_used_at = T
absolute_expires_at = T + absolute_timeout_da_categoria
idle_expires_at = min(T + idle_timeout_da_categoria, absolute_expires_at)
```

Em renovação confirmada, usar instante efetivo `T'` posterior aos locks pertinentes:

```text
last_used_at = T'
idle_expires_at = min(T' + idle_timeout_da_categoria, absolute_expires_at)
absolute_expires_at = valor criado no login (imutável)
```

Em ambos os casos, `idle_expires_at > last_used_at`, `absolute_expires_at > created_at` e `idle_expires_at <= absolute_expires_at` (07 §6.1). Não admitir rotação que alcance prazo expirado enquanto aguarda locks; reavaliar `T'` perto da confirmação e abortar o efeito de renovação se qualquer prazo vencer. Atualização meramente por leitura de sessão ou bootstrap CSRF **não** constitui refresh de sessão nem estende inatividade.

Uma sessão está temporal e revogatoriamente ativa quando `revoked_at` é nulo e `agora < idle_expires_at` e `agora < absolute_expires_at`. Conta, credencial, família, membro, autorização e proteção contra abuso continuam guardas separadas. Se os dois prazos vencerem, ambos impedem uso. **Especialização proposta Q05**, delegada por 04 §6 e sujeita à aprovação expressa deste documento: para classificação interna única de exibição/auditoria, prevalece `absolute_expires_at` quando `agora >= absolute_expires_at`, senão inatividade. Essa precedência não é consequência obrigatória do predicado de validade. Não criar campo público `expiration_reason`; não escrever `revocation_reason` por mera expiração (`04` §6; `07` §6.1; `08` representação de sessão).

---

## 4. Admissão e limites de sessões

O login humano bem-sucedido cria `Session`, exatamente uma `RefreshTokenFamily`, membro inicial e prova CSRF inicial do contexto correspondente, coordenando controles de abuso, política de aptidão e auditoria obrigatória. O IAS prepara artefatos necessários e assina projeção coerente com o estado que efetivamente será confirmado; não confirma sessão que não possa produzir resposta apta conforme 06/07. Login falho não cria sessão/família/prova.

Sob o lock da conta, contar sessões ainda ativas de ambas as categorias no mesmo instante de decisão. A seleção anterior à admissão é mutuamente exclusiva, conforme `IAS-DEC-028`, 04 §6 e §14, item 1 e 07 §6.1:

1. Se a nova sessão administrativa excederia o subteto administrativo, selecionar **uma única sessão administrativa ativa mais antiga**. Essa revogação reduz simultaneamente o total e o subtotal administrativo, inclusive quando ambos os limites seriam excedidos; não selecionar outra sessão pelo teto global.
2. Caso contrário, se apenas o teto global seria excedido, selecionar a sessão ativa mais antiga do conjunto total.
3. Se nenhum limite seria excedido, não revogar por admissão.

Desempate determinístico em ambos os conjuntos: `created_at ASC, id ASC`. Revogação da sessão escolhida, da família e auditoria devem integrar o mesmo efeito que cria a nova sessão. Confirmar invariantes totais `<=5` e administrativas `<=2`. **Todo login humano, normal ou administrativo, exige `authorization_coordination` antes da conta**, conforme a ordem global de 07 §11.1 explicitada em §6.1. Não usar sessão normal como substituta da administrativa; a preparação/assinatura segue §2, sem I/O externo sob locks.

O contexto deve ser declarado em login, refresh, bootstrap e logout quando o contrato 08 o exige; cookies normal e administrativo têm nomes distintos. A seleção não é inferida da existência de um cookie. O cookie normal é persistente; o administrativo é restrito à sessão do navegador, preservadas as demais políticas de 08/09. Fechar navegador não revoga automaticamente a linha de sessão administrativa no PostgreSQL; a ausência do cookie impede que o navegador a renove por esse mecanismo. Os prazos absolutos e de inatividade continuam valendo.

---

## 5. Membros de refresh e representação de digest

O token é produzido por CSPRNG com pelo menos **256 bits de entropia independente**. O valor bruto existe apenas durante geração, trânsito HTTPS, cookie protegido no navegador e processamento de uma apresentação; não é salvo no PostgreSQL, em log, auditoria, trace, métrica, URL ou resposta JSON. A API consumidora não recebe o refresh.

**Construção especializada proposta para aprovação junto a este documento:** decodificar o formato opaco de transporte de maneira determinística até os bytes do token e persistir `SHA-256(bytes_do_refresh_token)`, integral, 32 bytes, em `refresh_tokens.digest` (`bytea`). Fazer lookup pela digest sem substituir autenticação e demais guardas. Rejeitar representação inválida; comparação de digest em contexto pertinente deve usar mecanismo adequado de tempo constante quando houver comparação de material secreto. A unicidade `UNIQUE(digest)` de 07 continua necessária. Um vazamento isolado da tabela não converte o digest em cookie aceito. A segurança desta construção depende de entropia CSPRNG real; não extrapolar para senha humana. Não usar Argon2id para este token por analogia com senha.

**Alternativa examinada:** HMAC-SHA-256 com chave exclusiva reduziria o efeito de falha de entropia combinada com vazamento isolado do banco, mas exigiria custódia, distribuição entre réplicas, disponibilidade e coexistência de chaves antigas para lookup dos digests de membros ativos/consumidos durante toda a retenção. Sem token bruto persistido não há recálculo em massa na rotação. A escolha de SHA-256 evita esta dependência operacional, separando finalidades pelo segredo opaco gerado exclusivamente para refresh. Esta escolha não integrava o 09 v1.0.0 aprovado. Foi agora explicitada em 09 §18 e na remissão de 07 §6.3 como proposta especializada, sem virar decisão humana independente. Incorporação escrita e revisão/aprovação coordenada concluídas (§§14.4–14.5).

Nesta proposta, `RefreshToken.expires_at`, na emissão do membro inicial e de cada sucessor, é `min(idle_expires_at vigente após o efeito, absolute_expires_at)`, estritamente posterior a `issued_at`, sem exceder o limite absoluto de 07 §6.3. A renovação admitida antes do prazo produz sucessor com novo prazo coerente com a inatividade atualizada. Q04 está definida como detalhamento técnico derivado de 04 §§6–8 e 07 §6: login cria o membro, refresh e alteração própria de senha o substituem, e leitura/bootstrap não estendem a sessão. Assim, nenhum caminho aprovado prolonga a inatividade sem atualizar o membro corrente. A fórmula não antecipa a expiração da sessão nesses caminhos; não é decisão humana autônoma nem escolha ainda em aberto, e permanece sujeita à revisão do documento integral.

A família tem no máximo um membro corrente não consumido. `consumed_at` e `replaced_by` surgem juntos somente após rotação confirmada, com exatamente um sucessor na **mesma família**. Expiração/revogação não fabricam consumo. O registro persistido de um membro consumido permite localizar reapresentação durante a retenção e não torna esse membro reutilizável.

---

## 6. Protocolo de renovação

### 6.1 Guardas e confirmação

`POST /v1/auth/refresh` usa `context` explícito, cookie do contexto selecionado, `Origin` presente/permitido e prova `X-CSRF-Token` vinculada à sessão. Antes do sucesso, verificar rate limiting, aptidão da conta e credencial, sessão ainda temporalmente ativa e não revogada, família não revogada, digest apresentado correspondente ao membro corrente, `consumed_at IS NULL`, `agora < expires_at` e autoridade/autorização apropriadas ao contexto. A sessão administrativa precisa continuar autorizada. A projeção JWT deve representar o estado final coordenado e respeitar os limites de claims de 00/05/08.

Seguir **07 §11.1**, sem tornar opcional a coordenação na emissão humana: singleton `authorization_coordination` → chave idempotente quando exigida → sujeitos de rate limiting ordenados e `login_failure_states` quando aplicáveis → contas em ordem de UUID → papéis/capacidades quando necessários → credenciais → sessões → famílias → membros → escritas posteriores, incluindo CSRF e auditoria. As listas e demais detalhes seguem a ordem global original; omitir somente classes não usadas, nunca adquirir depois uma classe anterior. **Todo login e refresh humano, normal ou administrativo, adquire o singleton antes da conta**, conforme 05/06 e a determinação expressa de 07 §11.1. Refresh comum continua sem chave idempotente; alteração própria de senha a exige por 08. Uma leitura preliminar não substitui revalidação sob lock. Preparar previamente a capacidade de assinatura conforme §2. Sob transação única:

1. capturar instante válido após os locks e reavaliar prazos e guardas;
2. preparar sucessor único e determinar/revalidar a projeção final sob coordenação; assinar localmente, sem I/O externo sob locks, conforme §2;
3. marcar predecessor `consumed_at` e `replaced_by`, inserir sucessor na família, atualizar `last_used_at`/`idle_expires_at`;
4. rotacionar a prova CSRF conforme §10 **na mesma fronteira de confirmação do refresh**, conforme o layout sincronizado e aprovado em 07;
5. confirmar controles de abuso, auditoria e os demais efeitos obrigatórios sem parcialidade;
6. depois do commit, enviar access token/CSRF no contrato 08 e refresh novo exclusivamente por `Set-Cookie`.

Falha antes do commit não consome o membro nem entrega sucessor. Caso o mecanismo de segurança/auditoria obrigatório não confirme, a operação não retorna sucesso. Se a assinatura preparada ou a nova projeção deixar de corresponder ao estado confirmado, abortar antes do commit. Não usar lock local ou cache de réplica para criar exclusividade.

### 6.2 Reapresentação, concorrência e reuse

A janela de até **cinco segundos** é uma tolerância técnica, **não uma prova de que a requisição é legítima**. A arquitetura e o schema atuais não contêm discriminante que diferencie uma segunda aba de um adversário capaz de reapresentar rapidamente o segredo e superar as demais guardas.

**Especialização operacional proposta Q09:** adotar exatamente cinco segundos, contados de `consumed_at` persistido, dentro do máximo de `IAS-DEC-029`. A decisão superior não determina sozinha esse valor exato nem toda a classificação abaixo; esta especialização depende de aprovação expressa do 10. Para predecessor já consumido ainda identificável, sob estado compartilhado e instante coerente:

| Intervalo desde `consumed_at` | Tratamento |
|---|---|
| `0 <= agora - consumed_at <= 5 segundos` | `409 refresh_conflict`; não emitir token/cookie/CSRF novos; não revogar **apenas por essa reapresentação**. Manter controles independentes de abuso e auditoria aplicáveis. |
| `agora - consumed_at > 5 segundos` | reuse confirmado: revogar sessão e família na transação de contenção, com auditoria/registro de contingência quando aplicável; não emitir artefatos. |

Amostragem de tempo e reavaliação ocorrem após espera pelos locks; `consumed_at` é tempo persistido no consumo, não `created_at`, horário do cliente ou relógio de uma réplica. Um commit atrasado ou espera longa pode reduzir na prática o período restante; **não** deslocar a janela para a recepção ou reabri-la para compensar latência sem nova decisão. Não declarar que todo conflito dentro da janela é concorrência legítima. O atacante com artefatos aptos dentro da janela pode obter o tratamento não destrutivo: risco residual deliberado, a ser ensaiado em 13 e registrado em 09/12 como apropriado. Contenção persistível obedece `IAS-DEC-060`; impossibilidade de persistir revogação não autoriza declarar contenção concluída ou seguir renovando.

Membro inexistente, expirado ou não utilizável, sessão encerrada e outras falhas gerais preservam as classes públicas genéricas de 08 §14.2. Não inventar novo status HTTP nem revelar causa interna. O único sucessor nunca é reconstruído nem reenviado de uma linha de digest. `refresh_conflict` não constitui autorização para reiniciar a família ou recuperar segredo vencedor.

### 6.3 Resposta perdida

Se o commit ocorreu e `Set-Cookie`/resposta se perdeu, o predecessor permanece consumido. O cliente pode tentar a recuperação controlada prevista em 08 §28.5 **no máximo uma vez**, sem loop: dentro da janela recebe `refresh_conflict`, nunca o sucessor. Sem novo cookie utilizável, exige novo login. Retry após a janela pode disparar contenção de reuse; o cliente não deve tratá-lo como mecanismo de recuperação. Se o commit não ocorreu, a operação original não consumiu membro; uma repetição, sempre sujeita a guardas, pode obter resultado novo. O cliente não pode presumir qual caso ocorreu só pelo erro de transporte.

### 6.4 Serialização entre abas

O frontend consumidor é responsável por coordenar renovações por contexto e compartilhar entre abas somente o resultado que a política do navegador permita, inclusive a prova CSRF corrente; não persistir access token em `localStorage`/`sessionStorage`. Requisições já em voo podem receber `refresh_conflict`. Coordenação cliente reduz conflitos mas não substitui unicidade e transação no IAS. Falha de coordenação nunca autoriza servidor a reemitir segredo consumido.

---

## 7. Access tokens humanos e tokens de serviço

Access token humano segue `IAS-DEC-030/044` e 05/06/08: JWS `ES256` com cabeçalho, claims obrigatórios, audiência normal ou administrativa e projeção integral de papéis/capacidades conforme limites aprovados. O `sid` identifica a sessão; expiração curta padrão de dez minutos, configurável conforme §3. O frontend o conserva em memória. A API consumidora verifica localmente assinatura, `typ`, algoritmo allowlist, `kid`/JWKS, emissor, audiência, `iat`, `nbf`, `exp` e demais claims/regras aplicáveis. `clock skew` tolerado é no máximo 60 segundos conforme decisão canônica, sem alteração da duração persistida de sessão.

Revogação de sessão, desabilitação de conta/credencial e mudanças de autorização impedem novas emissões quando aplicável; o access token emitido antes da alteração ainda pode ser aceito pela validação local até sua expiração efetiva. A V1 não oferece introspecção para encurtar essa janela. Sessão administrativa não é confundida com token normal; perda de capacidade administrativa efetiva aplica revogação conforme 05 e 07.

Token de serviço tem padrão de cinco minutos e faixa do §3, audiência/escopos próprios; **não** cria `Session`, cookie humano ou família de refresh. Autenticação e emissão são servidor a servidor e permanecem sujeitas às guardas, abuse control, assinatura e contrato de 06/08/09. Esta seção não cria refresh de serviço, sessão de serviço ou acesso administrativo humano por credencial de serviço.

---

## 8. Logout, revogação e catálogo de motivos

### 8.1 Efeitos

Logout da sessão atual, revogação administrativa, desabilitação de conta, comprometimento/desabilitação de credencial, substituição administrativa de senha, perda de capacidade administrativa efetiva, excesso de sessões e reuse confirmado aplicam os conjuntos de revogação especificados em 00–07. Sessão e sua família são revogadas no mesmo efeito quando a revogação é explícita; não há duas famílias simultâneas. Uma operação já expirada não reabre sessão nem falsifica causa de revogação. Logout e revogação não podem prometer rejeição imediata de JWT previamente emitido pela API consumidora.

`credential_status: active -> disabled` por ato administrativo revoga **todas as sessões ativas da conta e famílias correspondentes** na mesma transação e impede login/refresh subsequentes. Esta é a decisão humana Q01, incorporada em 01–09: abrange sessões normais e administrativas, mantém `account_status` e confirma credencial, revogações e auditoria obrigatória no mesmo commit. Não confundir `disabled`/`credential_disabled` com `compromised`/`credential_compromised`. As guardas ordinárias e a proteção do último administrador permanecem; a desabilitação não ganha a exceção de contenção por comprometimento. Falha de efeito obrigatório impede sucesso, conforme `IAS-DEC-054/055`; `IAS-DEC-060` permanece restrita às contenções de segurança às quais já se aplica.

### 8.2 `revocation_reason`

O contrato de sessão em 08 possui `revoked_at` e `revocation_reason` juntos, nulos ou preenchidos. O catálogo fechado aprovado em Q07 é:

```text
logout
administrative_revocation
account_disabled
credential_disabled
credential_compromised
password_changed
password_replaced
authorization_reduced
session_limit_exceeded
refresh_reuse_detected
security_event
```

| Valor | Evento delimitado e efeito sobre sessões |
|---|---|
| `logout` | logout válido da própria sessão. |
| `administrative_revocation` | comando de revogação por administrador autorizado, por sessão ou conta. |
| `account_disabled` | desabilitação da conta; sessões pertinentes conforme 00/04. |
| `credential_disabled` | desabilitação administrativa da credencial de senha, Q01, todas as sessões ativas da conta. |
| `credential_compromised` | marcação confirmada de comprometimento, conjunto de revogação de 00/04. |
| `password_changed` | alteração própria autenticada: **demais** sessões exigidas pela política; a sessão autora permanece ativa com novo membro e não recebe motivo de revogação. |
| `password_replaced` | substituição administrativa de senha, com revogações exigidas por 00/04. |
| `authorization_reduced` | perda efetiva de capacidade administrativa aplicável, apenas sessões administrativas atingidas conforme 05; não inferir revogação geral por mudança de qualquer papel. |
| `session_limit_exceeded` | sessão mais antiga retirada para respeitar teto geral/subteto ao admitir nova sessão. |
| `refresh_reuse_detected` | sessão/família contidas por apresentação confirmada após a janela de cinco segundos. |
| `security_event` | reservado a evento de segurança **expressamente definido e rastreado** cuja política aprovada de contenção exija revogação e que não corresponda a valor mais específico. Não é fallback genérico para eventos futuros, falhas desconhecidas ou classificação de erro. |

Um evento com causa específica não é registrado como `security_event` por conveniência. Causa futura sem mapeamento exige revisão de política e, se externa, de 08, antes de ampliar o enum. A razão persistida na família acompanha semanticamente a causa da sessão quando ambas se revogam juntas, respeitada revisão de esquema/contrato pertinente. Expiração por prazo não cria `revoked_at` ou `revocation_reason` fictícios. O campo público de 08 §34.2 agora contém o enum fechado completo, mantendo string/null, presença obrigatória e nulabilidade conjunta com revoked_at. A sincronização contratual de Q07 foi incorporada, com revisão/aprovação coordenada pendentes.

---

## 9. Alteração própria de senha e entrega de artefatos

`POST /v1/auth/password/change` é operação da **sessão autora** apta; usa o bearer, cookie do contexto, `Origin`, CSRF e `Idempotency-Key` requeridos por 08. `IAS-DEC-058` exige, numa única transação PostgreSQL, atualização do verificador, preservação da mesma sessão e família autoras, consumo do membro corrente e criação de exatamente um sucessor, revogação das demais sessões de acordo com a política e auditoria. A prova CSRF da sessão autora é rotacionada nesse efeito conforme §10, conforme a sincronização física proposta de 07 §8.3, sujeita ao gate coordenado. Autoridade atual, controles de abuso e condições de reuso da chave idempotente são verificados conforme 07–09. Não introduzir grant de reautenticação na V1.

Quando a resposta se perde após commit, a nova senha permanece vigente, o membro antigo não volta a ser utilizável e o IAS não revela o novo segredo por idempotência. O registro idempotente não guarda senha, token, cookie, prova ou corpo completo. Se o sucessor não estiver disponível ao cliente, o caminho seguro é novo login usando a **nova senha**. Resposta perdida antes do commit não autoriza presumir que houve atualização: uma repetição passa novamente pelos controles contratuais. Não substituir a família da mesma sessão como recuperação. Quando a sessão autora for revogada por outra causa concorrente, não anunciar preservação inexistente.

---

## 10. Prova CSRF: ciclo, persistência e concorrência

### 10.1 Política humana e propriedades preservadas

Toda prova tem no mínimo 256 bits CSPRNG; apenas o digest completo `SHA-256(bytes_da_prova)` é armazenado no PostgreSQL, vinculado à sessão. O valor em claro é entregue fora do cookie e validado por comparação dos digests em tempo constante apropriada na sessão válida (`09` §16.4). `Origin` permitido continua cumulativo; CORS não é autenticação. Login emite primeira prova; refresh, alteração própria de senha e `POST /v1/auth/csrf` emitem nova prova. Logout, revogação e expiração tornam **todas** as provas da sessão imediatamente inválidas, mesmo que o prazo da antecessora ainda não tenha terminado. Prova normal não valida sessão administrativa e vice-versa.

A prova corrente e **somente a antecessora imediata** podem ser aceitas; a antecessora vence no máximo 30 segundos depois da substituição que a tornou anterior. Uma rotação posterior não prolonga nem recupera a antecessora descartada. A janela de CSRF não é a janela de cinco segundos de refresh e não autoriza segundo sucessor. Bootstrap CSRF não emite access token ou cookie novo, não estende a sessão, não muda contexto nem requer prova anterior (`08` §14.5).

### 10.2 Representação física sincronizada com 07

A baseline histórica 07 v0.2.5 continha somente `session_id`, `proof_digest`, `created_at` e `rotated_at`, incompatível com duas provas simultâneas. A revisão documental foi incorporada em **07 v0.3.0-proposta §§3.1/8.3**: uma linha por sessão, `proof_digest bytea NOT NULL` corrente, `previous_proof_digest bytea NULL` e `previous_valid_until timestamptz NULL`. Preservam-se PK/FK e `created_at` da primeira emissão. O par anterior é conjuntamente nulo ou presente; corrente e antecessora possuem 32 bytes. Com antecessora, `rotated_at IS NOT NULL` e `rotated_at < previous_valid_until <= rotated_at + 30 segundos`, preservado `rotated_at >= created_at` quando preenchido. As constraints de linha estão documentadas em 07; nenhuma migration executável foi criada. A representação está sincronizada com 09 §§16.4–16.5 e foi aprovada na baseline 01–10; permanece preservada na versão vigente aprovada de 07.

O estado compartilhado deve ser serializado pelo PostgreSQL conforme **07 §11.1**, preservando todos os locks anteriores exigidos pela operação:

- rotação isolada da prova em `POST /v1/auth/csrf`: sessão → estado CSRF. Se a validação do cookie exigir locks da família/membro, adquiri-los **entre sessão e CSRF**, nunca depois de CSRF;
- refresh e alteração própria de senha: sessão → família → membro → estado CSRF, depois de singleton e demais classes anteriores aplicáveis (§6.1);
- criação no login: inserir o estado CSRF na fase de escritas posteriores à coordenação necessária da sessão/família/membro.

Não adquirir CSRF antes da sessão, família ou membro necessários para depois esperar por eles. Essa descrição contextual não redesenha a ordem global nem torna dispensáveis as guardas do cookie no bootstrap. Em cada rotação admitida, após conferir sessão válida e capturar `T` sob locks:

```text
previous_proof_digest = proof_digest corrente imediatamente anterior
previous_valid_until = T + 30 segundos (no máximo)
proof_digest = SHA-256(nova_prova)
rotated_at = T
```

Se já havia antecessora, sua digest/prazo são **descartados**, ainda que não vencidos. A terceira emissão admite apenas terceira corrente e segunda antecessora: a primeira deixa de ser aceita, logo nunca existem três provas válidas. Validação posterior usa leitura coerente do estado da sessão/prova e tempo da decisão após locks pertinentes; aceitar corrente, ou antecessora imediata com `agora < previous_valid_until`, além das demais guardas. A regra de fronteira exata em `previous_valid_until` é expiração (`>=` vence), sem tolerância extra de clock. Um request já iniciado não recebe direito de confirmar depois de revogação/expiração ou troca que descartou sua prova; revalidar antes da efetivação. Revogação explicitamente confirmada invalida por estado da sessão mesmo que a linha CSRF permaneça para limpeza posterior.

Limpeza remove o par anterior vencido sob o mesmo lock/ordem, com comparação temporal autoritativa; não apaga corrente apta nem restaura prova anterior. Uma limpeza concorrente com rotação deve serializar e reavaliar os valores confirmados. O índice existente por PK de `session_id` basta ao lookup por sessão; índices extras de limpeza somente se justificados por medição em 07/13. A alteração exigirá migration versionada e plano de reversão tecnicamente seguro em etapa futura autorizada; **09 §§16.4–16.5 já foram sincronizados documentalmente** com corrente/antecessora, sem mudar algoritmo ou entropia. Nenhuma migration foi criada ou executada nesta tarefa. 03 §14.5 permanece conceitual; 08 não exige novo campo ou rota pelo desenho proposto.

### 10.3 Bootstrap e abas

`POST /v1/auth/csrf` exige `context` explícito, cookie correspondente ainda utilizável e `Origin` presente/permitido. Não pede bearer, `X-CSRF-Token` anterior nem `Idempotency-Key`. Responde `200 {"csrf_token":"<opaque>"}` após confirmar a substituição; cookie/estado inválido retorna `401 authentication_failed` genérico, `Origin` inadequado retorna `403 origin_not_allowed`, conforme 08. Não aceitar predecessor **consumido** como cookie apto para bootstrap: a sobreposição de provas não ressuscita refresh. Não entregar prova preparada caso a transação que a vincularia falhe. A resposta perdida após commit também não permite reconstruir a prova em claro do digest; uma nova chamada apta pode criar outra, sujeita a concorrência e aos mesmos limites.

O cliente deve serializar por contexto operações que rotacionam refresh e coordenar/distribuir a prova CSRF corrente entre abas, sem persistir access token. Também deve coordenar bootstrap e alteração própria de senha. Nenhuma coordenação cliente garante que respostas chegarão na ordem de commits: com três emissões, a primeira prova pode ter sido descartada antes de sua resposta chegar. Requests em voo que usem a antecessora imediata só funcionam durante a sobreposição; os que carreguem prova mais antiga recebem falha CSRF contratual. O cliente deve descartar resposta reconhecidamente obsoleta e recuperar prova corrente via bootstrap **somente se possuir cookie ainda utilizável**, sem loops. Não criar endpoint, nonce, fingerprint ou estado adicional de cliente obrigatório por inferência. A forma concreta de sincronização entre abas integra a implementação consumidora e deverá ser ensaiada em 13.

---

## 11. Retenção operacional e privacidade

Durante todo o período em que sessão/família possa produzir efeitos, preservar cadeia e digests consumidos necessários à detecção de replay. Depois do encerramento definitivo por revogação ou expiração da sessão/família, preservá-los **por 30 dias** e então torná-los elegíveis para purga controlada. Expiração começa a contagem sem inventar `revoked_at`; prazo de descarte deve ser calculado do instante efetivo de encerramento, não de `issued_at` do primeiro membro. Tarefas de purga não reabrem família, não eliminam detecção enquanto ela puder renovar e não removem evidências de auditoria com retenção própria.

`refresh_tokens` tem FKs compostas de predecessor para sucessor e índices/uniqueness em 07 §6.3. A purga precisa respeitar a ordem referencial, concorrência, as retenções da sessão/família e eventual anonimização. O protocolo físico definitivo, os lotes, privilégios operacionais, auditoria de limpeza e interação com outros prazos ficam em 12/07 antes de implementar. Segredos e digests de refresh/CSRF não entram em logs nem eventos, conforme 09. A retenção operacional de 30 dias não altera a política de auditoria de segurança.

---

## 12. Falhas e limites de responsabilidade

| Falha | Comportamento exigido |
|---|---|
| PostgreSQL/lock/controle de abuso obrigatório indisponível | negar admissão, refresh ou operação dependente; não substituir estado compartilhado por cache de processo; readiness conforme 06/09. |
| Preparação de assinatura ou segredo falha antes do commit | não confirmar novo membro/sessão nem anunciar sucesso. |
| Transação falha | nenhum estado de sucesso parcial nem segredo de sucessor entregue. Tentativas recusadas preservam controles/auditoria que devam ser confirmados separadamente conforme 07/09. |
| Resposta HTTP se perde após commit | manter estado confirmado; não reconstruir/reemitir segredo ou prova perdida pelo digest; aplicar recuperação contratual específica. |
| Revogação de segurança persiste e auditoria ordinária falha | contingência durável `IAS-DEC-060`, se persistível no PostgreSQL; caso contrário falhar fechado, sem alegar revogação concluída. |
| CSRF, cookie ou `Origin` inadequados | erro do contrato 08; não revelar estado interno de sessão nem produzir novo membro. |
| Token previamente emitido na API consumidora | validação local até expiração efetiva; nenhuma promessa de revogação remota imediata na V1. |

A transação com aplicação consumidora não é distribuída. Sessão e token não representam matrícula, pagamento, assinatura ou propriedade de recurso. Nenhum estado de sessão derivado é materializado por conveniência se 04/07 não o preveem.

---

## 13. Reautenticação e introspecção

No documento-base, reautenticação por escopo e introspecção seletiva são conceitos de evolução. `IAS-DEC-009` e `IAS-DEC-010` estabelecem esses conceitos; `IAS-DEC-026` delimita sua exclusão da V1. A rastreabilidade direta inclui `IAS-REQ-FUN-044` a `IAS-REQ-FUN-048` e `IAS-REQ-DEC-014` de 01; 02 §17; 03 §18.1; 04 §15; 06 §31; 08 §§13/40.1; e 09 §5.3. Esta seção fixa apenas a fronteira: alteração própria de senha na V1 usa seus fatores e guardas contratuais atuais; não ganha grant adicional por causa do título deste documento. Não criar endpoint, grant, token, tabela, estado de recência ou regra de introspecção inferidos. Futuro módulo exigirá decisão, contrato, modelagem, segurança, validação e aprovação próprios antes da implementação. A validação local da API consumidora permanece padrão da V1.

---

## 14. Rastreabilidade e pendências

| Tema | Autoridade vigente / especialização | Revisão, sincronização ou detalhamento necessário |
|---|---|---|
| Durações e tetos | `IAS-DEC-027/028`, 04 §6, 07 §6.1, Q02 humana | Formalizar parâmetro cruzado do §3 e validação de configuração em 11. |
| Refresh, reuse e cinco segundos | `IAS-DEC-029/053/054/055`, 03 §10, 04 §§6–8, 06 §12, 07 §§6/11.1, 08 §14.2, **09 §18** | Q09 é especialização proposta; revisar espera/tempo e risco residual em 09/13, sem prometer distinção de atacante. |
| Digest de refresh | 00 `IAS-DEC-029`, 07 §6.3, Q13 e autorização subsequente para proposta | Remissão de 07 §6.3 e construção de 09 §18 incorporadas e aprovadas no gate coordenado de §14.4. |
| Catálogo de revogação | Q07 humana, 04 §6, 07 §6.1, 08 `SessionRepresentation` | Enum/mapeamento incorporados em 08 §34.2; security_event delimitado, sem fallback; aprovação coordenada pendente. |
| Alteração própria de senha | `IAS-DEC-058`, 04, 07 §§6.3/9/11.1–11.2, 08 §§14/28 | §9 de 07 rege idempotência; ordem global em §11.1, preservada com CSRF e falha de entrega. |
| CSRF, Origin, duas provas | `IAS-DEC-032/053/054`, 03 §14.5, 07 §8.3, 08 §14.5, 09 §16.4–16.5, Q14–Q16 humanas | Schema 07 e descrição 09 revisados e aprovados documentalmente; migration e evidência executável permanecem não autorizadas. |
| Retenção | Q12 humana, 03 §10, 07 §6.3, 09 minimização | Definir purga em 12 sem confundir cadeia e auditoria. |
| Reauth/introspecção | `IAS-DEC-009/010/026`; 01 `IAS-REQ-FUN-044–048`/`IAS-REQ-DEC-014`; especializações listadas em §13 | Continuar fora da V1, sem fluxo executável novo. |

### 14.1 Matriz da rodada preparatória

| Questão | Origem na rodada | Tratamento nesta proposta |
|---|---|---|
| Q01 | decisão humana | §8.1: `Credential.disabled` revoga sessões e famílias ativas. |
| Q02 | faixas: decisão humana; relação cruzada: recomendação posteriormente autorizada para proposta | §3: intervalos preservados e `absolute_timeout > idle_timeout`. |
| Q03 | derivação | §3.2: cálculo e truncamento de `idle_expires_at`. |
| Q04 | inferência técnica examinada nesta revisão | §5: fórmula definida e coerente com os caminhos de extensão; não é decisão humana autônoma. |
| Q05 | marcada D no registro histórico; reclassificada como especialização proposta | §3.2: 04 delega a precedência; opção pelo absoluto requer aprovação expressa do 10, sem novo campo público. |
| Q06 | regra anterior/detalhe físico | §4: `created_at ASC, id ASC`. |
| Q07 | decisão humana | §8.2: catálogo fechado e mapeamento delimitado. |
| Q08 | regra anterior e classificação operacional | §6.2: conflito seguro sem novo sucessor. |
| Q09 | marcada D no registro histórico; reclassificada como especialização operacional proposta | §6.2: valor exato, origem temporal e classificação dentro do máximo canônico; aprovação expressa do 10 ainda necessária. |
| Q10 | regra anterior | §6.3: resposta perdida após commit de refresh. |
| Q11 | regra anterior | §9: alteração própria de senha e resposta perdida. |
| Q12 | decisão humana | §11: retenção operacional após encerramento. |
| Q13 | proposta técnica autorizada para elaboração, sem aprovação final deste documento | §5: SHA-256 integral e comparação com HMAC. |
| Q14 | decisão humana | §10.1: quando gerar e substituir prova CSRF. |
| Q15 | decisão humana | §10.1–10.2: até 30 segundos, corrente e antecessora. |
| Q16 | decisão humana, protocolo de cliente ainda especializado | §10.2–10.3: concorrência e coordenação entre abas. |
| Q17 | contrato anterior e derivação da política CSRF | §10.3: bootstrap, sem nova rota. |
| Q18 | decisão anterior | §13: introspecção e reautenticação futuras. |

### 14.2 Escopo desta revisão e invariantes preservados

IAS-REV-GLOBAL-001–005 motivam a sincronização escrita de Q01 em 01–09, Q07 em 08, CSRF em 07/09, digest de refresh em 07/09 e fontes/rastreabilidade de 01/02. São mudanças comportamentais, contratuais, físicas documentais e especializadas, acompanhadas de ajustes editoriais; não são aprovação automática. REV-10-009/010 e sua correção de TTL/`expires_in` permanecem preservados.

Permanecem: decisões de 00; rotas, campos públicos, tipos, códigos, cookies, claims, scopes e estados; limites de sessão; ordem global de locks; transação PostgreSQL; janela técnica máxima de cinco segundos; política humana CSRF de até trinta segundos; duração padrão de serviço; armazenamento de access token e efeitos de 09-QH-001. A inclusão física do par anterior CSRF e a restrição pública do enum Q07 são expressas, não ocultadas como mudanças meramente editoriais. Q05/Q09 e digest continuam propostas técnicas sujeitas à aprovação documental; decisões humanas já tomadas não são reabertas.

### 14.3 Critérios de revisão documental

1. Todos os motivos de revogação existentes mapeados sem fallback genérico e sem nova causa contratual implícita.
2. Sessão, família e membro distinguíveis; expiração temporal não vira revogação fictícia.
3. Uma só família por sessão renovável e um só membro corrente; nenhum segredo reemitido após consumo/commit perdido.
4. Cinco segundos tratados como tolerância com risco residual, sem suposta identificação do cliente por tempo.
5. Prova CSRF limitada a corrente e antecessora por no máximo 30 segundos, com 07/09 sincronizados e aprovados no gate coordenado de §14.4.
6. Durações configuráveis obedecem a faixas e à relação cruzada; prazos reavaliados após locks, sem extensão do absoluto.
7. Estrutura das respostas e falhas públicas de 08 preservadas; restrição semântica de `ServiceTokenResponse.expires_in` revista para TTL efetivo em segundos, de 60 a 600, padrão 300; impacto contratual sujeito ao gate coordenado. Reautenticação/introspecção permanecem fora da V1.
8. Rastreabilidade de cada item aprovado, derivado e proposto visível; nenhuma validação executável declarada.

### 14.4 Gate coordenado e pendências independentes

**Estado:** **Aprovado** — v0.4.2-proposta, em 2026-09-25. As sincronizações de Q01, Q07, CSRF e digest de refresh foram efetivamente incorporadas nas versões de §14.5. REV-10-009/010 permanecem preservados. Nenhuma versão herda aprovação histórica.

```text
sincronização documental do pacote completo 01–10 — incorporada
→ revisão técnica independente global — concluída com aprovação recomendada, conforme informado pelo responsável
→ aprovação humana coordenada das versões exatas de §14.5 — concedida expressamente em 2026-09-25
→ vigência documental conjunta — estabelecida em 2026-09-25
```

A aprovação expressa encerra o gate documental da baseline 01–10 e abrange Q05, Q09, a relação cruzada de prazos e a construção SHA-256 de refresh tal como revisadas. Preserva-se sua origem como especializações técnicas; não se atribuem retroativamente novas decisões humanas à rodada preparatória. Os relatos de revisão e pendências anteriores em §§14.6–14.9 permanecem como histórico do ciclo agora encerrado.

Os documentos `07-esquema-do-banco.md`, `11-provisionamento-e-configuracao.md` e `12-observabilidade-auditoria-e-retencao.md` estão **Aprovados**. Configuração e operação concretas estão documentadas em 11; purga/retenção operacional, em 12. A elaboração documental de `13-testes-e-validacao.md` está liberada para especificar a evidência de concorrência, segurança e falhas; implementação, migrations, deploy e validação executável continuam **não autorizados**. Aprovação documental e autorização de implementação são atos distintos. Nenhum trecho deste gate autoriza código, migration, testes, banco, build, runtime ou deploy.

### 14.5 Sincronizações incorporadas e estado das reservas

A reserva histórica Q46 foi encerrada pela **decisão humana 10-Q01**, registrada em `historico/rodada-autorizacao-2026-09/rodada-de-decisoes-10.md` §2. A integração está escrita em 01–09: `active → disabled` revoga todas as sessões ativas da conta, normais e administrativas, e famílias correspondentes, impede login/refresh e confirma auditoria no mesmo efeito transacional; não altera account_status nem promete revogação instantânea global de access tokens já emitidos. Motivos e guardas de compromised permanecem distintos.

| Documento | Versão anterior → versão aprovada | Sincronização incorporada / evidência |
|---|---|---|
| 00 | 4.3.0 → inalterada | Autoridade superior preservada; Q01 preenche reserva e Q02 delegação de DEC-027; nenhuma promoção automática. |
| 01 | 2.4.0-proposta → 2.5.0-proposta | FUN-015/§24: Q01 e Q46 encerrada; metadados distinguem fonte superior, base histórica e rodada 10-Q01/Q02. TTL preservado em DEC-015/022. |
| 02 | 2.2.0-proposta → 2.3.1-proposta | §5.7, CRED-003, §§16.4/19.1: fluxo, falha, pós-condições, efeitos e critérios Q01. INT-004 inclui DEC-015/022 na rastreabilidade. |
| 03 | 2.1.1 → 2.2.1-proposta | §8.2 e matrizes §§20.3/21: Q01; §27.4 qualificado como histórico. Entidades/cardinalidades preservadas. |
| 04 | 2.2.0-proposta → 2.3.2-proposta | §§3/5/6/8/13/17.2: efeito composto Q01 sem novo estado/predicado. §§19/20 preservam registros históricos. |
| 05 | 1.2.0 → 1.3.0-proposta | §§6/7.1/9/16.2: Q46 encerrada por Q01, sem ampliar capacidade, autoridade ou exceção de contenção. |
| 06 | 1.2.0-proposta → 1.3.1-proposta | §§13/19.1/32.2: Q01 na mesma transação compartilhada, sem chamar consumidor para completar efeito. |
| 07 | 0.2.5 → 0.3.0-proposta | §§3.1/8.3: corrente/antecessora, checks e prazo; §§4.2/11.2: Q01; §6.3: SHA-256 integral proposto; §§11.3/14/15: cenários, rastreabilidade e gate. Ordem global de §11.1 preservada. |
| 08 | 0.3.0-proposta → 0.4.1-proposta | §17.2: contrato Q01; §34.2: enum autocontido Q07 required/nullable, security_event delimitado; §§18.1/34.3/41/46: remissões e critérios. TTL/expiração de serviço preservados; §§14.2/28.5 corrigidos pelo parecer complementar (§14.8). |
| 09 | 1.1.0-proposta → 1.2.0-proposta | §§16.4–16.5: dois digests e tempo constante apropriado; §18: Q01/digest SHA-256 proposto e risco de replay rápido; §§35/37.5/38/40: separação, riscos, dependências e rastreabilidade. Histórico integral preservado. |
| 10 | 0.3.0-proposta → 0.4.2-proposta | Remissões §§5/8.2/10.2/14 e gate atualizados para incorporação concluída; nenhuma política redesenhada. |

**Q07:** 08 §34.2 contém exatamente os onze valores de §8.2, com revoked_at/revocation_reason required e nullable, ambos nulos ou preenchidos; expiração sozinha não preenche o par. A sincronização contratual está concluída como proposta.

**CSRF:** 07 §§3.1/8.3 e 09 §§16.4–16.5 contêm corrente e antecessora imediata na mesma linha, digests integrais de 32 bytes, par anterior conjuntamente nulo/presente e `rotated_at < previous_valid_until <= rotated_at + 30 segundos`, com rotated_at obrigatório quando houver antecessora. Terceira emissão descarta a mais antiga; encerramento da sessão invalida ambas. Ordem global preservada; nenhuma migration criada/executada.

**Refresh:** 07 §6.3 e 09 §§18/35 contêm a proposta de SHA-256 dos bytes exatos do segredo CSPRNG >=256 bits, 32 bytes em bytea, mantendo lookup/UNIQUE; senha humana continua Argon2id. A escolha conserva sua autoridade de proposta especializada.

Na v0.2.0-proposta essas integrações estavam preparadas; v0.3.0-proposta incorporou somente TTL. Esses fatos permanecem no changelog. A v0.4.0-proposta incorporou o restante da sincronização; a v0.4.1-proposta acrescenta o alinhamento semântico de refresh e a conferência de §14.8, sem declarar aprovação. Base histórica e rodada preparatória permanecem intactas, inclusive a remissão histórica de Q08 a 09 §16; a referência especializada correta continua 09 §18.

### 14.6 Parecer e correções de REV-10-009/010

**Registro da correção de TTL realizada em v0.3.0-proposta e preservada nesta versão:** os números da tabela abaixo identificam aquela entrega. As versões atuais e as alterações adicionais de Q01/Q07/CSRF/digest constam de §14.5; as afirmações de preservação de 03/05/07 abaixo se referem exclusivamente ao escopo de TTL.

**REV-10-009 — concordância integral.** A correção anterior era incompleta: a divergência não estava apenas em 09 §20.3. A leitura integral identificou duração fixa também em 01 IAS-REQ-DEC-022, 02 IAS-UC-INT-004, 04 §10, 06 §15 e 08 §§23.3/34.2. Corrigir somente 08/09 deixaria requisitos e especializações contraditórios. O pacote agora incorpora as alterações abaixo, com vigência ainda condicionada ao gate de §14.4.

**Autoridade — DEC-027, DEC-034 e 10-Q02.** `IAS-DEC-027` apresenta durações **padrão** e permite configuração por instância dentro de limites seguros definidos posteriormente. `IAS-DEC-034` descreve cinco minutos, mas não fixa expressamente um máximo nem afasta a configurabilidade. A leitura conjunta coerente conserva cinco minutos como padrão; 10-Q02 humana preenche a delegação com mínimo de um e máximo de dez minutos. Não há contradição canônica que exija modificar 00 ou criar novo IAS-DEC. Não se reduz Q02 a cinco minutos por iniciativa editorial nem se pede novamente a escolha da faixa. A aprovação humana já existente de Q02 não equivale à aprovação das novas versões: a consolidação normativa em 01 e as revisões especializadas/contratual dependem de revisão e aprovação coordenada.

| Documento / versão proposta | Local corrigido | Natureza e efeito |
|---|---|---|
| 01 v2.4.0-proposta | IAS-REQ-DEC-015 e IAS-REQ-DEC-022 | Normativa: consolida padrão 5 min, mínimo 1 e máximo 10, configuráveis por instância, subordinados a DEC-027/034 e Q02; sem novo requisito ou decisão canônica. |
| 02 v2.2.0-proposta | IAS-UC-INT-004, fluxo 4 e critérios de aceite | Comportamental: remove duração fixa de cinco minutos da emissão e dos critérios; mantém atores, guardas, audiência e escopos. |
| 04 v2.2.0-proposta | §10 | Especializada: sincroniza duração e remete à validação/inativação de 08/09, sem mudar estados ou efeitos de inativação. |
| 06 v1.2.0-proposta | §15 | Especializada: emissão usa TTL configurado, preservando ES256, guardas e arquitetura, sem sessão ou refresh de serviço. |
| 08 v0.3.0-proposta | §§23.2, 23.3 e 34.2 | Contratual: distingue padrão/faixa e define `expires_in` como TTL efetivo inteiro em segundos de 60 a 600, com 300 no padrão. |
| 09 v1.1.0-proposta | §§20.3, 37.2 e remissão em §38 | Segurança: substitui máximo cinco pela faixa escolhida e registra a janela residual correspondente, preservando 09-QH-001. |
| 10 v0.3.0-proposta | §§1.1, 3.1 e 14 | Rastreabilidade e gate: registra alterações efetivas, pareceres, versões propostas e aprovação coordenada; demais pendências não são encerradas. |

**REV-10-010 — concordância integral.** `ServiceTokenResponse.expires_in` deixou de ser descrito como 300 associado à duração fixa de cinco minutos. O campo continua inteiro e informa o TTL **efetivamente emitido**, em segundos: mínimo **60**, máximo **600**, inclusive; padrão **300**. Exemplos: 1 minuto → 60; 5 minutos → 300; 10 minutos → 600. O JSON com 300 permanece exemplo válido da configuração padrão, sem obrigar os demais valores a serem 300. Clock skew não integra o valor emitido.

Trata-se de **revisão semântica da restrição do schema/contrato público**, não de mudança meramente editorial nem de ausência de mudança contratual. A estrutura da resposta, nome/tipo/presença/nullability dos campos, rota, códigos HTTP, claims e scopes permanecem iguais. Clientes que presumiam 300 precisam ser considerados na revisão de compatibilidade e passar a respeitar o valor devolvido; não se presume compatibilidade universal. O gate não dispensa IAS-DEC-042 nem as regras de evolução de 08 §33 para eventual contrato implantado; esta entrega não autoriza rollout nem altera `/v1`.

**Risco residual e invariantes de serviço.** O token permanece curto, com audiência e escopos explícitos, sem `Session`, cookie humano ou refresh. `ServiceClient` inativo bloqueia novas emissões; `ServiceCredential` inativa/substituída bloqueia o segredo para novas emissões sem invalidar, por si só, tokens já emitidos; eventual endpoint IAS autenticado por serviço consulta o estado corrente do cliente. Consumidor que valida localmente pode continuar aceitando o token até `exp`, correspondente ao TTL configurado de até dez minutos. Não há revogação instantânea global. A tolerância de validação de até 60 segundos permanece separada, sem ampliar TTL/`expires_in` nem permitir alegar corte absoluto global em dez minutos.

**Documentos preservados.** 00 v4.3.0 contém delegação suficiente e não precisa de nova decisão canônica. 03 v2.1.1 já diz duração **padrão** de cinco minutos em §15.2, sem teto conflitante. 05 v1.2.0 não fixa TTL de serviço incompatível e mantém a separação entre autorização humana e serviço. 07 v0.2.5 não contém restrição física de TTL de serviço a sincronizar; a incompatibilidade CSRF é pendência distinta. Documento-base e rodada 10 v0.1.0 permanecem evidências históricas intactas. Referências a cinco minutos de cache JWKS, janelas de abuso ou outros parâmetros não são TTL de serviço e permanecem inalteradas.

**Estado:** correções escritas e submetidas a nova revisão técnica do pacote completo; aprovação humana coordenada e vigência pendentes. Não existe nova pergunta de decisão sobre Q02. Metadados, changelogs e qualificações históricas são ajustes editoriais/de rastreabilidade que acompanham mudanças normativas, comportamentais, especializadas e contratuais explicitadas acima.

### 14.7 Conferência desta revisão

IAS-REV-GLOBAL-001–005: concordância com os cinco achados após confronto das fontes. 001: layout singular não suportava a política humana de duas provas; 002: Q01 já estava decidida, faltava propagação incluindo o contrato 08; 003: enum público precisava constar integralmente em 08; 004: segurança e remissão física precisavam registrar a proposta de SHA-256, sem promovê-la; 005: fontes de Q02 e rastreabilidade de INT-004 precisavam explicitação editorial.

REV-10-001–008 permanecem preservados; a incorporação de Q01 antes preparada em REV-10-006 está agora executada documentalmente. Fórmula Q04, sucessor/família únicos, perdas de resposta, retenção e decisões CSRF não foram redesenhados. As faltas de sincronização física/contratual foram corrigidas como propostas, conforme §14.5.

Conferência de TTL: padrão 5 min, faixa 1–10 min, expires_in inteiro de 60 a 600 segundos e padrão 300, correspondente ao TTL efetivamente emitido; clock skew separado. Mantidos isolamento por aplicação, sessões stateful, cinco sessões totais/duas administrativas, JWT curto validado localmente, refresh de uso único, janela técnica máxima de cinco segundos, ausência de reemissão de segredo, fronteira IAS/domínio e reauth/introspecção fora da V1. O catálogo Q07 e o par físico anterior CSRF são alterações expressas desta proposta; nenhuma rota, campo público, código de erro, capability, estado ou regra de rate limiting foi acrescentado.


A conferência é exclusivamente documental: leitura, busca cruzada e revisão dos diffs. Não foram executados testes de software, migrations, build, runtime, deploy ou medição de comportamento, nem criados commits, tags ou pushes. Nova revisão técnica independente do pacote e aprovação humana coordenada permanecem pendentes.


### 14.8 Parecer complementar: classificação contratual do conflito de refresh

**Concordo com o achado do revisor de 2026-09-25.** O 08 §§14.2/28.5 atribuía ao IAS reconhecimento de concorrência legítima, enquanto §6.2 deste documento explicita que o intervalo não distingue cliente legítimo de atacante com artefatos aptos. A divergência era semântica do contrato, não nova política a decidir. O 08 v0.4.1-proposta agora descreve reapresentação de membro já consumido, ainda identificável e sujeito às demais guardas, dentro da janela técnica contada de consumed_at. Preserva 409 refresh_conflict, rota, payload, não emissão/reemissão de artefatos, ausência de revogação somente por esse evento dentro da janela e contenção do reuse confirmado após ela. O cliente mantém no máximo uma tentativa controlada, sem garantia de recuperação nem extensão do prazo. Não se altera a especialização Q09, que continua proposta sob o máximo canônico de cinco segundos.

**Confronto com o documento-base disponível no repositório:** `historico/IAS-arquitetura-proposta.md` foi lido integralmente nesta execução. §§12–13 distinguem access token validado localmente e sessão persistente; §13.3 estabelece vínculo, revogabilidade, rotação e envio da renovação apenas ao IAS; §18 exige sessão válida e conta apta; §35 deixa estratégia completa de refresh, rotação e API sem definição definitiva. O documento-base não afirma reconhecimento de legitimidade por tempo nem fixa a classificação de replay. `00` IAS-DEC-008/029/032 especializa essa base: token opaco de uso único, rotação atômica, erro seguro sem reemissão dentro de janela máxima de cinco segundos, contenção fora dela e serialização cliente. A redação corrigida de 08 e a proposta Q09 são compatíveis com essas fontes; não há contradição que exija alterar 00 ou o histórico.

A base histórica também contempla introspecção e reautenticação como conceitos de evolução; a delimitação posterior de IAS-DEC-026 e §13 deste documento as mantém fora da V1. Não são lacunas a preencher neste pacote. Demais escolhas posteriormente especializadas — estado compartilhado, transações, tokens/TTL, CSRF, autorização e fronteira de domínio — permanecem subordinadas a 00/01 e à autoridade expressa de cada proposta. A ausência do documento-base no conjunto recebido pelo revisor limita aquele parecer, mas não a conferência local aqui registrada; não se atribui ao revisor uma verificação que ele não realizou.

**Ampliação fundamentada da correção:** a busca própria encontrou em 02 IAS-UC-AUTH-002 o critério “concorrência legítima e reutilização são diferenciadas”, além de referências ambíguas em 03 §16.4, 04 §8 e 06 §12. Foram alinhadas à classificação técnica de 10 §6.2, sem alegar reconhecimento de legitimidade e sem nova política. As versões exatas resultantes estão em §14.5.

**Nova conferência cruzada local:** 01–06 preservam Q01 e distinção de estados/autoridade; 07 mantém layout CSRF e ordem de locks; 08/09/10 alinham contrato, ameaça e protocolo de refresh sem alegar legitimidade reconhecida; Q07, digest proposto, TTL e expires_in permanecem preservados. Q05, Q09, absolute_timeout > idle_timeout e SHA-256 de refresh continuam propostas especializadas. Esta conferência não substitui nova revisão técnica independente global nem aprovação humana coordenada das versões exatas de §14.5. O pacote permanece proposto, sem vigência conjunta ou autorização de implementação; nenhum teste de aplicação, migration, build, banco, runtime ou deploy foi executado.


### 14.9 Conferência final pendente e precisão de 04 §8

Concordância com o novo parecer: a expressão da tabela de 04 §8 ainda sugeria classificação por concorrência. Em 04 v2.3.2-proposta, foi substituída por “não revogar somente por essa reapresentação dentro da janela técnica”, preservando os demais elementos da linha e a política de §6.2 deste documento. Esta v0.4.2-proposta apenas registra a correção e atualiza o inventário das versões exatas.

O pacote de revisão final inclui o conteúdo integral de `historico/IAS-arquitetura-proposta.md`, além de 00–10, rodada 10 e relatório. A inclusão permite a conferência independente que faltou ao revisor; não declara essa conferência já realizada por ele. Permanecem pendentes a verificação final dessas condições e, se favorável, a aprovação humana coordenada. Nenhuma vigência conjunta, aprovação automática ou autorização de implementação é registrada.
