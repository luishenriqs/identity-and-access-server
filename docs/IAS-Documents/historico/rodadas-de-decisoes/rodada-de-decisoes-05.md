# IAS — Registro da rodada de decisões

Estado: pauta de autorização humana/administrativa concluída; detalhamentos posteriores da V1 permanecem em aberto. Registro de trabalho; não substitui os documentos normativos.

## Finalidade e contagem

Consolidar as respostas expressas do responsável pelo projeto e manter uma pauta enumerada para as próximas deliberações, uma por vez.

- 47 questões respondidas na conversa: Q1–Q45, Q80 e Q81.
- 34 itens abertos nesta pauta: questões 46 a 79.
- Pauta necessária ao fechamento da autorização humana/administrativa concluída; Q80 e Q81 aprovadas expressamente pela opção A.
- 34 itens encaminhados aos demais documentos: 46 a 79.

A contagem é da pauta atual de deliberação, não uma garantia de inexistência de descobertas durante o projeto técnico. Cada item posterior será apresentado como uma proposta coerente com alternativas, argumentos e recomendação. Campos, índices e testes derivados não se tornam perguntas individuais por padrão. Qualquer necessidade de subdivisão ou nova decisão deve ser justificada e refletida explicitamente nesta contagem, sem crescimento silencioso da pauta.

## Fontes e interpretação

- Respostas expressas desta conversa, questões 1 a 45, 80 e 81; respostas copiadas incorretamente foram desconsideradas quando houve correção posterior.
- `00-decisoes-canônicas.md`, especialmente decisões 024 a 042 e governança da seção 9.
- `01-requisitos-consolidados.md`, especialmente baselines e requisitos de autorização, integração e segurança.
- `02-casos-de-uso-e-atores.md`, casos administrativos e seção 21.
- `03-entidades-e-relacionamentos.md`, seções 3.2 e 21.
- `04-estados-e-transicoes.md`, seções 9, 14 e 17.2.

Referências antigas a estados e entidades ainda a definir não foram contadas novamente quando os documentos 03 e 04 já as resolveram. Funcionalidades expressamente adiadas não entram na pauta da V1. As decisões da conversa ainda precisam ser incorporadas às fontes apropriadas, com revisão de compatibilidade; a aprovação destas respostas não equivale à aprovação de documentos técnicos ainda não redigidos.

## Respostas consolidadas

| Questão | Escolha expressa |
|---|---|
| 1 | Uma capacidade por operação administrativa. |
| 2 | Prefixo `ias.` reservado; somente chaves administrativas catalogadas concedem poderes. |
| 3 | Administrador só concede capacidades que possui efetivamente, além da permissão da operação. |
| 4 | Alteração dos próprios papéis permitida, sujeita às mesmas regras. |
| 5 | Operações ordinárias não eliminam o último administrador apto; medidas obrigatórias de segurança permanecem aplicáveis. |
| 6 | Preservar ao menos uma conta habilitada, com credencial ativa e todas as capacidades administrativas da V1; ausência de sessão e bloqueio temporário não a descaracterizam por si sós. |
| 7 | Catálogo administrativo definido e versionado pelo produto; sem criação, renomeação, desativação ou exclusão local de suas definições. |
| 8 | Perda de qualquer capacidade administrativa efetiva revoga todas as sessões administrativas da conta; concessão sobreposta preservada não é perda. |
| 9 | Contexto solicitado no login e validado pelo IAS; sessão normal não administra; contexto administrativo exige ao menos uma capacidade administrativa. |
| 10 | Capacidades emitidas são filtradas por contexto; tokens normais não contêm capacidades `ias.`. |
| 11 | Token administrativo destinado exclusivamente ao IAS; token normal destinado à API consumidora; sessões distintas para os dois usos. |
| 12 | Somente papéis ativos que contribuam com capacidades para o contexto e destinatário aparecem no token; papéis mistos permitidos. |
| 13 | Remoção limitada às capacidades que o administrador possui; considerar perdas efetivas nas contas afetadas. |
| 14 | Operações modificadoras sobre conta, credencial e sessões exigem todas as capacidades administrativas do alvo; efeitos automáticos obrigatórios não dependem dessa comparação. |
| 15 | Mesma autoridade exigida sobre todas as contas efetivamente afetadas por mudanças indiretas; rejeição integral se alguma estiver fora do alcance. |
| 16 | Consultas exigem somente a capacidade específica, sem comparação de privilégios com o alvo. Resposta corrigida expressamente pelo usuário. |
| 17 | Login normal permitido sem capacidades; listas vazias quando aplicável; login administrativo continua exigindo capacidade administrativa. |
| 18 | União de concessões explícitas, sem duplicatas, negações, herança ou curingas. |
| 19 | Incrementar `authorization_version` quando mudar o conjunto de papéis ativos ou capacidades efetivas; não incrementar por descrição ou repetição sem mudança. |
| 20 | Novo login administrativo cria sessão distinta; não converter categoria de sessão existente. |
| 21 | Novas capacidades administrativas exigem atribuição explícita na atualização antes de liberar tráfego, preservando administrador completo. |
| 22 | `ias.sessions.read`, `ias.sessions.revoke`, `ias.sessions.revoke_all`. |
| 23 | Revogação em lote com alcance explícito: todas, administrativas ou normais; exigir `ias.sessions.revoke_all`. |
| 24 | `ias.accounts.create`, `ias.accounts.read`, `ias.accounts.disable`; criação com papéis exige adicionalmente autorização de atribuição. |
| 25 | `ias.credentials.replace`, `ias.credentials.disable`, `ias.credentials.mark_compromised`; alteração própria de senha não exige capacidade administrativa. |
| 26 | `ias.roles.create`, `ias.roles.read`, `ias.roles.deactivate`; criação com capacidades exige associação autorizada adicionalmente. |
| 27 | `ias.capabilities.create` cadastra capacidades da aplicação sem concessão automática. |
| 28 | Primeira concessão por procedimento operacional explícito fora da API, com configuração revisada e auditoria; não por simples repetição do bootstrap. Aplicável também à ausência posterior de administrador capaz de delegar. |
| 29 | `ias.capabilities.read` e `ias.capabilities.deactivate` separadas de criação; catálogo `ias.` protegido. |
| 30 | `ias.account_roles.assign`, `ias.account_roles.remove`, `ias.role_capabilities.assign`, `ias.role_capabilities.remove`. |
| 31 | Rejeitar integralmente alterações que excedam o limite de representação do token, verificando contas afetadas; nunca truncar permissões; verificar também na emissão. |
| 32 | Concluir efeitos obrigatórios antes de confirmar sucesso; coerência sob concorrência; não implica automaticamente uma única transação SQL. |
| 33 | Autoridade válida no momento da efetivação, coordenada com mudanças concorrentes; não basta segunda consulta isolada. |
| 34 | Recuperação de resultado idempotente exige autorização atual, vínculo com solicitante e operação; sem repetir efeitos nem exigir condições de execução anteriores. |
| 35 | Verificar permissão antes de procurar ou revelar alvo; autorizado pode receber indicação de inexistência. |
| 36 | Sem exclusão física administrativa de papéis e capacidades na V1; somente desativação onde permitida. |
| 37 | Alterações administrativas ordinárias exigem auditoria durável coordenada com sua confirmação; coletor externo não bloqueia se evento já estiver preservado no IAS. |
| 38 | Priorizar contenção de segurança quando revogação puder ser persistida; recuperar evidências duravelmente. Se revogação não puder ser persistida, negar operações dependentes e não alegar conclusão. |
| 39 | Consultas administrativas auditáveis só entregam dados após preservar duravelmente seu evento obrigatório. |
| 40 | Substituição administrativa de senha exige, além de `ias.credentials.replace`, todas as capacidades efetivas do alvo, administrativas e da aplicação. Complementa a resposta 14 especificamente para substituição de senha; não amplia automaticamente os critérios das demais operações. |
| 41 | Atribuir um papel exige que o administrador possua todas as capacidades ativas desse papel, inclusive as já concedidas ao alvo por outros vínculos. Não basta possuir o acréscimo efetivo resultante. A autoridade sobre a conta alvo continua obrigatória. |
| 42 | Limites de autoridade valem também para papéis sem titulares: associar ou remover capacidade exige possuí-la; desativar papel exige todas as suas capacidades ativas, além da capacidade específica da operação. Papel vazio não exige capacidades adicionais a comparar. |
| 43 | Permitir edição exclusivamente de descrições com `ias.roles.update_description` e `ias.capabilities.update_description`, sujeita aos limites de autoridade aplicáveis. Auditar, sem incrementar `authorization_version` ou revogar sessões. Não alterar identificadores, vínculos ou estados; descrições do catálogo `ias.` permanecem controladas pelo produto. Ampliação explícita dos casos de uso da V1 a incorporar na documentação. |
| 44 | Permitir catálogos paginados e leitura de vínculos pelas capacidades existentes: `ias.roles.read` consulta/lista papéis e suas capacidades associadas; `ias.capabilities.read` consulta/lista definições de capacidades; `ias.accounts.read` consulta papéis e capacidades efetivas de conta individual identificada. Distinguir ativos/inativos quando aplicável; não revelar contas titulares a partir de papel nem permitir listagem geral de contas. Auditar antes da entrega dos dados. |
| 45 | Identificadores técnicos restritos e imutáveis. Papéis: ASCII minúsculo, números e `_`, início por letra, 1 a 64 caracteres. Capacidades: segmentos separados por `.`, cada segmento com esses caracteres e início por letra, até 128 caracteres no total; primeiro segmento `ias` reservado ao produto. Rejeitar valores inválidos sem conversão silenciosa; unicidade em cada catálogo inclui inativos; não permitir renomeação. Descrições admitem português, acentos e espaços. |

O catálogo escolhido contém 21 capacidades administrativas, incluindo as duas capacidades de edição de descrições aprovadas na questão 43. Novos comandos operacionais não recebem capacidades de API por inferência.

## Clarificações concluídas — modelo de autorização

Q80 e Q81 foram respondidas expressamente pela opção A. A pauta necessária ao fechamento da autorização humana/administrativa está concluída. Q46–Q79 permanecem abertas.

| Questão | Escolha expressa |
|---|---|
| 80 | Editar descrição de papel ativo ou inativo exige `ias.roles.update_description` e todas as capacidades ativas associadas ao papel; papel sem capacidades ativas não exige comparação adicional. Capacidade ativa da aplicação exige `ias.capabilities.update_description` e posse da própria capacidade; capacidade inativa exige essa capacidade administrativa e guardas gerais, sem exigir posse efetiva impossível. Não comparar titulares por mera descrição. Auditar sem alterar `authorization_version`, vínculos, estados ou sessões; descrições do catálogo reservado `ias.` não são editáveis localmente. |
| 81 | Remover papel inativo de conta exige `ias.account_roles.remove`, guardas gerais e autoridade sobre a conta alvo, sem exigir as capacidades do papel inativo. Remover capacidade inativa de papel, ou capacidade ativa de papel inativo, exige `ias.role_capabilities.remove` e guardas aplicáveis, sem exigir posse da capacidade retirada. A remoção de capacidade ativa de papel inativo constitui exceção expressa à Q42; para papéis ativos, Q42 permanece vigente. A operação não reativa elementos nem permite novas associações envolvendo elementos inativos. Deve ser auditada e, se o conjunto de papéis ativos e capacidades efetivas da conta permanecer inalterado, não incrementa `authorization_version` nem revoga sessões por perda de privilégio inexistente. |

## Pauta aberta — detalhamento posterior da V1

| Questão | Proposta a deliberar | Destino principal |
|---|---|---|
| 46 | Efeito de credencial humana desabilitada sobre sessões existentes e suas operações. | 10; reserva expressa de 03/04. |
| 47 | Limites quantitativos de tokens e conjuntos de autorização, incluindo compatibilidade com o catálogo administrativo completo. | 08 e 10; resposta 31. |
| 48 | Limites seguros configuráveis para durações e quantidades de sessões/tokens, sem ultrapassar tetos canônicos. | 09 a 11. |
| 49 | Coexistência dos contextos no navegador: cookies, caminhos, seleção de sessão e transporte do token administrativo. | 08 a 10; respostas 9 a 12. |
| 50 | Obtenção, vínculo, renovação e recuperação da prova CSRF, inclusive após reabertura do navegador. | 08 a 10. |
| 51 | Recuperação após perda da resposta de renovação e coordenação entre abas, preservando uso único e proibição de reenviar o sucessor. | 08 e 10. |
| 52 | Alteração própria de senha com sessão preservada: entrega, concorrência, repetição e falhas da resposta. | 07, 08 e 10; reserva expressa de 03. |
| 53 | Política temporal operacional: atividade que conta para sessão, desempate da mais antiga e precedência dos motivos de expiração. | 10. |
| 54 | Retenção e descarte de sessões, famílias e digests consumidos sem perder detecção de reutilização. | 10 e 12. |
| 55 | Autorização de serviço: catálogo de escopos/audiências e acesso à prontidão detalhada e endpoints internos da V1. | 05, 08 e 09; não concede administração humana. |
| 56 | Efeito da desativação de cliente/credencial de serviço sobre tokens já emitidos. | 08 e 09; reserva expressa de 04. |
| 57 | Provisionamento e substituição de segredo de serviço sem sobreposição: distribuição, ativação, falhas e retorno seguro. | 09 e 11. |
| 58 | Rotação ordinária e emergencial de chaves: custódia, publicação, caches, indisponibilidade e recuperação. | 09 e 11; preservar baselines vigentes. |
| 59 | Topologia de execução da V1 e fonte de estado distribuído para controles auxiliares. | 06 e 09. |
| 60 | Biblioteca de acesso PostgreSQL e ferramenta de migrations. | 07; decisão 036. |
| 61 | Representações físicas: identificadores, timestamps, credencial corrente e integridade dos relacionamentos. | 07; proposta de modelo físico coerente. |
| 62 | Coordenação transacional de login, renovação, autorização, último administrador e auditoria; contenção sob falhas. | 07 e 10; respostas 32, 33 e 37 a 39. |
| 63 | Contrato HTTP: rotas, métodos, schemas, erros e exposição mínima de dados, incluindo tokens por contexto. | 08; proposta de contrato completo rastreável. |
| 64 | Idempotência: escopo, prazo, concorrência, representação segura da requisição e resultados sem segredos. | 07 e 08; resposta 34. |
| 65 | Paginação: cursores, ordenação, limites e consistência para coleções autorizadas. | 08; não amplia os casos de uso. |
| 66 | Validação de entrada: e-mail, senha Unicode, limites de campos e tamanho de requisição. | 08 e 09; preservar regras canônicas. |
| 67 | Proteção contra abuso: algoritmo de janelas, limites configuráveis, falhas consecutivas, proxies confiáveis e falhas do estado compartilhado. | 06 e 09; preservar baselines. |
| 68 | Gestão criptográfica da senha: calibração, blocklist local, pepper opcional e evolução do verificador. | 09 e 11. |
| 69 | Configuração: formato, schema, precedência, mutabilidade, validação e rollback. | 11; preservar fontes aprovadas. |
| 70 | Provisionamento e atualização: bootstrap repetível, concessão operacional, entrega inicial de senha e novas capacidades. | 11; respostas 21 e 28. |
| 71 | Recuperação operacional após perda do último administrador por evento de segurança. | 09 e 11; respostas 5 e 6; sem recuperação pública implícita. |
| 72 | Backup e restore: estratégia executável para RPO/RTO e não reativação de sessões ou credenciais inseguras. | 11 e 12. |
| 73 | Auditoria: catálogo, schema, metadados permitidos e acesso operacional protegido e auditado. | 12; não cria API nova implicitamente. |
| 74 | Contingência durável de auditoria para contenção: evidência mínima, recuperação, deduplicação e operação degradada. | 07 e 12; concretização da resposta 38. |
| 75 | Retenção configurável, pseudonimização, exclusão/anonimização e tratamento de backups, com escopo operacional explícito. | 12; não presumir novo endpoint público. |
| 76 | Observabilidade: métricas, traces, logs, cardinalidade e sinais para alertas externos. | 12; preservar retenções baseline. |
| 77 | Ambiente de referência e metodologia de carga para demonstrar capacidade e latência aprovadas. | 13. |
| 78 | Critérios de liberação: testes, ferramentas de análise, evidências, segurança e matriz de compatibilidade. | 13; não reabrir testes já obrigatórios. |
| 79 | Política operacional de releases: depreciação, atualização, rollback e sequência do backlog/plano mestre. | 11, 14 e 15; preservar decisão 042. |

## Encerramento da rodada

As 47 respostas Q1–Q45, Q80 e Q81 concluem as deliberações necessárias ao modelo humano/administrativo. As 34 questões Q46–Q79 continuam encaminhadas e não foram respondidas por inferência. A sincronização segue 00 → 01 → 02 → 03 → 04 antes da revisão candidata de 05. A aprovação final de 05 e a liberação de 06 exigem manifestação expressa posterior.
