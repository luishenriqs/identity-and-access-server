# Identity and Access Server — IAS

## Estados e transições

**Versão:** `2.3.2-proposta`  
**Status do documento:** Aprovado  
**Data:** 2026-09-25  
**Data de aprovação histórica anterior:** 2026-09-20  
**Data da sincronização normativa anterior:** 2026-09-22  
**Data da correção editorial anterior:** 2026-09-22  
**Pré-requisito da aprovação original:** `03-entidades-e-relacionamentos.md`, versão `1.1.0`, aprovada e sincronizada em 2026-09-20  
**Fontes utilizadas na aprovação original:** `00-decisoes-canônicas.md` versão `3.0.0`, `01-requisitos-consolidados.md` versão `1.1.0`, `02-casos-de-uso-e-atores.md` versão `1.1.0` e `03-entidades-e-relacionamentos.md` versão `1.1.0`  
**Fontes da sincronização de 2026-09-21:** `00-decisoes-canônicas.md` versão `4.0.1`, `01-requisitos-consolidados.md` versão `2.0.1`, `02-casos-de-uso-e-atores.md` versão `2.0.1` e `03-entidades-e-relacionamentos.md` versão `2.0.1`  
**Fontes da revisão histórica v2.1.1:** 00 v4.2.1, 01 v2.2.1, 02 v2.1.1 e 03 v2.1.1  
**Escopo:** estados lógicos, eventos, guardas, transições e efeitos compostos da V1

**Revisão editorial pós-aprovação do 05:** 2026-09-21 — continuidade, gate e rastreabilidade atualizados; versão documental e conteúdo técnico preservados.

**Registro da aprovação coordenada — 2026-09-25:** aprovado o conteúdo integral desta versão na baseline 01–10, sem alteração técnica. O identificador de versão revisado, inclusive o sufixo `-proposta`, é preservado para rastreabilidade e não indica o estado atual. Menções à proposta, à revisão ou à aprovação pendente nos registros anteriores documentam o ciclo encerrado; o estado vigente é **Aprovado**, conforme `10` §14.4. A aprovação abrange as especializações técnicas revisadas, sem reclassificá-las retroativamente como decisões humanas da rodada preparatória.

**Pacote final de sincronização — 2026-09-25:** Q01 foi incorporada em 01–09; Q07 em 08; CSRF e digest de refresh em 07/09. TTL de serviço e `expires_in` preservados. Esta versão está **Aprovada** por autorização expressa do responsável pelo projeto em 2026-09-25, após conclusão da revisão técnica independente com aprovação recomendada, conforme informado pelo responsável. A aprovação humana coordenada de 01–10 estabelece sua vigência documental conjunta; implementação não autorizada. Versões e evidências em `10` §§14.4–14.7.

**Registro histórico de REV-10-009/010 (2026-09-24; não descreve o pacote atual):** `2.2.0-proposta` é proposta, não aprovada. A versão anterior `2.1.1` e seus registros de aprovação permanecem históricos; não aprovam esta revisão. A sincronização de TTL de serviço está escrita no pacote 01 v2.4.0-proposta, 02 v2.2.0-proposta, 04 v2.2.0-proposta, 06 v1.2.0-proposta, 08 v0.3.0-proposta, 09 v1.1.0-proposta e 10 v0.3.0-proposta, subordinada a `00` v4.3.0, à consolidação proposta em `01` e a 10-Q02 humana. O fluxo obrigatório é: correção documental do pacote → revisão técnica do pacote completo → aprovação humana coordenada das versões alteradas → vigência conjunta. Até esse gate, as alterações não são baseline aprovada. Ver `10` §§14.4–14.6. As demais integrações de Q01, Q07, refresh e CSRF não são executadas nesta revisão; não há autorização de implementação.

### Histórico de versões

| Versão | Data | Síntese |
|---|---|---|
| `2.3.2-proposta` | 2026-09-25 | Precisão normativa pontual em §8: não revogar somente por essa reapresentação dentro da janela técnica; restante da linha e política preservados. Proposta sob o mesmo gate coordenado. |
| `2.3.1-proposta` | 2026-09-25 | Parecer complementar de refresh: classificação técnica por reapresentação/janela não comprova legitimidade; alinhamento com 00 IAS-DEC-029 e 10 §6.2, preservando políticas. Proposta sob o mesmo gate coordenado. |
| `2.3.0-proposta` | 2026-09-25 | IAS-REV-GLOBAL-001–005: Q01 nas transições, guardas e efeitos cruzados; estados e predicados preservados. Proposta sujeita a nova revisão global e aprovação humana coordenada; sem autorização de implementação. |
| `2.2.0-proposta` | 2026-09-24 | Sincronização especializada da duração do token de serviço em §10 com 10-Q02; REV-10-009. Estados e efeitos de inativação preservados. Proposta sujeita a revisão e aprovação humana coordenada; aprovação anterior não transferida. |
| `2.1.1` | 2026-09-22 | Correção editorial de fontes, estado vigente e limite de detalhamento da transação já aprovada; máquinas de estado preservadas. |
| `2.1.0` | 2026-09-22 | Sincronização dos invariantes de Q52 e encaminhamentos de Q64/Q74 com `IAS-DEC-058`–`IAS-DEC-060`; máquinas de estado preservadas. |
| `2.0.4` | 2026-09-22 | Sincronização exclusivamente editorial da aprovação de 06 v1.0.0 e do gate de elaboração documental de 07; estados e transições preservados. |
| `2.0.3` | 2026-09-22 | Precisão de metadados e reconhecimento das revisões 2.0.2/2.0.3; estados, guardas e efeitos preservados. |
| `2.0.2` | 2026-09-22 | Sincronização editorial do estado de Q59, Q62 e Q67 e do gate 06/07; transições preservadas. |
| `2.0.1` | 2026-09-21 | Correção exclusivamente editorial da referência ao documento 03 no cabeçalho; estados, eventos, guardas, transições e efeitos preservados. |
| `2.0.0` | 2026-09-21 | Sincronização normativa com `IAS-DEC-043` a `IAS-DEC-052` e `IAS-REQ-FUN-059` a `IAS-REQ-FUN-075`; incorporados efeitos sobre vínculos inativos, versão de autorização, perda administrativa, último administrador e auditoria coordenada, sem criar novos estados. |
| `1.0.1` | 2026-09-20 | Correção exclusivamente editorial de rastreabilidade: distinção entre as versões `1.1.0` de 02/03 utilizadas na aprovação original e as versões vigentes `1.1.1`, sem alteração normativa, comportamental ou do modelo; aprovação e gate de `1.0.0` preservados. |
| `1.0.0` | 2026-09-20 | Aprovação documental após sincronização normativa de `IAS-DEC-028` e revisão cruzada de 00 a 04; gate liberado para `05-modelo-de-autorizacao.md`. |
| `0.4.0` | 2026-09-20 | Consolidação das três decisões especializadas aprovadas pelo responsável pelo projeto: teto global de cinco sessões por conta com subteto de duas administrativas; não reativação de `ServiceClient`; não reativação de `ServiceCredential` e restabelecimento por substituição sem sobreposição. |
| `0.3.0` | 2026-09-20 | `REV-04-006`: eliminada a dependência circular entre família e membro de renovação; separados estado lógico, aptidão estrutural e guardas da operação. Mantidas as decisões pendentes sobre sessões simultâneas e reativação de serviço. |
| `0.2.0` | 2026-09-20 | Revisão dos achados `REV-04-001` a `REV-04-005`: separação entre estado e aptidão da sessão; exclusão de reativação não aprovada de papel e capacidade; qualificação das reativações de serviço; correção do destino de retirada emergencial de chave; explicitação da ambiguidade do limite simultâneo. |
| `0.1.0` | 2026-09-20 | Primeira proposta de estados, transições e efeitos compostos da V1. |

---

## 1. Finalidade e autoridade

Este documento define o comportamento de ciclo de vida dos elementos do IAS na V1. Ele detalha as fontes aprovadas sem alterar decisões canônicas. A versão `1.0.0` foi formalmente **Aprovada** em 2026-09-20. A versão `2.0.0` sincronizou consequências de `IAS-DEC-043` a `IAS-DEC-052`; `2.0.1`–`2.0.4` corrigiram rastreabilidade, metadados e continuidade. A versão `2.1.0` sincronizou a fronteira transacional de Q52 e os encaminhamentos de Q64/Q74; `2.1.1` corrige a descrição do estado vigente e das fontes. Os marcos de aprovação e sincronização, as máquinas de estado, a regra de sessões e as deliberações especializadas de serviço permanecem preservados.

Uma transição descrita aqui é lógica. A fronteira canônica de uma transação PostgreSQL única já foi fixada por `IAS-DEC-054` e, para alteração própria de senha com sessão preservada, por `IAS-DEC-058`. Este documento não escolhe rota HTTP, formato de mensagem, coluna, isolamento, bloqueios, ordem de locks, retries, deadlocks, SQL nem recuperação de entrega; sua concretização pertence a 07/08/10. O documento 05 detalha a composição da autorização; este documento fixa os efeitos de suas mudanças sobre estados e sessões.

Os estados operacionais de `Role`, `Capability`, `ServiceClient`, `ServiceCredential` e `SigningKey` abaixo são escolhas especializadas aprovadas neste documento. A regra de contagem de sessões foi promovida à revisão normativa de `IAS-DEC-028`, versão `3.0.0`, e sincronizada nos documentos 01 a 03. A não reativação de `ServiceClient` e de `ServiceCredential` permanece como decisão especializada aprovada no âmbito deste documento: o documento 03 delega sua disponibilidade operacional, e nenhuma decisão canônica exige reativação. Os estados canônicos de conta e credencial conservam exatamente os nomes das decisões superiores. Nenhum estado futuro de cadastro, verificação, aprovação ou reautenticação se torna implementável na V1 por aparecer neste modelo.

## 2. Convenções transversais

| Termo | Significado |
|---|---|
| Evento | Fato ou comando validado que pode provocar transição. Uma tentativa rejeitada não altera o estado de negócio, mas pode produzir auditoria e controle de abuso. |
| Guarda | Condição que deve ser verdadeira imediatamente antes da mudança. |
| Efeito composto | Conjunto de mudanças que deve preservar os invariantes observáveis mesmo diante de concorrência ou falha. |
| Estado lógico derivado | Condição calculada a partir de atributos e do tempo; não implica coluna própria. |
| Aptidão operacional | Resultado das guardas de uma operação específica; não é sinônimo do estado da entidade. |
| Idempotência | Repetição do mesmo pedido não duplica vínculo, sessão ou sucessor. O contrato exato será definido no documento 08. |

Todas as decisões de tempo usam instante UTC e devem considerar a política de relógio aprovada. Na fronteira de expiração (`agora >= expires_at`), a aptidão termina. O *clock skew* de até 60 segundos aplica-se à validação temporal dos tokens conforme `IAS-DEC-027`; ele não estende o limite absoluto de uma sessão ou a validade de um membro de renovação.

Uma transição autorizada deve produzir auditoria quando exigida por `IAS-DEC-039`. Auditoria não contém senha, verificador, token completo, segredo, digest ou cookie. Se um efeito composto não puder ser concluído com segurança, o IAS não deve expor um estado parcialmente apto a autenticar, renovar ou administrar. A estratégia de persistência e recuperação dessa garantia será detalhada no documento 07.

## 3. Aptidão global para autenticação e autorização

As dimensões da conta não são fundidas. Para a V1, a aptidão para novo login humano exige simultaneamente:

```text
account_status = active
AND verification_status = not_required
AND approval_status = not_required
AND must_change_password = false
AND credential_status = active
AND senha válida
AND bloqueio temporário por abuso não vigente
AND demais controles de segurança satisfeitos
```

Os três valores fixos de verificação, aprovação e troca obrigatória são uma restrição da V1, não uma equivalência semântica entre as dimensões. Conta desabilitada ou credencial comprometida não renova sessão. A decisão humana 10-Q01 encerrou Q46: a transição administrativa `active → disabled` da credencial de senha revoga todas as sessões ativas da conta, normais e administrativas, e suas `RefreshTokenFamily`, impede novos logins e refreshes e confirma credencial, revogações e auditoria obrigatória na mesma transação PostgreSQL. Não altera `account_status`; access tokens já emitidos podem continuar aceitos pela validação local da aplicação consumidora até `exp`. O estado e o motivo `credential_disabled` permanecem distintos de `compromised`/`credential_compromised`. Ver `10` §8.1; integração proposta sob o gate coordenado. A guarda de cada operação deve ser avaliada separadamente do estado temporal da sessão.

Um access token já emitido pode continuar tecnicamente válido, na validação local da aplicação consumidora, até sua expiração curta. Mudar conta, credencial, papel, capacidade ou sessão não implica invalidação retroativa instantânea desse JWT. Endpoints administrativos do próprio IAS consultam seu estado atual e sua política antes de executar ações.

## 4. Conta e dimensões relacionadas

### 4.1 `Account.account_status`

Valores canônicos: `active`, `disabled`. A V1 cria a conta administrativamente com senha inicial e `account_status = active`, desde que todos os pré-requisitos de criação sejam satisfeitos. Não existe estado persistente `pending_creation`.

| Origem | Evento | Guarda essencial | Destino | Efeito obrigatório |
|---|---|---|---|---|
| Inexistente | Criação administrativa ou bootstrap da primeira conta | Operador ou administrador autorizado; e-mail normalizado único; senha válida; configuração apta | `active` | Criar conta e credencial de senha ativa; fixar `verification_status = not_required`, `approval_status = not_required`, `must_change_password = false`; auditar. |
| `active` | Desabilitação administrativa | Capacidade explícita e política administrativa satisfeitas | `disabled` | Impedir novos logins e renovações; revogar todas as sessões da conta e suas famílias; auditar. |
| `disabled` | Tentativa de autenticação ou renovação | — | `disabled` | Negar sem criar sessão ou token; auditar conforme política e preservar resistência a enumeração. |

**Reabilitação de conta:** as fontes aprovadas definem a desabilitação, mas não especificam um caso de uso para reabilitação. A transição `disabled → active` não integra a V1; eventual inclusão futura exigirá decisão e contrato próprios. Exclusão e anonimização também não são transições de `account_status`.

### 4.2 Verificação, aprovação e troca obrigatória

| Dimensão | Valores canônicos | Valor permitido em conta válida da V1 | Transições implementáveis na V1 |
|---|---|---|---|
| `verification_status` | `not_required`, `pending`, `verified` | `not_required` | Nenhuma após a criação. |
| `approval_status` | `not_required`, `pending`, `approved`, `rejected` | `not_required` | Nenhuma após a criação. |
| `must_change_password` | `false`, `true` | `false` | Nenhuma após a criação. |

Convite, aprovação de cadastro, verificação de e-mail, senha temporária e troca obrigatória permanecem fora da V1. Nenhum fluxo deve gravar `pending`, `verified`, `approved`, `rejected` ou `true` como substituto de uma funcionalidade ausente.

## 5. Credencial humana `Credential`

Na V1 existe somente o tipo `password`. Os valores canônicos de `credential_status` são `active`, `disabled` e `compromised`. A credencial lógica corrente mantém sua identidade na alteração ou substituição de senha; o verificador anterior é descartado, inclusive em *rehash* oportunista.

| Origem | Evento | Guarda essencial | Destino | Efeito obrigatório |
|---|---|---|---|---|
| Inexistente | Criação administrativa da conta | Senha inicial atende à política | `active` | Gerar verificador Argon2id e descartar texto claro; não criar histórico de senha. |
| `active` | Alteração autenticada da própria senha | Sessão autora válida; credencial atual comprovada e política satisfeita | `active` | Substituir verificador; revogar todas as demais sessões; preservar a autora somente mediante novos artefatos na mesma família, conforme seção 8; auditar. |
| `active`, `disabled` ou `compromised` | Substituição administrativa | Autoridade administrativa explícita; nova senha válida | `active` | Substituir verificador corrente e descartar o anterior; revogar **todas** as sessões da conta alvo; auditar. A substituição não preserva a sessão autora por analogia. |
| `active` | Invalidação administrativa | Autoridade administrativa explícita | `disabled` | Impedir login e refresh; revogar todas as sessões ativas da conta, normais e administrativas, e famílias correspondentes, com motivo credential_disabled; confirmar credencial, revogações e auditoria na mesma transação. Não alterar account_status; JWT anterior pode ser aceito localmente até exp (10-Q01; 10 §8.1). |
| `active` ou `disabled` | Confirmação de comprometimento | Evidência e autoridade de segurança aplicáveis | `compromised` | Impedir autenticação e revogar todas as sessões pertinentes e famílias; auditar. |
| `active` | *Rehash* oportunista após autenticação válida | Parâmetros do verificador estão defasados | `active` | Trocar somente o verificador e sua versão, sem guardar o anterior; não interpretar como alteração de senha pelo usuário. |

O modelo acima não cria endpoint público de recuperação de senha, nem autoriza reativação isolada `disabled → active` sem substituição administrativa. A política de autenticação frente a `credential_status = disabled` deve permanecer explícita e separada de `account_status`.

## 6. Sessão `Session`

`Session` possui categoria `normal` ou `administrativa`. A categoria é fixada pelo contexto aprovado de criação e determina a duração: normal, 30 dias de inatividade e 90 dias absolutos; administrativa, 12 horas de inatividade e 7 dias absolutos. A categoria administrativa somente se aplica quando o contexto administrativo é explicitamente reconhecido e a conta possui autorização administrativa aplicável. `IAS-DEC-028` fixa a contagem conjunta quando uma conta pode possuir ambas as categorias:

```text
sessões ativas totais da conta <= 5
AND
sessões administrativas ativas da conta <= 2
```

As administrativas integram o total de cinco. Assim, cinco normais; quatro normais e uma administrativa; ou três normais e duas administrativas são combinações permitidas. Cinco normais e duas administrativas não são permitidas. Os parâmetros poderão variar apenas dentro dos limites seguros a definir nos documentos 09 e 11, sem violar os tetos aprovados.

Os estados abaixo são **derivados**, não novos valores canônicos persistidos:

| Estado derivado | Predicado |
|---|---|
| `ativa` | `revoked_at` ausente, `agora < idle_expires_at` e `agora < absolute_expires_at`. É apenas o estado temporal e revogatório da sessão. |
| `expirada_por_inatividade` | `revoked_at` ausente e `agora >= idle_expires_at`. |
| `expirada_por_limite_absoluto` | `revoked_at` ausente e `agora >= absolute_expires_at`. |
| `revogada` | `revoked_at` presente. |

Se os dois prazos forem atingidos, ambos impedem o uso; a precedência do motivo para exibição e auditoria será detalhada no documento 10. Expiração não depende de uma tarefa que altere o registro no exato instante do prazo. Estar `ativa` é necessário, mas não suficiente, para renovar ou executar uma operação: conta, família, membro e demais controles pertinentes são guardas específicas. `credential_status = disabled` não é termo adicional do predicado de `ativa`: 10-Q01 determina a revogação persistida das sessões ativas e famílias na transição, encerrando Q46.

| Origem | Evento | Guarda essencial | Destino lógico | Efeito obrigatório |
|---|---|---|---|---|
| Inexistente | Login válido | Condições da seção 3; tetos global e administrativo verificados para o estado que resultaria da admissão | `ativa` | Antes da criação, revogar a sessão ativa mais antiga do conjunto que precisa ser reduzido: para excesso somente global, do conjunto total; quando o subteto administrativo também seria excedido, do conjunto administrativo. Confirmar que ambos os invariantes são satisfeitos, criar sessão, família e membro inicial; emitir access token; auditar. |
| `ativa` | Renovação válida | Sessão, conta, família e membro aptos; controles web válidos | `ativa` | Rotacionar membro e atualizar `last_used_at`/limite de inatividade sem estender `absolute_expires_at`; emitir novo access token. |
| `ativa` | Logout da sessão atual | Sessão identificada e requisição válida | `revogada` | Revogar sessão e família; inutilizar a renovação; auditar. |
| `ativa` | Revogação administrativa por sessão ou conta | Autoridade explícita e alvo identificado | `revogada` | Revogar a sessão e família; auditar. |
| `ativa` | Desabilitação da conta, comprometimento da credencial, substituição administrativa da senha, perda de privilégio administrativo aplicável ou reutilização confirmada | Evento correspondente confirmado | `revogada` | Aplicar a revogação no conjunto exigido pela causa; auditar. |
| `ativa` | Chegada do limite de inatividade ou absoluto | Prazo atingido | `expirada_*` | Rejeitar renovação e emissão de novos tokens; família deixa de ser utilizável. |
| `ativa` | Alteração própria de senha | Sessão autora apta | `ativa` somente após novos artefatos | Revogar demais sessões; substituir o membro corrente por um único sucessor na mesma família; não manter o membro anterior utilizável. |

Sessão revogada ou expirada não volta a ser ativa. Um novo login cria nova sessão e nova família. Repetir logout ou revogação de sessão já encerrada não reabre nada; resposta, classificação de resultado e auditoria serão especificadas no documento 08. A contagem considera somente sessões ainda ativas da mesma conta. Nova sessão normal verifica o teto global; nova sessão administrativa verifica simultaneamente o teto global e o subteto administrativo. Quando ambos seriam excedidos, revogar a administrativa ativa mais antiga reduz os dois conjuntos. A ordenação da sessão mais antiga usa o instante de criação, com desempate determinístico a fixar no documento 10.

## 7. Família de renovação `RefreshTokenFamily`

A família pertence a exatamente uma sessão. Durante a fase estabelecida e renovável, há exatamente uma família por sessão. Suas condições são **lógicas derivadas**, não novos valores persistidos. Elas dependem somente da revogação da própria família e do estado temporal e revogatório da sessão, **sem depender de qualquer membro**:

| Condição da família | Predicado lógico |
|---|---|
| `estabelecida` | `revoked_at` da família ausente e sessão `ativa` conforme a seção 6. |
| `revogada` | `revoked_at` da família presente. |
| `indisponível_por_sessão` | Família não revogada, mas sessão revogada ou expirada. |

`Estabelecida` significa que a família não está impedida por seu próprio estado ou pelo ciclo de vida da sessão. Não garante que exista membro corrente utilizável nem que a renovação será admitida. A expiração da sessão torna a família indisponível sem registrar uma revogação fictícia em `revoked_at`.

| Origem | Evento | Destino lógico | Efeito obrigatório |
|---|---|---|---|
| Inexistente | Login válido com criação da sessão | `estabelecida` | Criar exatamente uma família e um membro inicial no efeito composto do login. |
| `estabelecida` | Rotação bem-sucedida | `estabelecida` | Manter a identidade da família; consumir o membro corrente e criar um único sucessor. |
| `estabelecida` | Revogação explícita da sessão | `revogada` | Revogar a família e impedir novas renovações. |
| `estabelecida` | Expiração temporal da sessão | `indisponível_por_sessão` | Impedir novas renovações sem falsificar `revoked_at` da família. |
| `estabelecida` | Reutilização confirmada fora da janela técnica | `revogada` | Revogar família e sessão correspondente. |

Família revogada nunca é substituída por outra na mesma sessão. Uma família não revogada cuja sessão foi revogada está igualmente indisponível; a revogação explícita da sessão deve invalidar a família conforme o documento 03. A representação dos efeitos, sua retenção e a resposta a falhas ficam nos documentos 07, 10 e 12.

## 8. Membro de renovação `RefreshToken`

O token opaco tem pelo menos 256 bits aleatórios e só seu digest é persistido. As condições abaixo são **lógicas derivadas**, não enums ou campos de estado adicionais. O membro corrente é o único membro da família que pode ser aceito para uma nova renovação; a forma de identificar essa condição sem ambiguidade fica nos documentos 07 e 10. Ela não depende da aptidão da conta ou dos controles da requisição.

| Condição do membro | Predicado lógico |
|---|---|
| `consumido` | `consumed_at` presente; `replaced_by` identifica opcionalmente o sucessor lógico. O consumo, por si só, não revoga a família. |
| `utilizável` estruturalmente | É o membro corrente da família, `consumed_at` ausente, `agora < expires_at`, família não revogada, sessão não revogada e sessão dentro dos dois prazos da seção 6. |
| `indisponível` | Sem consumo bem-sucedido, mas não utilizável por prazo do membro atingido, revogação da família ou da sessão, ou expiração temporal da sessão; também não se torna utilizável por ausência isolada de `replaced_by`. |

Essa ordem de dependências não é circular: o estado da sessão decorre de seus próprios atributos e prazos; a condição da família decorre de sua revogação e da sessão; a condição do membro decorre de sua posição na sucessão, seus próprios atributos, revogação da família e estado da sessão. Nenhuma definição de família consulta a condição do membro.

**Renovação admitida** exige membro estruturalmente utilizável **e**, separadamente, guardas da operação satisfeitas: aptidão atual da conta, políticas genéricas aplicáveis, controles de abuso, `Origin`, CSRF e demais proteções web aprovadas. A credencial deve estar apta: disabled impede refresh e, pela transição composta de 10-Q01, revoga sessões ativas e famílias; isso não cria novo estado estrutural do membro. `consumed_at` e `replaced_by` registram a sucessão; a ausência de `replaced_by` sozinha não prova aptidão.

| Origem lógica | Evento | Destino lógico | Efeito obrigatório |
|---|---|---|---|
| Inexistente | Criação da sessão e família | `utilizável` | Emitir membro inicial vinculado à família. |
| `utilizável` | Renovação bem-sucedida | `consumido` | Definir `consumed_at` e `replaced_by` e criar exatamente um sucessor utilizável na mesma família como um único efeito composto; emitir novo access token. |
| `utilizável` | Alteração autenticada da própria senha com preservação da sessão | `consumido` | Tornar o membro anterior não utilizável e criar um único sucessor na mesma família, sem intervalo com dois membros utilizáveis; detalhes de entrega e recuperação no documento 10. |
| `utilizável` | Expiração própria ou da sessão, ou revogação da família | `indisponível` | Rejeitar uso; não criar sucessor. |
| `consumido` | Reapresentação dentro da janela técnica máxima de 5 segundos | `consumido` | Retornar erro seguro e recuperável; não reemitir o sucessor; não revogar somente por essa reapresentação dentro da janela técnica. |
| `consumido` | Reutilização confirmada fora da janela técnica | `consumido` | Revogar família e sessão; auditar evento de segurança. |

O membro pode ser aceito no máximo uma vez para renovação bem-sucedida. Um membro tem no máximo um predecessor e um sucessor, sem ciclos. Requisições concorrentes devem ser resolvidas por estado compartilhado e transação segura, nunca por memória local de um processo. A classificação técnica de reapresentação dentro da janela e de reuse confirmado após ela segue a proposta de 10 §6.2, respeitando o máximo canônico de cinco segundos; o intervalo não comprova legitimidade do solicitante. Falha de entrega e retenção permanecem detalhadas em 10, sem reemissão de segredo.

## 9. Papéis, capacidades e vínculos

Para a V1, este documento define disponibilidade operacional `active | inactive` para `Role` e `Capability`. Esses nomes são estados especializados aprovados neste documento, não valores definidos em `IAS-DEC-023`. Identificadores (`Role.name` e `Capability.key`) continuam únicos e estáveis na instância.

| Elemento | Transições admitidas | Guarda e efeito |
|---|---|---|
| `Role` | inexistente → `active`; `active` → `inactive` | Criação e desativação exigem a capacidade administrativa específica e as guardas vigentes. Desativação exige autoridade conforme `IAS-DEC-045`, preserva vínculos e retira o papel de `R(u)`. Atualizar `authorization_version` somente das contas cujo `R(u)` ou `E(u)` realmente mudar; perda efetiva de capacidade administrativa revoga todas as sessões administrativas dessas contas. |
| `Capability` da aplicação | inexistente → `active`; `active` → `inactive` | Criação não concede a capacidade. Desativação exige a capacidade específica e, enquanto ativa, posse da própria capacidade. A desativação retira a capacidade de `C(r)` e atualiza somente contas cujo `E(u)` mudar; eventual perda administrativa produz as revogações correspondentes. |
| `Capability` reservada `ias.` | definida pelo produto; sem transição administrativa local | A instância pode associá-la a papéis, mas não criar, renomear, editar definição, desativar, excluir ou reativar a capacidade reservada. Evolução do catálogo ocorre por atualização do produto conforme `IAS-DEC-051`. |
| `AccountRole` | ausente → presente; presente → ausente | Novo vínculo exige papel ativo e autoridade de delegação. Ao remover papel ativo, aplicam-se as guardas sobre capacidades efetivamente perdidas. Ao remover papel inativo, `ias.account_roles.remove` e autoridade sobre a conta alvo permanecem obrigatórias, sem exigir capacidades do papel inativo. Incrementar `authorization_version` somente se `R(u)` ou `E(u)` mudar. |
| `RoleCapability` | ausente → presente; presente → ausente | Novo vínculo exige papel e capacidade ativos e posse da capacidade associada. Remover capacidade ativa de papel ativo exige sua posse. Remover capacidade inativa ou capacidade ativa de papel inativo segue `IAS-DEC-047`, sem exigir posse da capacidade retirada. Incrementar versões e revogar sessões apenas quando houver mudança/perda efetiva. |

Desativação não equivale a remoção física dos vínculos. `inactive → active` para papel ou capacidade não integra a V1. Também não existe exclusão física administrativa de `Role` ou `Capability`, estejam ou não em uso. Desativação preserva vínculos para rastreabilidade e permite somente sua remoção explícita pelas operações autorizadas; não permite criar novos vínculos envolvendo elemento inativo.

Editar `description` de papel ou capacidade é alteração de metadado, não transição de estado. Quando autorizada conforme `IAS-DEC-047`, preserva identificador, disponibilidade operacional, vínculos, `R(u)`, `E(u)`, `authorization_version` e sessões. A definição exata dos conjuntos e das guardas de autoridade pertence ao documento 05; este documento fixa apenas seus efeitos de ciclo de vida. Não há capacidade atribuída diretamente à conta na V1. Tokens já emitidos usam a versão e as concessões da emissão até sua expiração curta; renovações usam a versão atual.

## 10. Cliente e credencial de serviço

Este documento define `active | inactive` para disponibilidade de `ServiceClient` e de sua `ServiceCredential` corrente. A condição **corrente** não é novo valor do estado: designa a única credencial cujo material verificável ainda não foi substituído. Um cliente provisionado e pronto possui exatamente uma credencial corrente utilizável.

| Elemento | Evento | Guarda e efeito |
|---|---|---|
| `ServiceClient` | Provisionar em `active` | `client_id` único; audiências e escopos explicitamente permitidos; uma credencial corrente utilizável antes de declarar prontidão de autenticação. |
| `ServiceClient` | `active → inactive` | Impedir nova troca de credenciais por token de serviço; auditar. |
| `ServiceCredential` corrente | `active → inactive` | Impedir nova autenticação com ela; conservar a distinção entre corrente e utilizável. |
| `ServiceCredential` corrente | Substituição sem sobreposição | No mesmo efeito seguro, tornar a anterior não corrente e não utilizável, descartar ou desassociar seu digest e estabelecer exatamente uma nova credencial corrente. Nunca aceitar simultaneamente os dois segredos. |

Por decisão especializada aprovada pelo responsável pelo projeto nesta revisão, `ServiceClient` admite na V1 somente `inexistente → active` e `active → inactive`; `inactive → active` não integra a V1. Cliente inativo não obtém novo token de serviço. Eventual reativação futura exigirá decisão, caso de uso, autorização, auditoria, contrato e atualização documental.

Também por decisão especializada aprovada nesta revisão, `ServiceCredential` admite `active → inactive`, mas **não** `inactive → active` na V1. Uma credencial desativada não volta a ser utilizável. Para restabelecer a autenticação, a credencial antiga permanece inativa, uma nova credencial é criada e a substituição sem sobreposição torna somente o novo segredo utilizável. O segredo anterior não é ressuscitado. A coleção conceitual permanece `1 : 0..N` ao longo do ciclo do cliente, com no máximo uma credencial corrente por instante; somente a corrente pode ser utilizável. Cliente pronto possui exatamente uma credencial corrente e utilizável.

Durante provisionamento ou rotação pode existir etapa não pronta, sem duas credenciais utilizáveis. Distribuição do novo segredo, ativação, falhas e rollback seguro pertencem aos documentos 09 e 11. Token de serviço já emitido tem TTL configurável por instância, padrão de 5 minutos, mínimo de 1 minuto e máximo de 10 minutos, conforme 01 IAS-REQ-DEC-015/022 e 10-Q02, sujeito ao gate coordenado de 10 §14.4. A validação e os efeitos de inativação seguem 08 §23 e 09 §20.3: bloquear novas emissões não cria revogação instantânea global dos tokens já emitidos. Identidade de serviço não concede administração de contas na V1.

## 11. Chaves de assinatura `SigningKey`

Este documento define os estados lógicos `prepared`, `active`, `verification_only` e `retired`:

| Estado | Pode assinar novos tokens? | Publicável no JWKS? |
|---|---|---|
| `prepared` | Não | Não, até ativação. |
| `active` | Sim | Sim. |
| `verification_only` | Não | Sim, durante a transição ordinária. |
| `retired` | Não | Não. |

| Origem | Evento | Destino | Guarda e efeito |
|---|---|---|---|
| Inexistente | Geração sob custódia de segredos | `prepared` | Criar par `ES256`; manter chave privada fora do banco e repositório; auditar. |
| `prepared` | Ativação inicial | `active` | Garantir uma chave ativa identificável antes de emitir tokens; publicar material público. |
| `prepared` | Rotação ordinária | `active` | Ativar nova chave e mover a anterior `active → verification_only` sem lacuna de emissão; auditar. |
| `verification_only` | Fim do prazo seguro de publicação | `retired` | Retirar do JWKS somente depois de período superior à validade máxima do token emitido com ela mais *clock skew*. |
| `active` ou `verification_only` | Comprometimento confirmado / retirada emergencial | `retired` | Se a chave estava `active`, interromper imediatamente seu uso para assinatura. Em ambos os estados, retirar o material público comprometido conforme a política emergencial, exigir atualização imediata dos consumidores e auditar. |

Rotação ordinária ocorre no máximo a cada 90 dias. Chave `retired` não retorna a `active`. Se uma retirada emergencial deixar a instância sem chave ativa segura, a emissão de tokens fica indisponível até ativação segura de outra chave; o serviço não deve alegar prontidão para emissão. A publicação e o cache de JWKS seguem `IAS-DEC-031`; operações e recuperação ficam nos documentos 09 e 11.

## 12. Configuração e controles auxiliares

`InstanceConfiguration` tem condição derivada **válida/efetiva** ou **inválida/não ativável**, sem impor um campo de estado. Uma configuração não secreta provém de arquivo versionável validado por schema; segredos são externos. Configuração inválida ou que reduza proteções mínimas impede ativação/prontidão. Mudança sensível é auditada. Ordem de precedência, recarga e rollback ficam no documento 11.

`LoginFailureState` e `RateLimitState` são controles auxiliares distribuídos, não estados de `Account`. Dez falhas consecutivas produzem bloqueio temporário de 15 minutos; autenticação válida ou término seguro da janela zera o contador. Um bloqueio não muda `account_status`, não apaga uma credencial e não revoga automaticamente sessão existente. Rejeições por limite, bloqueio e recuperação produzem os sinais de auditoria e métricas aprovados. PostgreSQL é o mecanismo compartilhado fixado em `IAS-DEC-053/055`; dimensões exatas e algoritmo de contagem ficam em 09.

`IdempotencyRecord` e `SessionCsrfState` são conceitos auxiliares; sua existência não altera as máquinas de estado de conta ou sessão. Requisições modificadoras autenticadas por cookie exigem validação de `Origin` e token CSRF vinculado à sessão conforme `IAS-DEC-032`.

## 13. Matriz de efeitos cruzados obrigatórios

| Evento | Conta/credencial | Sessões e famílias | Autorização e tokens |
|---|---|---|---|
| Desabilitar conta | `account_status = disabled` | Revogar todas as sessões da conta e famílias | Impedir novos tokens; JWTs já emitidos podem durar até `exp`. |
| Comprometer credencial | `credential_status = compromised` | Revogar todas as sessões pertinentes e famílias | Impedir novo login e renovação. |
| Invalidar credencial | `credential_status = disabled`; account_status preservado | Revogar todas as sessões ativas da conta e famílias, com auditoria na mesma transação (10-Q01) | Impedir login e refresh; JWT anterior pode ser aceito localmente até exp. |
| Substituir senha administrativamente | Novo verificador; `credential_status = active` | Revogar todas as sessões da conta alvo | Novos artefatos exigem novo login. |
| Alterar a própria senha | Novo verificador; credencial ativa | Revogar demais sessões; preservar autora somente com sucessor único na mesma família | Emitir artefatos novos para autora somente após efeito seguro. |
| Perder capacidade administrativa efetiva | Atualizar vínculos e `authorization_version` somente quando `R/E` mudar | Revogar **todas** as sessões administrativas e famílias da conta que perdeu a capacidade, inclusive eventual sessão autora | Renovações posteriores usam capacidades atuais; JWT anterior pode durar até `exp`. |
| Remover vínculo sem efeito em `R/E` | Remover apenas o vínculo autorizado | Não revogar sessão por perda inexistente | Não incrementar `authorization_version`; tokens e renovações permanecem coerentes com a autorização efetiva inalterada. |
| Revogar sessão | Sem mudança de conta | Inutilizar família e renovação | Impedir nova emissão vinculada à sessão. |
| Reutilização confirmada | Sem mudança necessária na conta | Revogar família e sessão | Impedir nova renovação; auditar segurança. |

Efeitos cruzados não podem depender de chamada da aplicação consumidora para se completar. A aplicação continua responsável pela autorização contextual e pela consistência de seu perfil de domínio via `sub`, sem foreign key entre bancos.

## 14. Regras de falha, concorrência e auditoria

1. Login concorrente deve preservar simultaneamente, por conta, `sessões ativas totais <= 5` e `sessões administrativas ativas <= 2`. A revogação da sessão ativa mais antiga do conjunto aplicável precede a criação. Se ambos os tetos seriam excedidos por uma nova sessão administrativa, o conjunto administrativo é reduzido, satisfazendo também o teto global. Nenhuma interleaving de logins pode confirmar estado que viole qualquer dos dois invariantes.
2. Duas renovações com o mesmo membro não podem criar dois sucessores. A vencedora consome o membro uma vez; a concorrente dentro da janela técnica recebe erro seguro, sem o token vencedor.
3. Revogação, expiração e renovação concorrentes não podem deixar membro utilizável em sessão inapta. Após revogação confirmada, nenhuma nova renovação pode ser confirmada.
4. Alteração própria de senha e renovação concorrentes devem preservar a regra de um único membro utilizável na mesma família. O documento 10 definirá ordem, entrega e recuperação.
5. Mudança de autorização e emissão concorrentes devem usar uma visão coerente de `authorization_version`, papéis e capacidades. O método físico fica nos documentos 05 e 07.
6. Bootstrap, criação administrativa, substituição de credenciais e rotação de chaves devem terminar em estado seguro ou impedir a operação dependente. Falhas não autorizam segredo antigo e novo simultaneamente utilizáveis fora da baseline aprovada.
7. Tentativa negada por guarda não altera estado de domínio. Auditoria de sucesso, falha e abuso deve registrar ator e alvo conhecidos, sessão quando aplicável, instante UTC e `request_id`, respeitando minimização.
8. Restore não pode reativar silenciosamente sessão ou credencial previamente revogada, substituída, desabilitada ou comprometida. Se a preservação segura do estado de revogação das sessões não puder ser demonstrada, o procedimento conservador as invalida. Se a condição das credenciais não puder ser demonstrada ou garantida conservadoramente, a instância não recebe tráfego até sua correção. O procedimento executável fica no documento 11.
9. Operação administrativa modificadora deve validar autoridade e estado no momento coordenado da efetivação; uma segunda leitura isolada não é garantia suficiente. Mudanças indiretas são confirmadas somente se todas as contas efetivamente afetadas estiverem dentro da autoridade do solicitante.
10. Operações administrativas ordinárias não podem confirmar um estado que elimine o último administrador completo definido por `IAS-DEC-046`. Contenção obrigatória decorrente de comprometimento confirmado prevalece sobre esse invariante; Q71 foi resolvida por `IAS-DEC-061`/`IAS-REQ-FUN-077`, com procedimento de recuperação em 11 (remissão editorial de 2026-09-26).
11. Escrita administrativa ordinária somente pode ser confirmada depois que o evento de auditoria obrigatório estiver duravelmente preservado. Leituras auditáveis somente entregam dados após essa preservação. A fronteira de consistência está fixada em `IAS-DEC-054` e `IAS-REQ-FUN-076`; para contenção com caminho normal de auditoria indisponível e PostgreSQL gravável, `IAS-DEC-060` exige evidência contingencial mínima na mesma transação do efeito de segurança. Schema em 07; reconciliação e operação em 12.
12. Alteração própria de senha com sessão autora preservada confirma em uma transação PostgreSQL verificador, sessão/família, consumo do membro, exatamente um sucessor, revogações exigidas e auditoria (`IAS-DEC-058`). Não existe intervalo confirmado com dois membros utilizáveis. SQL, locks, retries e deadlocks permanecem em 07/10.
13. Idempotência é estado auxiliar persistente, sem novo estado de negócio: `IAS-DEC-059` fixa escopo, TTL padrão de 24 horas e concorrência coordenada; schema em 07 e contrato público em 08.

## 15. Limites explícitos da V1

Permanecem sem máquina de estado implementável na V1: cadastro público, convite, aprovação de cadastro, verificação de e-mail, recuperação autônoma, senha temporária, troca obrigatória, MFA, provedores externos, introspecção pública, reautenticação por escopo, grant de reautenticação, autogestão de múltiplas sessões, eventos externos, outbox e reconciliação automatizada. Direitos de matrícula, compra, assinatura, reserva e propriedade não pertencem ao IAS.

Access tokens de usuário e serviço, documento JWKS e prova CSRF são artefatos transitórios. Sua validade e publicação não implicam tabelas individuais nem estados persistentes próprios. Auditoria é *append-only* e não serve como estado operacional para decidir autenticação.

## 16. Rastreabilidade principal

| Área | Decisões e modelos superiores | Casos de uso principais |
|---|---|---|
| Conta e credencial | `IAS-DEC-019` a `IAS-DEC-023`; documento 03, seções 8 e 17 | `IAS-UC-ACCT-001/004`, `IAS-UC-CRED-001/002/003` |
| Sessão e renovação | `IAS-DEC-005` a `IAS-DEC-008`, `IAS-DEC-027` a `IAS-DEC-029`; documento 03, seção 10 | `IAS-UC-AUTH-001/002/003`, `IAS-UC-SESS-001/002/003` |
| Papéis, capacidades e vínculos | `IAS-DEC-004`, `IAS-DEC-024` a `IAS-DEC-026`, `IAS-DEC-043` a `IAS-DEC-052`; documento 03, seções 9 e 27 | `IAS-UC-AUTHZ-001` a `010`, `IAS-UC-OPS-010/011` |
| Serviço e chaves | `IAS-DEC-030`, `IAS-DEC-031`, `IAS-DEC-034`; documento 03, seções 11 e 12 | `IAS-UC-INT-001/002/004`, `IAS-UC-OPS-005` |
| Configuração, abuso e auditoria | `IAS-DEC-032`, `IAS-DEC-033`, `IAS-DEC-038` a `IAS-DEC-040`; documento 03, seções 12 a 14 | `IAS-UC-OPS-001/003/006/007` e comportamentos sistêmicos da seção 16 do documento 02 |

## 17. Pontos de revisão e encaminhamento

### 17.1 Origem das decisões fechadas

As três regras abaixo foram aprovadas pelo responsável pelo projeto para a V1. A regra de sessões está agora na fonte de maior precedência; as duas regras de serviço especializam a disponibilidade operacional delegada pelo documento 03.

| Decisão | Regra da V1 | Fonte vigente |
|---|---|---|
| Contagem de sessões simultâneas | Até cinco sessões ativas no total por conta, das quais até duas administrativas. A admissão preserva ambos os tetos. | `IAS-DEC-028`; detalhamento nas seções 6 e 14 |
| Reativação de `ServiceClient` | `inactive → active` não integra a V1. | Decisão especializada aprovada neste documento, seção 10 |
| Reativação de `ServiceCredential` | `inactive → active` não integra a V1; autenticação é restabelecida por substituição sem sobreposição, sem reutilizar o segredo desativado. | Decisão especializada aprovada neste documento, seção 10 |

Eventual reativação futura de cliente ou credencial exige decisão e documentação próprias. A revisão canônica de `IAS-DEC-028` foi realizada antes da aprovação final deste documento, sem promover as escolhas de serviço como decisões canônicas.

### 17.2 Encaminhamentos técnicos e limites de escopo

| Ponto | Situação nesta versão | Destino |
|---|---|---|
| Valores `active/inactive` de papéis, capacidades, clientes e credenciais de serviço; estados de chave | Modelo especializado aprovado neste documento; não há decisão material oculta nessa classificação | Detalhamento em 05, 07, 09 e 11 |
| Reabilitação de conta `disabled → active` | Fora dos casos de uso da V1; não implementável por inferência | Eventual decisão futura e atualização documental |
| Reativação ou exclusão física administrativa de `Role`/`Capability` | Expressamente proibidas na V1 por `IAS-DEC-043`; desativação preserva vínculos e somente remoções de vínculo autorizadas são admitidas | Revisão canônica futura se o produto vier a suportá-las |
| Sessões existentes após `Credential = disabled` | Q46 encerrada por 10-Q01; efeito composto incorporado em §§3, 5, 6, 8 e 13 | 10 §8.1; aprovação coordenada pendente |
| Dependência entre família, membro e operação de renovação | Resolvida conceitualmente: família não depende de membro; membro não incorpora guardas externas de conta ou requisição | Seções 7 e 8; detalhes operacionais no documento 10 |
| Desempate da sessão mais antiga, precedência de motivos de expiração e falhas concorrentes | Semântica básica fixada; procedimento detalhado pendente | 10 |
| Fronteiras transacionais e recuperação de efeitos compostos | Transação PostgreSQL única fixada; SQL, bloqueios e recuperação de entrega pendentes | 07, 08 e 10 |
| Cálculo de `R/C/E/A/D`, autoridade e projeção contextual | Efeitos de estado/versão fixados por `IAS-DEC-044` a `IAS-DEC-047`; semântica completa permanece no 05 | 05 |
| Rotas, payloads, erros, idempotência pública e OpenAPI | Não definidos aqui | 08 |
| Rotação de segredo de serviço e material criptográfico; prontidão | Baseline sem sobreposição fixada; procedimento pendente | 09 e 11 |
| Catálogo e retenção de eventos, anonimização e exclusão | Somente obrigação e limites de auditoria fixados | 12 |

Os encaminhamentos não representam pendências materiais de comportamento da V1 neste documento e não autorizam mudar uma decisão superior de modo silencioso. Um conflito material exige revisão documental na ordem de precedência do projeto.

## 18. Critérios de aceite para esta versão

A revisão cruzada de aprovação confirmou que:

1. estados canônicos da conta e credencial foram preservados sem fusão;
2. cada transição da V1 tem guarda e efeito coerentes com os casos de uso aprovados;
3. nenhuma sessão revogada ou expirada pode voltar a renovar;
4. existe no máximo uma família por sessão renovável e um membro utilizável por família, sem dependência circular entre suas condições derivadas;
5. alteração própria e substituição administrativa de senha têm efeitos distintos sobre sessões;
6. mudanças de autorização atualizam a versão e revogam sessões administrativas quando exigido;
7. estados operacionais de papel, capacidade, serviço e chave foram revisados expressamente;
8. não foram introduzidos endpoints, dados de domínio ou fluxos futuros na V1;
9. para cada conta, `sessões ativas totais <= 5` e `sessões administrativas ativas <= 2`, inclusive após logins concorrentes;
10. `ServiceClient inactive → active` e `ServiceCredential inactive → active` não são permitidas na V1; restabelecimento da credencial exige substituição sem sobreposição e sem reuso do segredo invalidado;
11. encaminhamentos técnicos possuem documento de destino e não ocultam decisão material pendente;
12. remoções de vínculos envolvendo elementos inativos respeitam `IAS-DEC-047` e não incrementam `authorization_version` nem revogam sessões quando `R/E` não muda;
13. perda efetiva de qualquer capacidade administrativa revoga todas as sessões administrativas da conta afetada;
14. não existe exclusão física administrativa nem reativação de papel ou capacidade na V1;
15. operações ordinárias preservam o último administrador completo, sem enfraquecer contenção obrigatória de segurança;
16. Q59, Q62 e a parcela arquitetural de Q67 foram resolvidas por `IAS-DEC-053` a `IAS-DEC-055`; Q52, Q60, Q61, Q64 e Q74 foram resolvidas nas parcelas aprovadas por `IAS-DEC-056` a `IAS-DEC-060`. As demais questões não deliberadas permanecem encaminhadas.

**Estado atual:** **Aprovado** em 2026-09-25 na baseline documental coordenada 01–10; vigência conjunta conforme `10` §14.4. Os registros de aprovações anteriores permanecem históricos; implementação não autorizada.

**Registro histórico do gate pré-07 (v2.1.1):** o documento permanecia **Aprovado** naquele marco. Os gates históricos para 05 e 06 foram exercidos; 06 v1.0.0 foi aprovado. Q52 está resolvida na parcela transacional, Q60/Q61 nas escolhas físicas, Q64 para persistência/concorrência/TTL e Q74 para contingência durável; as demais questões não deliberadas preservam seus encaminhamentos. Estados e transições permanecem inalterados. A elaboração de 07 aguarda revisão humana desta sincronização e autorização posterior. Implementação não autorizada; schema físico ainda não aprovado. A validação é documental; não houve testes de software.

## 19. Sincronização normativa da rodada de autorização — 2.0.0

A sincronização de 2026-09-21 confrontou este documento com `00` v4.0.1, `01` v2.0.1, `02` v2.0.1 e `03` v2.0.1. Foram incorporados somente efeitos pertencentes ao escopo de estados e transições:

- `Role` e `Capability` continuam com disponibilidade `active | inactive`, sem reativação e agora também sem exclusão física administrativa na V1;
- remoção de `AccountRole` ou `RoleCapability` envolvendo elementos inativos pode ocorrer nas hipóteses de `IAS-DEC-047`, sem criar transição de reativação;
- `authorization_version` muda somente quando `R(u)` ou `E(u)` muda;
- perda efetiva de qualquer capacidade administrativa revoga todas as sessões administrativas e famílias da conta afetada;
- edição de descrição não constitui transição de estado e não altera versão ou sessões;
- operações ordinárias preservam o último administrador completo, enquanto contenção obrigatória por comprometimento confirmado continua prevalecendo;
- efetivação administrativa exige estado/autoridade atuais e auditoria durável coordenada, sem definir a implementação física;
- rejeição por autorização não representável ocorre antes da confirmação e não cria estado intermediário aprovado.

**Registro histórico da sincronização 2.0.0:** a afirmação seguinte descreve aquele marco; Q46 foi posteriormente encerrada por 10-Q01, incorporada nesta proposta. A linha REV-04-001 em §20 também preserva o estado histórico de 0.2.0.

Nenhuma dessas regras resolve o efeito de `credential_status = disabled` sobre sessões vigentes, escopos de serviço, limites numéricos de representação, schema físico concreto, contratos HTTP ou demais itens Q46–Q79 não deliberados.

---

## 20. Registro das correções

| Achado | Tratamento e versão | Local |
|---|---|---|
| `REV-04-001` | `0.2.0`: `Session.ativa` passou a depender apenas de revogação e prazos próprios; aptidão de conta, credencial e família é guarda operacional. `credential_status = disabled` continua reservado ao documento 10 quanto a sessões vigentes. | Seções 2, 3 e 6 |
| `REV-04-002` | `0.2.0`: removida `inactive → active` de `Role` e `Capability`; reativação não integra os casos de uso da V1. | Seções 9 e 17 |
| `REV-04-003` | `0.2.0`: reativação de `ServiceClient` e `ServiceCredential` retirada das transições disponíveis. `0.4.0`: decisão especializada aprovou a não reativação de ambas na V1 e a substituição sem sobreposição para restabelecer credencial; pendência encerrada. | Seções 10, 17 e 18 |
| `REV-04-004` | `0.2.0`: retirada emergencial foi descrita como evento; o destino da chave permanece somente `retired`. | Seção 11 |
| `REV-04-005` | `0.2.0`: limites numéricos preservados e unidade de contagem registrada como pendente. `0.4.0`: deliberação aprovou teto global de cinco sessões por conta e subteto de duas administrativas. Sincronização normativa posterior: `IAS-DEC-028`, versão `3.0.0`; pendência encerrada. | Seções 6, 14, 17 e 18 |
| `REV-04-006` | `0.3.0`: eliminada a dependência circular entre `RefreshTokenFamily` e `RefreshToken`; condição da família, condição estrutural do membro e guardas da renovação foram separadas. | Seções 6, 7, 8, 17 e 18 |

**Síntese da aprovação `1.0.0`:** a revisão cruzada de 00 a 04 confirmou a regra de sessões em `IAS-DEC-028`, a compatibilidade das escolhas de serviço com o modelo de entidades e a preservação das transições da V1. A sincronização `2.0.0` adiciona os efeitos já aprovados de `IAS-DEC-043` a `IAS-DEC-052` sem criar novos estados nem resolver reservas especializadas. Não restam bloqueios materiais identificados para este documento. Os detalhes técnicos encaminhados permanecem sob responsabilidade dos documentos especializados posteriores.
