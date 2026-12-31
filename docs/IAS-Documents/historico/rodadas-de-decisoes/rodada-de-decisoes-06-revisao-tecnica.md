# IAS — Parecer de revisão técnica do documento 06

**Data:** 2026-09-22  
**Escopo:** revisão documental de `00`, `01` e `06`, confrontada com documento-base e `02` a `05`.  
**Conclusão após manifestação expressa:** **Documento 06 aprovado** na versão `1.0.0`, em 2026-09-22. **Gate documental do 07 liberado** somente para elaboração e revisão do documento. **Implementação não autorizada. Schema físico ainda não aprovado.** A conclusão A da primeira rodada foi prematura; a revisão independente completa, as correções subsequentes e a aprovação expressa encerraram o gate documental de 06.

## 1. Parecer executivo

A arquitetura é coerente com a instância exclusiva por aplicação, o artefato modular em Go, o PostgreSQL como estado compartilhado obrigatório, a sessão stateful, ES256/JWKS, validação local e a fronteira IAS × domínio. A revisão independente completa confirmou as correções `REV-06-001` a `REV-06-011`, inclusive o fluxo de autenticação de serviço e sua rastreabilidade. Não foi identificada contradição arquitetural bloqueante remanescente. O responsável pelo projeto aprovou expressamente o documento 06 na versão `1.0.0`; a aprovação é exclusivamente documental. As metas de carga, disponibilidade e recuperação são objetivos ainda sem validação executada.

## 2. Achados e correções

| ID / severidade | Arquivo e seção; evidência | Problema e impacto | Fundamento; correção recomendada e executada |
|---|---|---|---|
| REV-06-001 / Alto | 06 §11; assinatura vinha após “Efetivação transacional” no diagrama | Falha da assinatura após commit poderia criar sessão sem resposta utilizável. | `IAS-DEC-054`, `IAS-REQ-FUN-076`; preparação e garantia dos artefatos antes do commit, projeção coerente com estado final. Diagrama e texto corrigidos. |
| REV-06-002 / Alto | 06 §12; emissão do access token vinha após o passo transacional | Falha de emissão ou entrega podia deixar membro consumido e induzir repetição insegura. | `IAS-DEC-029`, `IAS-DEC-054`, 03 §10 e 04 §8; preparação, uso único, erro após commit e reserva da classificação de retry a 10 explicitados. |
| REV-06-003 / Médio | 06 §§9 e 18; matriz atribuía metadados de chaves e configuração ao PostgreSQL sem qualificação | Antecipava armazenamento físico que 03 §12.1 não exige e confundia `SigningKey` com configuração não secreta. | 03 §12.1 e `IAS-DEC-038/053`; fonte PostgreSQL qualificada para metadados persistidos, fonte da configuração e publicação JWKS em falha esclarecidas. |
| REV-06-004 / Médio | 06 §§19 e 28; fronteira de pré-cálculo e falha após commit incompleta | Implementação poderia presumir rollback após entrega falha ou dispensar revalidação concorrente. | `IAS-DEC-049/054`; pré-cálculo, revalidação e resultado ambíguo após commit explicitados. |
| REV-06-005 / Baixo | 00 §6, `IAS-DEC-050`, e §7; Q62 ainda descrita como questão para detalhar e Q46–Q79 como não resolvidas | Estado normativo inconsistente com `IAS-DEC-054` e a promoção de Q59/Q67. | `IAS-DEC-053`–`055`; referências corrigidas sem alterar decisões aprovadas. |
| REV-06-006 / Baixo | 01, `IAS-REQ-FUN-069`; “Modos físicos permanecem Q62/Q74” | Q62 já está resolvida na fronteira arquitetural. | `IAS-REQ-FUN-076`; remissão atualizada para DEC-054/FUN-076 e Q74. |
| REV-06-007 / Editorial | 06 §§36 e histórico; revisão inicial afirmava ausência de contradição sem registrar a rodada corretiva | Histórico não refletia os achados agora identificados. | Governança documental; versão 0.2.0 e resultado da revisão atualizados. |
| REV-06-008 / Médio | 02 §26, 03 §§26–27, 04 §§14/18, 05 §§12/16; remissões vigentes tratavam Q46–Q79 como integralmente abertas e Q62 como futura | Contradição com `IAS-DEC-053`–`055`; rastreabilidade e gates podiam induzir uso de fontes obsoletas. | Decisões 053–055 e requisitos 018/076/077; histórico original preservado e continuidade sincronizada em 02 v2.0.2, 03 v2.0.2, 04 v2.0.2 e 05 v1.0.1. |
| REV-06-009 / Médio | 06 §§11 e 19; consulta preliminar de abuso e credencial não distinguia persistência da tentativa recusada | Uma implementação poderia descartar contadores, bloqueio ou auditoria ao reverter um login sem sessão. | `IAS-DEC-054/055`, `IAS-REQ-FUN-076/077`; fluxo de recusa durável e falha fechada explicitados em 06 v0.2.1. |
| REV-06-010 / Baixo | 01 §2/24, 03 cabeçalho, 04 cabeçalho, 05 cabeçalho; versões e fontes “vigentes” apontavam para marcos históricos | Risco de revisão cruzada contra versão errada. | Governança documental; 01 v2.1.2 e metadados de 03–05 atualizados, preservando as versões usadas nas aprovações originais. |
| REV-06-011 / Médio | 06 §§15, 19 e 33; autenticação de serviço não explicitava a fronteira de commit, auditoria de recusas e fontes de verdade | Falha de assinatura ou efeito interno poderia gerar resposta incompatível com o estado persistido. | `IAS-DEC-034/039/053–055`, `IAS-REQ-INT-003`, `IAS-REQ-FUN-049/052/053/076`, `IAS-UC-INT-004`; fluxo, linha transacional e rastreabilidade corrigidos em 06 v0.2.2. |

Todos os achados `REV-06-001` a `REV-06-011` estão corrigidos no nível documental. Não resta achado arquitetural bloqueante identificado. As escolhas físicas e operacionais listadas abaixo continuam abertas nos documentos de destino.

## 3. Análise de 00 e 01

Em `00`, `IAS-DEC-053`–`055` têm identificadores distintos, seção própria, estado aprovado, origem, impacto e correspondência com Q59/Q62/Q67. A decisão 054 preserva a transação única interna e exclui recursos externos; a 055 conserva os limites quantitativos e a falha fechada. Corrigidas apenas remissões herdadas de antes da promoção. A correção editorial foi registrada na versão 4.1.1, sem alterar decisão aprovada.

Em `01`, `IAS-REQ-NFR-018`, `IAS-REQ-FUN-076` e `IAS-REQ-FUN-077` têm IDs sem colisão, modalidade Obrigatório — V1, origem e critérios de aceite coerentes com as decisões superiores. A seção 25 foi acrescentada após a continuidade vigente, sem renumerar os requisitos anteriores. A referência obsoleta de Q62 em FUN-069 foi corrigida na versão editorial 2.1.1; a continuidade foi atualizada em 2.1.2. A materialização em tabelas e algoritmos continua reservada a 07/09/10/11.

## 4. Análise arquitetural de 06 e rastreabilidade

| Fronteira ou fluxo | Evidência revisada | Decisões/requisitos | Detalhamento pendente |
|---|---|---|---|
| Isolamento, topologia e módulos | §§4–10: instância exclusiva, um artefato modular, réplicas substituíveis e fontes de verdade | DEC-001, 036, 053; PRE-001, NFR-018 | 07, 11, 13 |
| Login e renovação | §§11–12, 19: preparação de artefatos, revalidação, commit e entrega; digest e uso único | DEC-028/029/054; FUN-023–035/076 | 07, 08, 10, 13 |
| Logout, administração e idempotência | §§13–14, 19–20: autoridade atual, último administrador, revogação e auditoria | DEC-043–052/054; FUN-059–076 | 07, 08, 10 |
| Consumidora e tokens | §§15–18: domínio externo, serviço separado, ES256 e JWKS público | DEC-004/030/031/034/044; INT-001–006 | 08, 10, 11 |
| Autenticação de serviço | §§15, 19 e 33: abuso compartilhado, aptidão revalidada, assinatura antes do commit, auditoria e entrega posterior | DEC-034/039/053–055; INT-003, FUN-049/052/053/076; UC-INT-004 | 08–10 |
| Abuso, health e falhas | §§21–22, 26–28: PostgreSQL compartilhado, proxy confiável, readiness e falha fechada | DEC-033/055; FUN-020/049/077 | 09, 11, 13 |
| Auditoria, segredos e recuperação | §§23–25: evento durável, segredo externo e restore conservador | DEC-018/031/039/050/053/054; FUN-053/069/076 | 11–13 |

O desenho não exige sticky session, Redis, fila, microservices internos, introspecção ou autorização remota por requisição. A consulta auditável exige evento durável antes da entrega. O coletor externo não participa da transação. O PostgreSQL é um banco lógico exclusivo da instância, sem impor nó físico único. Liveness não afirma prontidão; JWKS somente pode ser publicado a partir de material público vigente e confiável. A validação local de tokens temporariamente válidos continua independente do IAS, inclusive quando sua readiness é negativa.

## 5. Questões abertas e destino

| Questões | Destino |
|---|---|
| Q46 | 10 |
| Q47 | 08/10 |
| Q48–Q54 | 08–12 |
| Q55–Q58 | 08/09/11 |
| Q60–Q61 | 07 |
| Q63–Q66 | 07/08/09 |
| Q68 | 09 |
| Q69–Q71 | 09/11 |
| Q72 | 11 |
| Q73–Q76 | 12 |
| Q77–Q78 | 13 |
| Q79 | 14/15 |

Q59, Q62 e a parcela arquitetural de Q67 estão resolvidas. A tabela não presume resposta para o detalhamento de Q67 em 09/11.

## 6. Riscos residuais e critérios de aceite

Persistem riscos de contenção do PostgreSQL sob 100 RPS sustentadas e 300 RPS em pico; concorrência de renovação e perda de resposta após commit; coerência entre chave externa, metadados e JWKS; e restore sem reativar sessões ou credenciais revogadas. A documentação encaminha carga, falhas, rotação e recuperação a 11–13, sem declarar resultado medido.

Os 16 critérios documentais de 06 §35 foram reavaliados na revisão independente completa: **atendidos no nível documental** após as correções. A implementação, o schema, os contratos e os testes ainda precisam demonstrar os invariantes. Não foram executados testes, benchmarks, validação criptográfica ou implementação nesta revisão. A aprovação expressa formalizou 06 v1.0.0 e liberou somente a elaboração documental de 07; não aprovou schema físico nem autorizou implementação.

## 7. Fechamento da rodada final

| Arquivo | Versão anterior → nova | Seções corrigidas | Natureza |
|---|---|---|---|
| 02 | 2.0.2 → 2.0.3 | Metadados, histórico, §2 e continuidade | Precisão das fontes históricas e vigentes; casos de uso preservados. |
| 03 | 2.0.2 → 2.0.3 | Metadados, histórico e §2.1–2.3 | Revisões editoriais explicitadas; modelo conceitual e lógico preservado. |
| 04 | 2.0.2 → 2.0.3 | Metadados, histórico, §1 e gate | Marcos históricos preservados; estados e transições preservados. |
| 05 | 1.0.1 → 1.0.2 | Metadados, histórico, §1 e §16.4 | Formulação da aprovação e rastreabilidade corrigidas; modelo de autorização preservado. |
| 06 | 0.2.1 → 0.2.2 | Histórico, §§15, 19, 33 e 36 | Autenticação de serviço explicitada segundo decisões vigentes; status candidato preservado. |

Na rodada anterior, as fontes normativas 00 v4.1.1 e 01 v2.1.2 não foram alteradas. A verificação de identificadores encontrou **55 decisões canônicas, 107 requisitos formais e 38 casos de uso, todos com IDs únicos**. Naquele marco, Q59 e Q62 estavam resolvidas arquiteturalmente, Q67 somente em sua parcela arquitetural, 00–05 aprovados, 06 candidato à revisão e o gate de 07 não liberado. O exame das alterações de 02–05 encontrou somente metadados, histórico, rastreabilidade e gate, sem mudança funcional. Não houve evidência executada naquela etapa.

## 8. Formalização expressa de 06 — 2026-09-22

O responsável pelo projeto aprovou expressamente `06-arquitetura-e-integracoes.md` após a revisão completa da versão `0.2.2`. A versão documental aprovada é `1.0.0`. Os achados `REV-06-001` a `REV-06-011` permanecem registrados como **corrigidos e encerrados**; não foram apagados do histórico. Não existe achado arquitetural bloqueante remanescente identificado.

O gate para `07-esquema-do-banco.md` está **liberado exclusivamente para elaboração e revisão documental**. Q60, Q61 e os demais detalhes físicos continuam encaminhados e não foram decididos por esta aprovação. A implementação não está autorizada; o schema físico, migrations, SQL e alterações de banco não estão aprovados. Persistem os riscos de carga e contenção do PostgreSQL, concorrência e perda de resposta, rotação de chaves e restore, sujeitos a validação executada posterior.
