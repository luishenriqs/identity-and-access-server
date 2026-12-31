# IAS — Análise das decisões da sessão

**Versão:** 0.2.1  
**Data:** 2026-09-21  
**Estado:** parecer consolidado para sincronização normativa  
**Objeto:** Q1–Q45, Q80 e Q81; Q46–Q79 continuam pendentes. A análise inicial foi preservada abaixo como histórico de achados, com resolução explícita de Q80/Q81.

## 1. Resultado

As escolhas consolidadas em Q1–Q45, Q80 e Q81 são majoritariamente coerentes com a separação entre identidade, sessão, autorização estrutural e domínio. Elas sustentaram a primeira proposta de `05-modelo-de-autorizacao.md`. Q80 e Q81 resolveram as duas lacunas comportamentais identificadas durante sua revisão; a aprovação final do documento 05 continua condicionada à promoção e sincronização normativa das decisões aprovadas e à revisão cruzada posterior.

Assertividade é aqui avaliada pela precisão, rastreabilidade e consequência verificável de cada regra, não pela quantidade de respostas favoráveis à recomendação. Parte das perguntas apenas confirmou ou especializou invariantes existentes; as respostas não equivalem, portanto, ao mesmo número de novas decisões canônicas. As duas lacunas que impediam o fechamento da autorização humana/administrativa foram explicitamente resolvidas por Q80 e Q81. As reservas técnicas Q46–Q79 permanecem abertas nos documentos especializados indicados.

As respostas são autorizações expressas das escolhas apresentadas. Sua incorporação às fontes de maior precedência ainda precisa ocorrer. Este parecer identifica os arquivos a atualizar; não altera retroativamente suas versões ou seus históricos de aprovação e não promove decisões por si só.

## 2. Classificação das decisões consolidadas

| Questões | Avaliação | Fundamento e consequência |
|---|---|---|
| 1, 2, 7, 22, 24 a 30 | Especialização com novas restrições de produto | DEC-024/026 admitem capacidades explícitas, mas não fixavam namespace, catálogo protegido ou proibição de delegar além dos próprios poderes. O catálogo requer registro normativo; primeira concessão operacional requer procedimento novo. |
| 3, 4, 13 a 16, 40 a 42 | Novas políticas de autoridade compatíveis com a arquitetura | Estabelecem limites que as fontes delegavam ao 05. Q40 corrige o caminho de assumir privilégios da aplicação via troca de senha. Q41 e Q42 distinguem criar concessão de apenas alterar o conjunto efetivo. |
| 5, 6, 21 | Novos invariantes operacionais | Proteção exige ao menos uma conta administrativa completa. Impõe concentração intencional de poderes e atualização coordenada do catálogo. Não era consequência obrigatória de DEC-024. |
| 8, 18, 19, 32, 33 | Precisão ou fortalecimento de regras existentes | União de concessões e perda administrativa correspondem a DEC-024/025 e 04. Versão observa papéis e capacidades, mesmo quando token de um contexto não muda. Conclusão coerente não determina sozinha uma única transação SQL. |
| 9 a 12, 17, 20 | Especialização com ampliação explícita do modelo de tokens | Contextos e categoria fixa são coerentes com 02/04. Token exclusivamente administrativo exige atualizar a descrição do access token destinado à consumidora em DEC-006 e contratos em DEC-030. Login sem capacidades não dispensa aptidão da conta nem controles de segurança. |
| 23 | Especialização de alcance já previsto | SESS-003 admite subconjunto explícito; normal/administrativa concretizam esse alcance. `revoke_all` deve ser descrito como revogação em lote, incluindo categoria. |
| 31 | Regra nova de admissão | Evita autorização não representável. Falta limite numérico e estratégia eficiente para alterações amplas; não há evidência de cumprimento das metas de latência. |
| 34, 35 | Especialização segura dos contratos | Idempotência não substitui autorização. Permissão antes de revelar alvo significa primeiro checar capacidade da operação; verificação de autoridade sobre alvo exige leitura interna posterior, sem exposição prematura. |
| 36 | Restrição adicional compatível | Proibir toda exclusão física administrativa é mais restritivo que proibir apenas exclusão em uso; não contradiz a baseline, mas deve substituir o encaminhamento aberto em 04. |
| 37 a 39 | Novas garantias de falha e disponibilidade | Auditoria obrigatória já existia; bloqueio de escritas/leituras e contingência de contenção não estavam especificados. Requerem modelo físico e análise de disponibilidade. |
| 43, 44 | Ampliação expressa do escopo funcional | Edição de descrições e listagem paginada de catálogos precisam aparecer em 02/01. Não autorizar listagem de contas nem descoberta reversa de titulares. |
| 45 | Especialização de identificadores | ASCII, limites, imutabilidade e unicidade inclusive de inativos são compatíveis com estabilidade, mas não estavam fixados. Reservar segmento `ias` refere-se às capacidades, não inventa hierarquia de papéis. |
| 80 | Clarificação aprovada de autoridade sobre metadados | Fecha o predicado de autoridade para edição de descrições. Papel ativo ou inativo exige `ias.roles.update_description` e todas as capacidades ativas associadas; capacidade ativa da aplicação exige `ias.capabilities.update_description` e posse da própria capacidade; capacidade inativa dispensa posse efetiva impossível. Não há comparação com titulares por mera edição de descrição. |
| 81 | Exceção aprovada para remoção de vínculos sem efeito autorizativo | Fecha a limpeza de vínculos envolvendo elementos inativos. A remoção usa a capacidade administrativa específica e guardas aplicáveis, sem exigir posse impossível ou irrelevante quando o vínculo não produz autorização. Remover capacidade ativa de papel inativo constitui exceção expressa a Q42; para papéis ativos, Q42 permanece vigente. |

## 3. Achados e tratamento

### REV-05-001 — Sincronização de fontes superiores

**Relevância:** bloqueia aprovação normativa, não a preparação de proposta.

DEC-006 descreve access token destinado à API consumidora. Q11 acrescenta token humano exclusivamente administrativo. DEC-024 não contém catálogo protegido, limites de delegação ou proteção do último administrador. DEC-039 exige auditoria, mas não define todas as garantias de Q37–39.

**Tratamento:** promover as decisões novas ou revisões aprovadas a 00, preservar o histórico e sincronizar 01–04. O 05 mantém estado Proposto e marca sua origem nas respostas, sem assumir precedência sobre 00. Não há autorização de implementação ou liberação automática do próximo gate.

### REV-05-002 — Autoridade para editar descrições — resolvido por Q80

**Estado atual:** resolvido por aprovação expressa da opção A de Q80. Papel ativo/inativo exige a capacidade de edição e todas as capacidades ativas associadas; capacidade ativa exige sua posse; capacidade inativa dispensa posse impossível. Sem comparação de titulares por descrição; sem alteração de versão, estado, vínculos ou sessões. O diagnóstico histórico abaixo explica a origem da clarificação.

Q43 exige os “limites de autoridade aplicáveis”, mas edição não concede nem remove capacidades e não altera autorização efetiva de contas. Portanto, Q13 e Q15 não fornecem, sozinhas, um predicado inequívoco. A capacidade da operação foi aprovada; a comparação adicional não foi.

**Proposta histórica, posteriormente deliberada em Q80:** em papel, exigir todas as capacidades ativas do papel; em capacidade ativa da aplicação, exigir posse dessa capacidade. Definir separadamente edição de definição inativa, cuja capacidade não pode integrar o conjunto efetivo. Não exigir comparação com titulares por mera descrição. Q80 aprovou essa linha com a distinção explícita entre papel ativo/inativo e capacidade ativa/inativa.

### REV-05-003 — Remoção de vínculos inativos — resolvido por Q81

**Estado atual:** resolvido por aprovação expressa da opção A de Q81, inclusive a exceção a Q42 para retirar capacidade ativa de papel inativo. Exigir capacidade da operação e demais guardas aplicáveis; remoção de papel de conta mantém autoridade sobre o alvo. Sem reativação ou nova associação inativa; sem mudança de versão quando R/E não mudam. O diagnóstico histórico abaixo explica a origem da clarificação.

Q42 exige possuir a capacidade para removê-la de papel. Uma capacidade inativa não pode ser possuída efetivamente por ninguém. Interpretar literalmente essa regra torna impossível remover seu vínculo pela API. Q13 fala de perdas efetivas, que nesse caso são vazias. As respostas não resolveram explicitamente a precedência para esse caso. Há situação semelhante para remoção de papel inativo de conta.

**Proposta histórica, posteriormente deliberada em Q81:** permitir remover vínculos sem contribuição efetiva com a capacidade específica da operação e as guardas aplicáveis ao alvo, sem exigir posse impossível ou irrelevante quando o vínculo não produz autorização. Não reativar definições nem permitir novas associações envolvendo elementos inativos. Q81 aprovou ainda, expressamente, a exceção a Q42 para remover capacidade ativa de papel inativo.

### REV-05-004 — Contenção não pode prometer evidência durável sem armazenamento

**Relevância:** bloqueia implementação do caminho degradado até Q74/62.

Q38 é assertiva ao priorizar revogação persistível. Contudo, se todo armazenamento durável falhar, não se pode prometer simultaneamente persistência de revogação e recuperação garantida das evidências. Um log em memória não resolve essa falha. Se o armazenamento principal da auditoria falha, uma evidência mínima durável pode permitir recuperação; seu mecanismo ainda não foi escolhido.

**Tratamento:** preservar a política aprovada, declarar os modos de falha e a impossibilidade de alegar sucesso sem confirmação. Não introduzir outbox de integração externa, infraestrutura alternativa ou garantia de recuperação por inferência. Coletor externo e armazenamento obrigatório da auditoria são dependências diferentes.

### REV-05-005 — “Administrador completo” não é administrador universal de contas

**Relevância:** consequência intencional, não decisão a reabrir.

Q6 garante todas as capacidades administrativas, não todas as capacidades da aplicação. Após Q40, esse administrador pode não conseguir substituir a senha de certos usuários. Q28 fornece uma via operacional para concessão explícita, mas não uma permissão automática ou bypass na API. A distinção deve ficar clara na implantação.

### REV-05-006 — Versão da conta não é versão exclusiva do token de um contexto

**Relevância:** precisão de implementação e testes.

Q19 observa todos os papéis ativos e capacidades efetivas; Q12 emite somente papéis que contribuem no contexto. Atribuir um papel vazio ou mudar permissões de outro contexto pode aumentar a versão sem mudar a projeção do token. Isso é coerente. Não usar a diferença de versão como revogação automática de tokens locais nem como introspecção não aprovada.

### REV-05-007 — Novos escopos de serviço continuam em aberto

**Relevância:** encaminhamento explícito, não falsa completude.

DEC-034 fixa credencial própria, audiência, escopos e ausência de administração de contas, mas não define o catálogo de escopos internos. Q55 permanece pendente. O 05 delimita a fronteira de serviço; não apresenta um catálogo inventado nem afirma que toda autorização da V1 está pronta para implementação.

### REV-05-008 — Custo das regras precisa ser medido

**Relevância:** risco técnico encaminhado.

Verificar todas as contas afetadas, limites de tokens, administrador remanescente, versões, revogações e auditoria antes do sucesso é consistente, mas pode ser caro. Nenhuma destas escolhas prova atendimento ao p95 de escrita de 600 ms. O desenho dos documentos 06/07 e os testes do 13 precisam demonstrar o resultado sem reduzir as garantias.

## 4. Arquivos existentes a atualizar

| Documento | Atualização necessária |
|---|---|
| `00-decisoes-canônicas.md` | Registrar políticas novas de delegação e autoridade, catálogo reservado, último administrador, contextos/destinos humanos, exceção operacional de concessão, garantias de auditoria e ampliação de operações. Examinar DEC-006, 013/014, 024–026, 030, 037–039 e 042; não renumerar nem apagar decisões antigas silenciosamente. |
| `01-requisitos-consolidados.md` | Sincronizar baselines e critérios: gestão de papéis/capacidades, criação com vínculos, substituição de senha, leituras, tokens, auditoria, configuração e atualização. Novos requisitos devem receber IDs próprios quando não forem meros detalhes dos existentes. |
| `02-casos-de-uso-e-atores.md` | Atualizar precondições e efeitos de AUTH, ACCT, CRED, SESS e AUTHZ; incluir edição de descrições e catálogos paginados; explicitar concessão operacional, atualização de catálogo e falhas de auditoria em OPS. |
| `03-entidades-e-relacionamentos.md` | Atualizar invariantes de Role/Capability, namespace e identificadores, ausência de exclusão, versões e projeções de tokens; distinguir autorização completa da conta e projeção por contexto. Não criar novas tabelas nem classificação persistente desnecessária. |
| `04-estados-e-transicoes.md` | Incorporar guardas de último administrador, perda de qualquer capacidade administrativa, efeitos concorrentes e catálogo protegido; remover a abertura para exclusão física administrativa; descrição muda metadado, não disponibilidade nem versão de autorização. Preservar a reserva sobre credencial disabled. |
| `rodada-de-decisoes-05.md` | Atualização concluída após Q80/Q81: registrar 47 respostas (Q1–Q45, Q80 e Q81), manter Q46–Q79 abertas e declarar concluída a pauta necessária à autorização humana/administrativa, sem promover o registro a fonte normativa. |
| `IAS-arquitetura-proposta.md` | Preservar como histórico subordinado. Não reescrever exemplos como se fossem decisões atuais. Referências antigas ao nome desse arquivo em 00/01 podem ser corrigidas editorialmente na sincronização. |

## 5. Documentos ainda não existentes

| Documento | Conteúdo decorrente das respostas |
|---|---|
| 06 — Arquitetura e integrações | Fronteiras de token, consistência distribuída, modos degradados e dependências. |
| 07 — Esquema do banco | Unicidade, vínculos, concorrência, evidência durável, versões, verificação de último administrador e operações amplas. |
| 08 — Contratos da API | Matriz das 21 capacidades, rotas e schemas, contexto/audiência, catálogos paginados, idempotência, limites e erros. |
| 09 — Segurança e ameaças | Elevação indireta, tomada de conta, concessão operacional, abuso de comprometimento, negação de serviço por auditoria e modos de falha. |
| 10 — Sessões, tokens e reauth | Coexistência de sessões, cookies, projeções e revogações; decidir Q46 e preservar ausência de reauth na V1. |
| 11 — Provisionamento e configuração | Catálogo do produto, concessão inicial explícita, atualização e recuperação após perda do último administrador. |
| 12 — Observabilidade, auditoria e retenção | Eventos duráveis, acesso auditado, minimização, contingência, retenção e recuperação. |
| 13 — Testes e validação | Cenários positivos, negativos, concorrentes, de falha e carga derivados destas regras. |
| 14, 15 e README | Sequência de implementação e orientação operacional, depois dos contratos especializados. |

## 6. Registro histórico da primeira proposta

Foi preparada a proposta `05-modelo-de-autorizacao.md`, versão `0.1.0`, com o núcleo decidido, catálogo, fórmulas, matriz de efeitos e cenários de aceite. As operações afetadas por REV-05-002/003 permanecem explicitamente abertas; nenhuma alternativa proposta no parecer é tratada como aprovada.

A pauta passa de 34 para 36 itens abertos: os 34 encaminhamentos existentes, mais duas clarificações identificadas nesta análise. Os novos identificadores Q80 e Q81 preservam a numeração anterior; sua ordem de discussão poderá preceder Q46. Isso corrige a afirmação anterior de completude sem reabrir as 45 respostas.

Próximo passo para aprovação: resolver as duas clarificações, sincronizar 00–04 com as deliberações aprovadas, revisar o 05 e obter aprovação expressa de sua versão final. O catálogo de serviço e os limites técnicos permanecem encaminhados com bloqueio dos módulos dependentes, sem impedir a revisão da proposta humana/administrativa.

Validação realizada: confronto documental e verificações estruturais dos arquivos produzidos. Não houve implementação, teste de software, medição de desempenho ou validação externa de segurança. Confiança alta na elaboração da proposta; não se declara prontidão para produção.

## 7. Consolidação após Q80 e Q81

Q80 e Q81 foram aprovadas expressamente, resolvendo `REV-05-002` e `REV-05-003`. A pauta necessária ao fechamento da autorização humana/administrativa está concluída; há 47 respostas registradas (Q1–Q45, Q80 e Q81) e 34 encaminhamentos Q46–Q79 preservados. A contagem histórica da seção 6 descreve somente a situação da versão `0.1.0` do documento 05.

O próximo passo documental é a promoção e sincronização, nesta ordem:

```text
00-decisoes-canônicas.md
→ 01-requisitos-consolidados.md
→ 02-casos-de-uso-e-atores.md
→ 03-entidades-e-relacionamentos.md
→ 04-estados-e-transicoes.md
→ revisão cruzada 00–04
→ nova versão candidata de 05-modelo-de-autorizacao.md
```

A promoção normativa deve preservar IDs e históricos existentes, criar novos registros apenas quando necessários e não tratar o registro de trabalho como fonte de maior precedência. Q46–Q79 não devem ser respondidas por inferência durante essa sincronização.

A revisão candidata do documento 05 somente poderá ocorrer depois da sincronização 00–04. A aprovação de sua versão final e a liberação do gate para o documento 06 exigem manifestação expressa posterior do responsável pelo projeto. As recomendações deste parecer que não receberam resposta expressa não constituem decisões adicionais.
