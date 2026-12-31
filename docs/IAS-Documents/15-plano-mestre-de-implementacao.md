# 15 — Plano Mestre de Implementação

**Projeto:** Identity and Access Server — IAS  
**Versão:** `1.0.0`  
**Estado:** **Aprovado**  
**Data:** 2026-10-08  
**Origem:** baseline documental `00`–`13` e `14-backlog-por-fases.md` v0.2.4 **aprovado**  
**Natureza:** plano executivo prospectivo, sem execução de código, banco, teste ou deploy  
**Autorização concedida:** aprovação exclusivamente documental deste plano mestre (Gate D15-APV); a implementação do produto permanece não autorizada (Gate DEV-START pendente).

---

## 0. Histórico e declarações de estado

| Versão | Data | Estado | Objeto |
|---|---|---|---|
| `0.1.0-proposta` | 2026-10-08 | Superada | Primeira proposta de plano executivo completo: unidades de execução, ordenação, dependências, paralelismo, integração, evidências, ambientes, rollback, riscos e gates humanos, derivada do backlog 14 aprovado. |
| `0.2.0-proposta` | 2026-10-08 | Superada | Revisão controlada do plano mestre: incorporação das correções dos achados REV15-001 a REV15-004 (coordenação transacional F02–F05, obrigatoriedade de `-race` no CI conforme `13 §3.2`, preflight/rollback de migrations e rastreabilidade). |
| `1.0.0` | 2026-10-08 | Aprovado | Homologação final do plano mestre após revisão técnica independente inicial e revisão regressiva. Os achados REV15-001 a REV15-004 foram tratados na versão 0.2.0-proposta; a revisão regressiva identificou exclusivamente o achado REV15-005, aqui corrigido para distinguir com precisão a preparação antecipada permitida em paralelo da implementação e integração condicionadas à coordenação transacional de F01–F03. Conferência final sem regressões impeditivas. Aprovação restrita ao plano mestre documental (Gate D15-APV); implementação de código (Gate DEV-START) permanece não autorizada. |

**Estado real do projeto na aprovação:** código do produto não iniciado; migrations não executadas; testes não executados; benchmarks não executados; deploy não realizado. Uma tarefa marcada como planejada neste texto **não significa que foi executada**. Os nomes de branches, artefatos e mecanismos de governança que não provêm de decisões superiores são **convenções operacionais homologadas para execução**.

## 1. Finalidade, autoridade e alcance

### 1.1 Pergunta que este documento resolve

Transformar os itens do backlog aprovado F00–F11 em **ordem operacional de construção e aceitação**, indicando para cada unidade: pré-requisitos, escopo controlável, entrega, evidência de validação, responsável futuro, integração e reversão, sem reescrever a norma que rege o conteúdo funcional.

### 1.2 Hierarquia e remissões

A ordem de precedência é: **`00` decisões canônicas > `01` requisitos consolidados > documentos especializados `02`–`12` > `13` testes > `14` backlog > este `15` > `README.md` > `IAS-arquitetura-proposta.md` (histórico)**. Os IDs `IAS-BL-*` são mantidos intactos; não se criam IDs de requisitos, métodos HTTP, códigos de erro, eventos, estados ou claims neste documento.

Fontes temáticas de interpretação obrigatória no início de toda tarefa:

| Tema | Fonte de verdade |
|---|---|
| Escopo, decisões e fronteira IAS/aplicação | `00`, `01`, `02`, documento-base histórico |
| Entidades e estados | `03`, `04` |
| Papéis, capacidades, coordenação e invariantes | `05`, `07` e `00` |
| Componentes, topologia e integração | `06` |
| Tabelas, migrations, locks e transações | `07` |
| Rotas, campos, erros, cookies, idempotência, OpenAPI | `08` |
| Ameaças, falhas, segredos e proteções | `09` |
| Sessões, tokens, chaves e refresh | `10` |
| Bootstrap, configuração, rollout, restore e recovery | `11` |
| AuditEvent, logs, métricas, tracing, retenção | `12` |
| Testes, planos CONC/SEG/CARGA/OPS, QG, evidências | `13` |
| IDs de itens, critérios e gates de fase | `14` v0.2.4 |

### 1.3 Fronteira não negociável

Cada aplicação consumidora possui **instância exclusiva do IAS**, incluindo deploy, banco PostgreSQL, chaves, segredos, usuários, papéis, capacidades e sessões. O IAS mantém identidade e autorização **estrutural**; a aplicação mantém autorização **contextual**. Uma chave `courses.read` é opaca para o IAS e não implica inspeção de matrícula, pagamento ou domínio. Não haverá servidor central compartilhado multi-tenant na V1.

A arquitetura aprovada preserva **sessão persistente + access token assinado curto + validação local na API consumidora + renovação silenciosa controlada pelo IAS**. Introspecção e reautenticação são conceitos da arquitetura mais ampla, **não entregáveis implementáveis da V1**.

### 1.4 Exclusões explícitas da V1

Não incorporar, sem alteração canônica aprovada: cadastro público, convite, aprovação como fluxo, verificação de e-mail, recuperação autônoma, senhas temporárias/obrigatoriedade de troca como fluxo próprio, MFA, identidade federada, introspecção, reautenticação, capacidades diretas de usuário, SDK ou middleware proprietário dedicado, CLI separada, painel administrativo gráfico, reconciliação externa de domínio ou multi-tenancy central. **A V1 inclui a alteração própria de senha prevista no backlog F06; isso não autoriza fluxos de recuperação autônoma.**

### 1.5 Legenda dos graus de autoridade

- **[N] Normativo derivado:** transcrição, remissão ou consequência necessária de `00`–`14`.
- **[P] Proposta operacional:** convenção de execução sugerida neste documento; aprovação deste documento a torna aplicável à gestão do trabalho, sem alterar comportamentos superiores.
- **[A] A confirmar antes do uso:** escolha de infraestrutura, equipe, ferramenta ou cronograma dependente de decisão humana.
- **[B] Bloqueio:** conflito ou lacuna que impede o item afetado, exige decisão superior e replanejamento localizado.

Se [P] ou [A] conflitar com [N], o plano **não** decide silenciosamente: bloqueia a unidade e solicita deliberação.

## 2. Premissas de execução

1. **[N]** Linguagem **Go**; serviço modular executável único, sem microserviços inventados; HTTP pela pilha aprovada, `pgx/v5`/`pgxpool`, SQL parametrizado, migrations conforme `07`/`11`; PostgreSQL como persistência autoritativa. Versões concretas devem obedecer `00`, `06`, `11` e `13`.
2. **[N]** Schema físico integral de `07` preservado; não criar colunas, índices, entidades ou estados para facilitar uma tarefa.
3. **[N]** Ordem física global de locks **`07 §11.1`** prevalece em login, refresh, autorização, revogação e demais fluxos correlatos; coordenação singleton `authorization_coordination (id=1)` deve preceder aquisição das entidades correspondentes quando assim especificado.
4. **[N]** Writer transacional de auditoria, core durável de idempotência e core de rate limiting devem estar disponíveis na F01; a coordenação de concessão e a representabilidade do JWS final (teto de **4096 bytes**) precedem primeira concessão da F02.
5. **[N]** Qualidade, segurança e evidências são requisitos de cada item aplicável, não um trabalho relegado exclusivamente à F11.
6. **[P]** A unidade padrão de integração será uma mudança pequena e revisável (*pull request* ou equivalente), preferencialmente correspondente a um item IAS-BL. Itens maiores podem ser subdivididos em subentregas internas sem mudar seu ID normativo nem marcar conclusão prematura.
7. **[P]** A ordenação deste documento é um **roteiro de precedência**, não estimativa de esforço nem compromisso de duração; nenhum prazo ou data de release é considerado aprovado.
8. **[P]** A especificação de tarefas deve ser independente do fornecedor de agentes de IA; agentes podem implementar, revisar e preparar evidência **somente sob delegação humana futura**, sem serem autoridade de aprovação de arquitetura ou de release.

## 3. Modelo de governança e gates

### 3.1 Papéis de governança propostos [P]

| Função | Responsabilidade | Limite |
|---|---|---|
| Responsável humano do produto/engenharia | Aprovar plano, mudanças normativas, início da implementação, exceções permitidas e release | Aprovação explícita e registrável; não presumida |
| Analista/arquiteto técnico | Delimitar tarefas, conferir fontes, dependências, riscos e prontidão para execução | Não altera normas nem aprova unilateralmente requisitos |
| Executor humano ou agente delegado | Produzir código, testes, migrations e evidências dentro da tarefa autorizada | Não amplia escopo ou mergeia por conta própria sem política aprovada |
| Revisor independente | Contestação técnica, de contratos, segurança, invariantes e regressões | Não substitui a aprovação humana |
| Responsável pela integração | Aplicar gate de merge, verificar CI, rastreabilidade e rollback | Não trata check ausente como check aprovado |

Uma pessoa pode acumular funções operacionais, mas **o executor não é a única fonte de aprovação da própria entrega**. A política concreta de segregação e nomes de responsáveis fica [A] pendente de deliberação.

### 3.2 Gates documentais e executivos

| Gate | Momento | Evidência mínima | Autoridade |
|---|---|---|---|
| **D15-REV** | Revisão da proposta `15` | Parecer técnico, matriz de achados, correções e análise regressiva | Revisão independente proposta |
| **D15-APV** | Aprovação de `15` | Aprovação humana explícita da versão final | Humana |
| **DEV-START** | Antes de qualquer código/migration | D15-APV + autorização humana **separada e expressa** para implementar, escopo/ambiente/primeira tarefa aprovados | Humana |
| **TASK-READY** | Antes de cada tarefa | Cartão de execução completo, fontes lidas, dependências e riscos resolvidos | Gestão técnica [P] |
| **PR-GATE** | Antes do merge | Evidências adequadas ao item, revisão independente, testes/compatibilidade/rollback | Integração [P] |
| **Fxx-GATE** | Ao concluir cada fase | Todos os seus IAS-BL validados e aceitos conforme `14` | Humana ou delegação formal [A] |
| **REL-GATE** | Ao fim da F11 | `13` QG-01–05, CONC, SEG, CARGA, OPS, rastreabilidade, revisão independente e aprovação humana | **Humana obrigatória** |

**D15-APV não equivale a DEV-START.** Qualquer alteração de comportamento, segurança, contrato, arquitetura, persistência ou decisão canônica durante execução depende de revisão e aprovação superiores **antes** de continuar o módulo afetado.

### 3.3 Estados de execução [N]

Usar **somente** os estados documentados em `14 §3`: `planned` → `in_progress` → `implemented` → `validated` → `done`; `blocked` quando necessário. Transições dependem de fatos comprovados, não da intenção do executor. `planned` descreve **todos** os itens nesta versão. Os nomes de gates e cartões são convenções **de gestão do trabalho**, não estados de domínio persistidos no IAS.

## 4. Estrutura de trabalho e identificação

### 4.1 Regra de decomposição [P]

- **Unidade de rastreamento:** `IAS-BL-Fxx-nnn` do backlog. Nunca substituir ou renumerar.
- **Unidade de execução:** `IAS-EX-Fxx-nnn` como *alias de planejamento* 1:1 do `IAS-BL-Fxx-nnn`, sem reivindicar natureza de requisito. Se necessário, `IAS-EX-Fxx-nnn-a`, `-b` etc. representam PRs parciais; o BL só chega a `done` após todos os critérios.
- **Unidade de evidência:** diretório por item, commit e ambiente, na convenção sugerida `evidence/<fase>/<bl-id>/<commit>/` (não é prescrição normativa de nome de arquivo).
- **Unidade de aprovação:** tarefa, gate de fase e gate global; nenhuma delas pode suprimir um gate superior.

### 4.2 Cartão obrigatório para qualquer tarefa executável [N + P]

```yaml
execution_id: IAS-EX-Fxx-nnn          # [P] alias do backlog
backlog_id: IAS-BL-Fxx-nnn            # [N]
status: planned                       # [N] estado de 14
objective: ...
source_sections: ["00 §...", "07 §...", "08 §...", "14 IAS-BL-..."]
predecessors: ["IAS-BL-..."]
files_or_packages_expected: []        # caminhos reais validados após existir repositório
invariants: []
api_contracts: []                     # usar literais exatos de 08; vazio se não aplicável
database_tables_and_locks: []         # referenciar 07 §11.1; não inventar SQL
security_controls: []
audit_and_observability: []            # usar catálogo fechado de 12
test_plan: {positive: [], negative: [], concurrency: [], integration: []}
evidence_expected: []
rollback_plan: ...
acceptance_checks: []
review_required: true                 # [P] política de controle
human_authorization: pending          # [P] gate operacional, não estado do IAS
```

Campos `...` são placeholders de template, **não valores homologados**. Os contratos e fontes precisam ser preenchidos **a partir dos arquivos de referência no momento da abertura da tarefa**; não inferir nomes de pacotes, rotas ou eventos a partir do título do item.

### 4.3 Protocolo de trabalho por unidade [P]

```text
identificar IAS-BL e consultar 00–14 relevantes
→ montar cartão e dependências
→ procurar ambiguidades e risco de contrato/segurança
→ obter autorização humana de execução conforme gate vigente
→ criar teste com caso positivo e negativo (quando aplicável)
→ comprovar estado inicial (falha esperada ou baseline reproduzível)
→ implementar mudança mínima sem bypass
→ executar verificação focal + regressão impactada
→ conferir migrations / transação / locks / rollback se aplicável
→ inspecionar auditoria, logs e ausência de segredos
→ revisão técnica independente
→ anexar evidências e decidir merge
→ atualizar rastreabilidade e estado, nunca antes da evidência
```

O uso de teste primeiro deriva da estratégia `14 §2.2`; etapas de PR e controle de merge são propostas operacionais deste documento. Falha inicialmente esperada de teste não deve ser confundida com teste final aprovado.

## 5. Grafo diretor, caminho crítico e paralelismo

### 5.1 Dependências normativas de fase [N]

```text
F00 → F01 → F02 → F03 → F04 → F05 → F06
                   └────────→ F07  (pode avançar depois de F01/F02)
F04 + F05 + F06 + F07 → F08
F01..F08 → F09 → F10 → F11
```

A sequência normativa de fases `F02 → F03 → F04 → F05` é estrita e reflete dependências físicas de coordenação e persistência:
1. **F02 (Bootstrap e coordenação inicial):** antecipa as primitivas de bloqueio transacional singleton `authorization_coordination (id=1)` e o cálculo de representabilidade de token (limite de 4096 bytes JWS) em `IAS-BL-F02-004`, utilizando o writer durável de `audit_events` de F01 antes de qualquer concessão operacional;
2. **F03 (Autorização estrutural interna):** consome a coordenação de F02 e estabelece a projeção determinística de autoridade, a coordenação transacional ordinária para mutações com múltiplos alvos (`IAS-BL-F03-003`) e a guarda inviolável do último administrador completo (`IAS-BL-F03-004`);
3. **F04 (Autenticação humana e emissão inicial):** consome as funções de autorização de F03, rate limiting e auditoria de F01, aplicando compulsoriamente a ordem física global de locks de `07 §11.1`;
4. **F05 (Administração de identidade e autorização):** consome diretamente a coordenação e invariantes de F03 e a autenticação/senhas de F04 para viabilizar as rotas administrativas.

A representação conserva a lógica de `14 §18`: F07 pode ter execução paralela a F03–F06 após satisfazer suas dependências reais; F08 demanda as superfícies humanas e de serviço disponíveis. **O desenho não converte dependências de tarefa em autorização de merge ou de uso produtivo**. F09/F10 e F11 possuem dependências adicionais do backlog.

### 5.2 Caminho crítico lógico [N + inferência de planejamento]

`F00 → F01 → F02 → F03 → F04 → F05 → F06 → F08 → F09 → F10 → F11` é o caminho obrigatório mais longo representado no backlog **em termos de fases dependentes**, não o maior em horas de trabalho. A identificação do caminho crítico temporal e das folgas depende de estimativas e equipe ainda não definidas [A]. F07 precisa estar integrado antes da validação de F08.

### 5.3 Semáforo de paralelismo [P]

| Situação | Regra executiva proposta |
|---|---|
| Leitura documental, preparação de testes isolados, escrita de casos de contrato | Pode ser paralela sem alterar baseline |
| F07 depois de pré-requisitos efetivos de F01/F02; F03–F06 na trilha humana | Paralelismo **condicional**, desde que não modifique simultaneamente schema, chaves ou contratos comuns |
| Duas mudanças sobre a mesma migration, tabela/lock, catálogo de erro, auditoria ou autorização | **Serializar** ou declarar interface estável prévia; integração só após teste conjunto |
| Mutação de autorização e criação/refresh de sessão concorrentes | Só após definição e prova da ordem global de locks e invariantes de representabilidade |
| Endpoints de autenticação e administração dependentes de locks | Preparação antecipada isolada permitida; implementação, integração e merge bloqueados até validação dos mecanismos de F01, F02 e F03 |
| Segurança, auditoria, rastreabilidade e testes | Devem acompanhar as entregas desde a fase inicial; F08/F09 apenas aprofundam/consolidam |
| Revisão por agente distinto e revisão humana | Permitida como apoio; aprovações humanas e independência de revisão exigida pelo gate não são substituídas |

**Regra explícita de coordenação para endpoints dependentes de locks (REV15-005):**
As atividades preparatórias de análise técnica, consulta e interpretação dos contratos aprovados, elaboração de cartões de execução, planejamento de testes e preparação isolada de casos de teste (positivos, negativos, de borda e cenários de concorrência) para endpoints das fases F04 e F05 poderão ocorrer em paralelo, desde que preservem integralmente os contratos e invariantes aprovados e não introduzam alterações de comportamento ou dependências não autorizadas.

A implementação dos componentes dependentes da coordenação transacional compartilhada (acesso a dados, fluxos que dependem de invariantes transacionais), assim como sua integração e merge em F04 (notadamente login humano `IAS-BL-F04-011`) e em F05 (criação de conta `IAS-BL-F05-001`, substituição/desabilitação de credenciais `IAS-BL-F05-005`/`006`, e vínculos `IAS-BL-F05-009`/`010`), somente poderá avançar após a consolidação, integração e validação das primitivas correspondentes de F01, F02 e F03, respeitando as dependências normativas de cada tarefa. Atividades preparatórias não constituem evidência de conclusão, não substituem testes de integração com PostgreSQL real e não autorizam antecipar gates de fase.

Todas as operações concorrentes devem observar compulsoriamente a ordem física global de locks definida em `07 §11.1`: (1) linha singleton `authorization_coordination (id=1)` para operações que alteram ou projetam autorização; (2) chave idempotente; (3) pares de rate limit em ordem binária e `login_failure_states`; (4) `accounts` em UUID crescente; (5) `roles` e `capabilities`; (6) `credentials`/`service_clients`; (7) `sessions` por ID; (8) `refresh_token_families`; (9) `refresh_tokens`; (10) vínculos, auditoria e resultado. Toda emissão de token humano e toda alteração de autorização seguem obrigatoriamente `singleton → conta`. É mandatória a apresentação de evidências formais de testes de concorrência e integridade transacional antes da aprovação do gate da fase correspondente.

**Regra de conflito:** concorrência no desenvolvimento nunca justifica concorrência insegura no produto. Se houver risco de lock inversion, migração incompatível ou contratos divergentes, bloquear integração e serializar os PRs.

## 6. Ondas executivas e marcos de integração [P]

As ondas são **janelas lógicas**, não sprints ou prazo prometido. A fase do backlog permanece estável. Marcos abaixo são tags internas de **planejamento**; não significam releases produtivas.

| Onda | Fases | Marco sugerido | Resultado interno esperado | Pré-requisito |
|---|---|---|---|---|
| W00 | F00 | `M00-foundation` | Compilação, static checks e testes-base reproduzíveis | DEV-START |
| W01 | F01 | `M01-runtime` | Config validada, schema, PostgreSQL, health e primitivas duráveis | M00 |
| W02 | F02 | `M02-bootstrap` | Bootstrap/auditoria, chave e primeira concessão operacional coordenada | M01 |
| W03 | F03 | `M03-authz-core` | Projeção de papéis e capacidades com invariantes | M02 |
| W04 | F04 | `M04-human-login` | Login humano, sessão e emissão inicial testados | M03 |
| W05 | F05 | `M05-admin` | Administração de contas/catálogos/vínculos, contrato fiel | M04 |
| W06 | F06 | `M06-session-cycle` | Refresh, logout, troca própria e revogação | M05 |
| W07 | F07 | `M07-service` | Autenticação e tokens de serviço | M02; pode avançar em paralelo sob controles |
| W08 | F08 | `M08-edge-security` | Controles transversais integrados nas duas trilhas | M06 + M07 |
| W09 | F09 | `M09-audit-operations` | Consulta/exportação, retenção e observabilidade | M08 |
| W10 | F10 | `M10-continuity` | Rotação/recovery/backup/restore ensaiáveis | M09 |
| W11 | F11 | `M11-candidate` | Candidata homologável com evidências completas e revisão | M10 |

Não usar `Mxx` como substituto dos gates Fxx. A versão/tag exata, a cadência de release e o processo de promoção são [A].

## 7. Estratégia de branches, commits, revisão e merge [P]

1. **Repositório:** única linha de integração protegida (`main`, *nome proposto*); nenhuma escrita direta sem checagem/revisão. Política exata da plataforma [A].
2. **Branches curtos:** convenção obrigatória `<tipo>/ias-bl-fxx-nnn-<descricao>`, onde o tipo pode ser `feat/`, `test/`, `docs/`, `fix/` ou `chore/` (para migration, infraestrutura ou manutenção).
   - *Exemplo feat:* `feat/ias-bl-f01-009-audit-event-writer`
   - *Exemplo test:* `test/ias-bl-f04-011-login-locks-concurrency`
   - *Exemplo chore:* `chore/ias-bl-f01-005-v1-schema-migrations`
   - *Exemplo fix:* `fix/ias-bl-f06-002-refresh-tolerance-window`
3. **Commits:** assunto obrigatoriamente iniciado pelo identificador canônico `IAS-BL-Fxx-nnn:` seguido de verbo no infinitivo e escopo objetivo da alteração; alterações normativas exigem referência à aprovação superior no corpo do commit. *Conventional Commits* permanecem opcionais [A], sem substituir a referência ao backlog.
   - *Exemplo 1:* `IAS-BL-F01-009: implementar writer transacional de AuditEvent e base de contencao`
   - *Exemplo 2:* `IAS-BL-F04-011: integrar POST /v1/auth/login sob ordem fisica global de locks`
   - *Exemplo 3:* `IAS-BL-F05-004: configurar parametros e calibracao de Argon2id para senhas administrativas`
   - *Exemplo 4:* `IAS-BL-F06-002: implementar janela tecnica de reapresentacao de 5s para refresh`
4. **Cadeia de rastreabilidade verificável:** a rastreabilidade deve permanecer verificável e auditável de ponta a ponta em todos os elos do ciclo de vida:
   - **Tarefa / Alias de execução:** `IAS-EX-Fxx-nnn` mapeada 1:1 ao item normativo `IAS-BL-Fxx-nnn`;
   - **Branch de trabalho:** vinculada ao identificador (`<tipo>/ias-bl-fxx-nnn-<descricao>`);
   - **Commit:** identificado pelo prefixo `IAS-BL-Fxx-nnn:`;
   - **Pull Request / Code Review:** título contendo `IAS-BL-Fxx-nnn`, com escopo estritamente delimitado e remissão às seções normativas aplicáveis;
   - **Evidência de validação:** artefatos arquivados na convenção `evidence/<fase>/<bl-id>/<commit>/` contendo logs, relatórios de teste, cobertura e race reports associados ao commit exato.
   Nenhuma entrega é considerada válida ou mesclável sem que essa cadeia permaneça íntegra e auditável.
5. **PR de propósito único:** alterações e testes relacionados; evitar múltiplas fases no mesmo PR. Exceção fundamentada apenas quando transação ou integridade exigir entrega coesa.
6. **Revisão:** pelo menos uma revisão independente do executor [P]; mudanças de autenticação, chaves, autorização, locks, migrations ou recovery requerem escrutínio específico dessas fontes e revisão de segurança [P].
7. **Merge bloqueado:** falha de testes (incluindo qualquer data race reportada pelo detector `-race`), alteração contratual não aprovada, documentação de dependência faltante, quebra de rastreabilidade, risco de vazamento, ausência de plano de reversão seguro ou sem evidência reproduzível.
8. **Rebase/integração:** validar no commit efetivamente mesclado; PR verde em commit anterior não prova qualidade do `main` após merge.
9. **Branches/release:** nenhuma tag autoriza deploy por si; promoção exige gate próprio.

## 8. Ambientes, configuração e dados de teste

### 8.1 Categorias de ambiente [P]

| Ambiente | Objetivo | Política |
|---|---|---|
| Local de desenvolvimento | Execução isolada e feedback rápido | Dados sintéticos e segredos descartáveis |
| CI de integração | Reproduzir testes e migrations em PostgreSQL real | Ambiente efêmero isolado por job, versões fixadas e segredos protegidos |
| Homologação técnica | Exercitar E2E, abuso, concorrência, rotação e recovery | Topologia de referência de `13` quando o ensaio exigir; acesso controlado |
| Homologação de carga/DR | Medições comparáveis de 100/300 RPS e RTO/RPO | Exatamente as condições normativas de `13 §2`, `§5`, `§7`; não substituir por laptop |
| Produção por aplicação | Operação futura de uma instância exclusiva | **Não autorizada nesta fase documental**; requisitos de `11` e gate humano específico |

### 8.2 Baseline técnica [N]

O ambiente de ensaio final deve obedecer **integralmente a `13 §2`**, inclusive separação de injetor de carga e uso de PostgreSQL real. O hardware, as versões e os parâmetros serão copiados de `13` para a automação apenas na execução autorizada; este plano **não estabelece topologia alternativa**. O PostgreSQL 16+ e o perfil de teste de `13` são referência; detalhes exatos de plataforma de CI, nuvem, host, runner e segredo ficam [A].

### 8.3 Migrações, operações e ambientes [N + P]

- **Separação operacional e ferramenta aprovada:** as migrations são versionadas e executadas exclusivamente via ferramenta aprovada `golang-migrate/migrate` (`IAS-DEC-056`); a execução **não** deve ocorrer no startup da API HTTP, preservando a separação do modo operacional dedicado (`migrate`) no mesmo executável conforme `11 §12` e `IAS-BL-F01-006`.
- **Preflight de integridade mandatória antes da aplicação:** antes de aplicar qualquer migration em qualquer ambiente, é obrigatório executar um preflight de integridade operacional que:
  1. Detecte a versão corrente do schema e comprove a ausência de estado `dirty` decorrente de execução anterior parcial ou interrompida (`11 §12.4`); a marcação `dirty` constitui condição estritamente impeditiva/bloqueante que exige intervenção operacional explícita antes de qualquer avanço e impede a prontidão do serviço (`readiness HTTP 503`);
  2. Comprove a compatibilidade estrita entre a versão de código em implantação e o schema resultante (`11 §12.6`);
  3. Inspecione e classifique previamente as condições formais de reversibilidade da migration a ser aplicada (aditiva, neutra ou potencialmente redutora/destrutiva).
- **Distinção rigorosa entre modalidades de reversão e recuperação (`IAS-DEC-056` e `11 §12.7`):**
  - **Rollback de código:** retorno do executável/contêiner à versão anterior. **Rollback de código não desfaz automaticamente migration de banco**. O rollback de código só pode ser acionado se o código anterior, o schema corrente e os dados persistidos continuarem mutuamente compatíveis (`11 §12.7`);
  - **Rollback de schema (migration `down`):** reversão de alterações estruturais via scripts `down` da ferramenta homologada. O rollback de migration **somente é permitido** quando a migration correspondente for explicitamente e comprovadamente reversível sem perda de dados, sem inconsistência e sem quebra de integridade referencial, e quando a versão do código de destino aceitar com exatidão o estado resultante (`11 §12.7`). Migrations destrutivas ou potencialmente destrutivas (remoção de colunas/tabelas, estreitamento de tipos ou constraints) **não podem ser revertidas automaticamente por scripts `down` presumidos** sem prova cabal de segurança;
  - **Roll-forward (correção para frente):** quando a segurança da reversão não puder ser garantida ou quando o rollback de schema acarretaria perda ou inconsistência de dados, a estratégia mandatória é a aplicação de uma nova migration corretiva e/ou nova versão de código compatibilizadora (`11 §12.7`), preservando a evolução linear do banco;
  - **Restore (recuperação conservadora via backup):** restauração física de cópia de segurança e replay de WAL (`11 §14`), procedimento emergencial reservado a desastres ou corrupção irrecuperável por meios normais. Exige invalidação compulsória de sessões ativas e manutenção de prontidão negativa (`readiness HTTP 503`) até validação integral da integridade (matriz de divergência pós-restore OPS-05).
- **Preservação incondicional de invariantes:** nenhum procedimento de migration, rollback, roll-forward ou recuperação pode violar a durabilidade dos eventos de auditoria (`audit_events` e `containment_evidence`), a integridade de sessões e famílias de tokens, o singleton de coordenação (`id=1`), as restrições relacionais ou as constraints e locks descritos em `07`.
- **Segurança de credenciais e integridade operacional:** credenciais reais e segredos criptográficos jamais devem constar em fixtures, repositórios, logs, PRs ou artefatos de evidência. Backup e restore integram a governança de continuidade e segurança operacional, **não servindo como alternativa informal** para mascarar inconsistências ou regressões.

## 9. Pipeline de CI e evidências [P subordinada a 13]

### 9.1 Portões contínuos propostos

| Etapa de esteira | Execução prospectiva | Enquadramento |
|---|---|---|
| S0 — Preflight | Identidade da tarefa, commit, fonte normativa, diff, segredos e dependências | [P] preparação |
| S1 — Higiene | `gofmt -s -l .`, `go vet ./...`, `staticcheck ./...` | [N] QG-01 |
| S2 — Unitários | `go test -race ./...` cobrindo testes unitários com casos positivos, negativos e bordas sob detector de concorrência obrigatório | [N] `13 §3.2`, estratégia `13` |
| S3 — Integração | `go test -race` em suítes com PostgreSQL real (`testcontainers-go`); migrations, constraints, transações, eventos, API | [N] `07`, `08`, `11`, `13 §3.2` |
| S4 — Concorrência | Ensaios específicos de concorrência transacional no PostgreSQL (`sync.WaitGroup`, barreiras de goroutines, planos CONC) sob `go test -race` | [N] `13 §3.2`, QG-02, CONC |
| S5 — Contratos | OpenAPI 3.0 com `kin-openapi`, schemas, erro, cookie, headers | [N] `08`, `13`; 100% E2E no gate final |
| S6 — Segurança | SEG aplicáveis, fuzzing/abuso quando previsto, inspeção dos cinco sinks | [N] `09`, `12`, `13` |
| S7 — Ensaios controlados | CARGA/OPS em infraestrutura normativa, nas condições e fases pertinentes | [N] `13`; **não** exigir carga integral em todo PR |
| S8 — Empacotamento | Evidências, inventário de versões, matriz de rastreabilidade e revisão | [N] F11 / [P] execução |

Os comandos exatos de harness e tempo de execução dependem do repositório ainda inexistente [A]. Não inventar suites aprovadas nem dizer que `go test` simples comprova todos os planos. Os ensaios integrais são obrigatórios no gate F11; os gates locais selecionam a regressão impactada **sem relaxar os critérios de `14 §21`**.

**Obrigatoriedade do Go Race Detector e distinção de concorrência:**
1. **Obrigatoriedade incondicional de `-race` no CI:** Conforme `13 §3.2` e o Gate QG-02 (`13 §9.1`), a flag nativa do compilador Go `-race` (`go test -race`) é de **uso compulsório em todas as execuções de testes unitários (S2), testes de integração (S3) e testes de concorrência (S4) na esteira de integração contínua (CI)**. O critério eliminatório é estrito: **exatamente zero data races reportadas** pelo compilador. Qualquer ocorrência de data race constitui falha impeditiva (*blocker*) que veda o avanço da tarefa ou o merge do PR.
2. **Diferenciação clara entre detecção de data races e concorrência transacional:**
   - **Detector de data races do Go (`-race`):** instrumentação do runtime do Go em nível de processo/memória para detecção de condições de corrida (*data races*) entre goroutines acessando simultaneamente posições de memória compartilhada sem sincronização adequada;
   - **Ensaios específicos de concorrência transacional no PostgreSQL:** validações funcionais da consistência e isolamento no banco sob disputa simultânea (locks explícitos de linha `FOR UPDATE`, ordem física global de `07 §11.1`, nível de isolamento `READ COMMITTED`, prevenção de deadlocks `40P01`, idempotência e preservação de invariantes de autorização e sessão).
   Ambas as validações são simultâneas e complementares: os ensaios de concorrência transacional no PostgreSQL e as suítes de integração executam compulsoriamente sob o detector `-race` ativo no processo Go.
3. **Aplicação contínua desde as fases iniciais:** a exigência do detector `-race` não é postergada para o gate final F11; ela é aplicada de forma contínua no CI desde as fases iniciais à medida que cada suíte de testes for implementada (iniciando pelos testes unitários e de integração de persistência em F00/F01 e expandindo-se continuamente através de F02 a F10).
4. **Proporcionalidade do pipeline de CI:** para assegurar feedback ágil durante o desenvolvimento, os testes unitários, de integração focal e de concorrência aplicáveis ao escopo do PR executam sob `-race` nas etapas S2–S4. Ensaios de carga contínua extensivos (CARGA-01 e CARGA-02 com base pré-populada de 20.000 MAU) e simulações completas de disaster recovery (OPS) pertencem a S7 e aos gates pertinentes, não sendo exigidos em sua totalidade em cada PR rotineiro, salvo determinação normativa específica.

### 9.2 Pacote mínimo de evidências [N]

Conservar, conforme aplicável e conforme `13 §9` / `14 §16`, `test-results.json`, `coverage.out`, `coverage.html`, `race-report.txt`, `openapi-validation.log`, `load-test-summary.json`, evidências CONC/SEG/OPS, inventário de versões e commit, logs sanitizados e relatórios de revisão. A pasta sugerida é convenção [P]; conteúdo e critérios de aprovação pertencem a `13`.

### 9.3 Integridade da evidência [P]

Cada artefato deve associar **commit exato, versão de Go, versão de PostgreSQL, versão de migration, configuração não secreta, data e comando**, sem dados sensíveis. Não marcar `validated` com resultado de outro commit ou ambiente incompatível. Em erro de CI ou evidência ausente, o status permanece `implemented` ou `blocked`, nunca `done`.

## 10. Estratégia de testes e rollout progressivo

- Teste **primeiro** onde aplicável, incluindo assertion negativa genuína; não escrever apenas testes que reproduzam o comportamento já gerado pelo próprio agente.
- **Testes de transação e concorrência** desde F01–F04, não somente F11. Comprovar atomicidade e fail-closed frente a falha após mutação e antes de commit.
- **Conformidade de API:** mapear método, rota, payload e código de erro **literalmente de `08`**; usar `kin-openapi` conforme `13`. Não criar status/erro para simplificar testes.
- **Criptografia/sessões:** preservar Argon2id, JWT ES256/JWKS, limites e tempos de `09`/`10`/`11` e especificidades contratuais de `08`; o ciclo humano e o de serviço permanecem distintos.
- **Rollback por mudança:** reverter código não desfaz automaticamente migration de banco (`11 §12.7`); rollback de migration é restrito a alterações comprovadamente seguras e reversíveis sem perda ou inconsistência; caso contrário, deve ser utilizado roll-forward ou restore planejado conforme `11` e `IAS-DEC-056`.
- **Rollout de produção:** somente após F11 e decisão humana. Exigir documentação de deploy isolado por aplicação, configuração por instância, backup/restauração, chaves e observabilidade.

## 11. Política de bloqueios, alterações e divergências

**[B] Parar somente o módulo afetado** quando se observar: conflito entre documentos, requisito decisivo omisso, contrato público ambíguo, risco de perda de dados, ameaça sem mitigação, lock inversion, alteração não aprovada de API/schema/catálogo, nova dependência que muda comportamento, ou avanço de funcionalidade futura para V1.

Registrar:

```text
Identificador e sintoma do achado
Documentos, versões e seções conflitantes
Trecho normativo de cada fonte
Impacto (produto / segurança / contrato / persistência / operação)
Tarefas e gates afetados; possibilidade real de isolamento
Alternativas e recomendação (claramente PROPOSTA)
Decisão humana necessária e autoridade documental
Critério de desbloqueio + teste de regressão
```

Não atualizar `00` implicitamente. Mudanças canônicas exigem processo documental próprio, revisão regressiva de `01`–`14` e atualização deste plano antes de implementar. Achados operacionais sem mudança normativa podem ser resolvidos no 15 após aprovação humana correspondente.

## 12. Estratégia de rollback e continuidade por marco

| Marco | Reversão técnica prospectiva | Condição de segurança e verificação |
|---|---|---|
| M00 | Reverter tooling/configuração de build | Qualidade de F00 repetida |
| M01 | Voltar binário/infra compatível; rollback de schema somente quando comprovadamente seguro e reversível conforme `11 §12.7`; caso contrário roll-forward | Integridade de `07`, ausência de estado `dirty`, preflight de integridade, logs de migration |
| M02 | Interromper bootstrap/ativação e usar procedimento por fase de `11` | Nunca duplicar admin, primeiro grant ou key; auditoria durável preservada |
| M03 | Reverter componente de decisão sem invalidar constraints | Último admin, versão de autorização e locks preservados |
| M04 | Desabilitar versão defeituosa por rollback compatível | Sessões, JWT, JWKS, expiração e auditoria sem violação de invariantes |
| M05 | Rollback de handlers mantendo alterações já transacionadas | Não desfazer administrativamente dados legítimos por rollback de código |
| M06 | Substituição compatível respeitando refresh single-use/family/reuse | Não reativar refresh consumido ou sessão revogada |
| M07 | Reverter serviço e cutover de credenciais conforme `11` | Não restaurar credencial comprometida ou exposta |
| M08 | Reverter hardening apenas por versão previamente validada | Nunca desligar um controle normativo para 'desbloquear' teste |
| M09 | Reverter operação de export/retention mantendo trilha auditável | Não recuperar material sensível nem desfazer purge irreversível |
| M10 | Executar plano de `11` para key rotation/recover-admin/restore | `not_ready`/503 enquanto inconsistência; reconciliação OPS-05 |
| M11 | Bloquear promoção e manter candidata não liberada | Falha de QG ou revisão implica nenhum release |

**Princípio transversal:** reversão é apropriada apenas quando preserva invariantes de `00`–`13`. Rollback de código não desfaz automaticamente migration de banco. Migrations só admitem rollback quando comprovadamente seguras, reversíveis sem perda ou inconsistência e compatíveis com a versão de código de destino (`11 §12.7`); caso contrário, adota-se roll-forward ou recuperação/restore planejado (`11 §14`). Operações sem reversão automática segura demandam contenção, correção para frente, backup/restore controlado ou decisão humana documentada.

## 13. Plano de execução item a item — catálogo completo [N + P]

**Convenção:** a tabela preserva integralmente o ID e o título de `14` [N]. A sequência numérica é o **roteiro padrão de abertura** [P], sujeito a dependências por operação descritas em cada item de `14`; não altera os critérios de aceite originais. Um item equivale a uma unidade `IAS-EX-*` proposta, podendo ser subdividida se não couber em um PR coeso. A descrição resumida é apenas auxílio de planejamento; **o texto completo de `14` e os documentos especializados são obrigatórios**.

### 13.1 F00 — Fundação de engenharia

**Pré-requisito de entrada:** DEV-START. **Estratégia:** Organizar módulo e pacotes antes de adicionar mecanismos; primeiro CI/lint, depois harness e inventário de evidências. **Validação local dominante:** gofmt, vet, staticcheck, go test/harness vazio reproduzível; zero comportamento funcional. **Gate:** gate F00 de `14` integralmente comprovado.

| Ordem proposta | Item normativo (1:1 com tarefa) | Entrega de engenharia e referência direta |
|---:|---|---|
| 01 | `IAS-BL-F00-001` — Inicializar módulo Go e estrutura de pacotes | Consultar integralmente item de origem, invariantes e testes. |
| 02 | `IAS-BL-F00-002` — Configurar qualidade estática | Implementar automação de desenvolvimento para: |
| 03 | `IAS-BL-F00-003` — Estruturar harness de testes | Consultar integralmente item de origem, invariantes e testes. |
| 04 | `IAS-BL-F00-004` — Preparar esteira de evidências | Criar mecanismo automatizado para geração e preservação dos artefatos normativos de validação: |

**Critério de saída da F00:** nenhuma linha pode ser tratada como concluída sem o DoD de `14 §21`, as validações aplicáveis de `13` e o gate específico da fase. Se uma execução for fracionada, todas as partes compartilham as restrições e evidências do item normativo.

### 13.2 F01 — Configuração, runtime, persistência-base e primitivas transversais

**Pré-requisito de entrada:** Gate F00. **Estratégia:** Fixar config/segredos, conexão e schema antes das primitivas duráveis; writer de auditoria, idempotência e abuso devem existir antes do bootstrap. **Validação local dominante:** testes PostgreSQL reais de constraints, transação, fail-closed, migrations, health e repetição segura. **Gate:** gate F01 de `14` integralmente comprovado.

| Ordem proposta | Item normativo (1:1 com tarefa) | Entrega de engenharia e referência direta |
|---:|---|---|
| 01 | `IAS-BL-F01-001` — Parser e schema de configuração estática | Implementar rigorosamente a precedência hierárquica aprovada em 11: |
| 02 | `IAS-BL-F01-002` — Validação de configuração e mascaramento | Consultar integralmente item de origem, invariantes e testes. |
| 03 | `IAS-BL-F01-003` — Adaptador de segredos | Implementar a interface de recuperação de segredos de 11: |
| 04 | `IAS-BL-F01-004` — Pool PostgreSQL e fronteira transacional | Consultar integralmente item de origem, invariantes e testes. |
| 05 | `IAS-BL-F01-005` — Migrations V1 completas de `07` | Transcrever integralmente e sem divergências o schema físico aprovado em 07: |
| 06 | `IAS-BL-F01-006` — Executor de migrations | Implementar modo operacional dedicado (migrate) no mesmo executável do IAS: |
| 07 | `IAS-BL-F01-007` — Liveness e readiness de infraestrutura | Implementar os contratos de health check públicos de 08 §§25.1–25.2 e 11: |
| 08 | `IAS-BL-F01-008` — Configuração de trusted proxies | Implementar módulo de parsing e identificação de rede de 09 §12 e 11: |
| 09 | `IAS-BL-F01-009` — Writer transacional de AuditEvent e base de contenção | Antecipar a infraestrutura de escrita durável de auditoria de 07 §10 e 12 §5: |
| 10 | `IAS-BL-F01-010` — Core durável de IdempotencyRecord | Antecipar a infraestrutura transacional de idempotência de 07 §9 e 08 §28: |
| 11 | `IAS-BL-F01-011` — Core durável de rate limiting e controle de abuso | Antecipar a infraestrutura reutilizável de controle de abuso baseada em estado PostgreSQL de 07 §8.1-8.2 e 09 §§3-5: |

**Critério de saída da F01:** nenhuma linha pode ser tratada como concluída sem o DoD de `14 §21`, as validações aplicáveis de `13` e o gate específico da fase. Se uma execução for fracionada, todas as partes compartilham as restrições e evidências do item normativo.

### 13.3 F02 — Bootstrap, material inicial e coordenação de autorização

**Pré-requisito de entrada:** Gate F01. **Estratégia:** Proteger bootstrap com writer durável e coordenação; consolidar em `IAS-BL-F02-004` as primitivas de bloqueio transacional singleton `authorization_coordination (id=1)` e o cálculo de representabilidade de token (limite de 4096 bytes JWS) antes da primeira concessão operacional; chave inicial ativa segundo 11. A integração dessas primitivas constitui pré-requisito não contornável para as etapas posteriores de autorização e autenticação. **Validação local dominante:** bootstrap simultâneo, repetição, primeiro administrador, primeiro grant, TOCTOU, integridade e concorrência transacional, signing key e auditoria. **Gate:** gate F02 de `14` integralmente comprovado, com evidências obrigatórias de integridade transacional e ausência de condições de corrida.

| Ordem proposta | Item normativo (1:1 com tarefa) | Entrega de engenharia e referência direta |
|---:|---|---|
| 01 | `IAS-BL-F02-001` — Modo operacional de bootstrap | Implementar o modo de execução dedicado bootstrap no próprio executável do IAS: |
| 02 | `IAS-BL-F02-002` — Criação dos catálogos estruturais iniciais autorizados | Criar no banco os papéis e capacidades estruturais definidos pela configuração aprovada da instância: |
| 03 | `IAS-BL-F02-003` — Primeira conta administrativa | Provisionar a primeira conta administrativa conforme o fluxo formal de 11 §7: |
| 04 | `IAS-BL-F02-004` — Primitivas transacionais de coordenação de autorização e representabilidade | Implementar, antes da primeira concessão operacional, as primitivas internas necessárias para mutações estruturais de autorização: |
| 05 | `IAS-BL-F02-005` — Primeira concessão operacional | Implementar o procedimento formal de primeira concessão de 11 §§8–9: |
| 06 | `IAS-BL-F02-006` — SigningKey inicial e ativação | Implementar o ciclo de vida inicial da chave criptográfica ES256 conforme 09 e 11: |
| 07 | `IAS-BL-F02-007` — Eventos de auditoria de bootstrap e primeira concessão | Registrar os eventos de auditoria do catálogo fechado utilizando o writer transacional de F01: |

**Critério de saída da F02:** nenhuma linha pode ser tratada como concluída sem o DoD de `14 §21`, as validações aplicáveis de `13` e o gate específico da fase. Se uma execução for fracionada, todas as partes compartilham as restrições e evidências do item normativo.

### 13.4 F03 — Autorização estrutural interna

**Pré-requisito de entrada:** Gate F02. **Estratégia:** Repositórios e projeções determinísticas antes de mutações; consolidar a coordenação transacional ordinária para mutações com múltiplos alvos (`IAS-BL-F03-003`) e a guarda inviolável do último administrador completo (`IAS-BL-F03-004`). A integração e validação desses mecanismos compartilhados sob concorrência são pré-requisitos bloqueantes para a implementação e integração dos endpoints dependentes de autenticação e administração de F04 e F05. **Validação local dominante:** projection, escopo/autoridade, authorization_version, limite JWS, integridade e concorrência do último administrador sob disputas simultâneas. **Gate:** gate F03 de `14` integralmente comprovado com evidências de concorrência e consistência transacional.

| Ordem proposta | Item normativo (1:1 com tarefa) | Entrega de engenharia e referência direta |
|---:|---|---|
| 01 | `IAS-BL-F03-001` — Repositórios e leitura de Role/Capability | Implementar a camada de acesso a dados para leitura de catálogos e vínculos: |
| 02 | `IAS-BL-F03-002` — Cálculo e projeção de autorização efetiva | Implementar a função de projeção determinística de autoridade: |
| 03 | `IAS-BL-F03-003` — Coordenação transacional ordinária de mutações de autorização | Expandir as primitivas de coordenação de F02 para suportar operações administrativas com múltiplos alvos e solicitantes: |
| 04 | `IAS-BL-F03-004` — Invariantes do último administrador completo | Implementar a guarda transacional que impede a remoção do último administrador da instância: |
| 05 | `IAS-BL-F03-005` — Atualização transacional de authorization_version | Implementar a lógica de incremento de versão de autorização por conta: |
| 06 | `IAS-BL-F03-006` — Serviço interno de decisão administrativa | Implementar serviço interno reutilizável para decisão de controle de acesso: |

**Critério de saída da F03:** nenhuma linha pode ser tratada como concluída sem o DoD de `14 §21`, as validações aplicáveis de `13` e o gate específico da fase. Se uma execução for fracionada, todas as partes compartilham as restrições e evidências do item normativo.

### 13.5 F04 — Autenticação humana e emissão inicial

**Pré-requisito de entrada:** Gate F03. **Estratégia:** Normalização/verificação e composição de autoridade precedem sessão/JWS; locks físicos, cookies e auditoria acompanham o login. Atividades preparatórias de análise técnica, interpretação de contratos, montagem de cartões de execução e elaboração de testes isolados podem ocorrer em paralelo, desde que respeitem os contratos aprovados e não antecipem o gate. **Regra de implementação e integração condicionadas (REV15-005):** A implementação dos componentes dependentes de persistência e locks, a integração dos endpoints (em especial `IAS-BL-F04-011` — `POST /v1/auth/login`) e seu merge somente poderão avançar após a consolidação, integração e validação dos mecanismos compartilhados de coordenação de F02 (`IAS-BL-F02-004`), projeção/invariantes de F03 (`IAS-BL-F03-003`/`004`) e primitivas duráveis de F01. O fluxo de login concorrente deve cumprir compulsoriamente a ordem física global de locks de `07 §11.1` (singleton `authorization_coordination (id=1)` quando a operação consulta/projeta autorização → criação/lock de sujeitos de rate limit em ordem binária e `login_failure_states` → conta por UUID crescente → sessões por ID → famílias de refresh/tokens por ID). Atividades preparatórias não substituem testes com PostgreSQL real nem autorizam antecipar gates. **Validação local dominante:** login correto/incorreto, anti-enumeração, expiração, claims, cookie, limits, locks sob concorrência e auditoria atômica. **Gate:** gate F04 de `14` integralmente comprovado com evidências formais de integridade transacional e testes de concorrência.

| Ordem proposta | Item normativo (1:1 com tarefa) | Entrega de engenharia e referência direta |
|---:|---|---|
| 01 | `IAS-BL-F04-001` — Normalização canônica de e-mail para autenticação | Implementar rotina determinística de normalização de e-mail de 09 §11 e 08 §10.1 (testada sob o Plano SEG-04 de 13): |
| 02 | `IAS-BL-F04-002` — Verificação humana de senha | Implementar verificação com resistência a enumeração e temporização constante (Plano SEG-02 de 13): |
| 03 | `IAS-BL-F04-003` — Avaliação de aptidão para autenticação | Implementar avaliação independente das guardas de estado de 04: |
| 04 | `IAS-BL-F04-004` — Conexão de rate limiting de login humano | Conectar as dimensões de autenticação humana ao mecanismo durável de rate limiting de IAS-BL-F01-011 (Plano SEG-01 de 13): |
| 05 | `IAS-BL-F04-005` — Criação de sessão normal/administrativa | Implementar a persistência de sessões em sessions (07 §6.1 e 10 §§2–3): |
| 06 | `IAS-BL-F04-006` — Limites simultâneos de sessão e política FIFO | Aplicar os tetos de sessões ativas por conta de 07 §6.1 e 10 §4: |
| 07 | `IAS-BL-F04-007` — Criação de refresh token family e membro inicial | Implementar a cadeia de renovação de 07 §§6.2–6.3 e 10 §5: |
| 08 | `IAS-BL-F04-008` — Prova CSRF e cookie de renovação | Implementar a entrega de cookies e prova CSRF conforme 08 §10 e 08 §11: |
| 09 | `IAS-BL-F04-009` — Emissão de access token humano ES256 | Implementar a emissão do token JWT de 08 §12 e 10 §6 (Plano SEG-03 de 13): |
| 10 | `IAS-BL-F04-010` — Publicação GET /v1/jwks | Implementar o endpoint público de chaves de 08 §24: |
| 11 | `IAS-BL-F04-011` — Endpoint POST /v1/auth/login e ordem física global de locks | Integrar o login humano aplicando compulsoriamente a ordem física global de locks de 07 §11.1: |

**Critério de saída da F04:** nenhuma linha pode ser tratada como concluída sem o DoD de `14 §21`, as validações aplicáveis de `13` e o gate específico da fase. Se uma execução for fracionada, todas as partes compartilham as restrições e evidências do item normativo.

### 13.6 F05 — Administração de identidade e autorização

**Pré-requisito de entrada:** Gate F04. **Estratégia:** Fluxos de conta e credencial, depois catálogo e vínculos; nunca expor operações antes de autorizar e idempotenciar segundo 08. Atividades preparatórias de análise, montagem de cartões de execução e especificação de testes isolados de administração podem ocorrer em paralelo, preservando os contratos de 08. **Regra de implementação e integração condicionadas (REV15-005):** A implementação de fluxos de persistência e a integração dos endpoints de mutação administrativa e gerenciamento de vínculos (`IAS-BL-F05-001` a `IAS-BL-F05-010`), assim como seu merge, somente poderão avançar após a plena integração e validação da coordenação transacional de mutações (`IAS-BL-F03-003`), da guarda do último administrador (`IAS-BL-F03-004`) e das primitivas duráveis de idempotência e auditoria de F01. Todas as mutações administrativas devem executar sob a ordem física global de locks de `07 §11.1` (aquisição obrigatória do singleton `authorization_coordination (id=1)` antes de qualquer lock em contas por UUID crescente, seguido de vínculos e auditoria durável no mesmo commit). Atividades preparatórias não constituem conclusão nem dispensam validação transacional real. **Validação local dominante:** E2E administrativo conforme 08, autorização negativa, atomicidade, idempotência, disputa concorrente de alteração/revogação, cursor e auditoria. **Gate:** gate F05 de `14` integralmente comprovado com evidências de concorrência e integridade transacional.

| Ordem proposta | Item normativo (1:1 com tarefa) | Entrega de engenharia e referência direta |
|---:|---|---|
| 01 | `IAS-BL-F05-001` — Criação administrativa de conta | Implementar POST /v1/admin/accounts exatamente conforme 08 §16.1: |
| 02 | `IAS-BL-F05-002` — Consulta administrativa de conta | Implementar GET /v1/admin/accounts/{account_id} conforme 08 §16.2: |
| 03 | `IAS-BL-F05-003` — Desativação administrativa de conta | Implementar POST /v1/admin/accounts/{account_id}/disable conforme 08 §16.3: |
| 04 | `IAS-BL-F05-004` — Parâmetros e calibração de Argon2id para senhas administrativas | Implementar rotina de hashing e verificação para operações administrativas de credencial: |
| 05 | `IAS-BL-F05-005` — Substituição administrativa de senha | Implementar POST /v1/admin/accounts/{account_id}/credentials/password/replace conforme 08 §17.1: |
| 06 | `IAS-BL-F05-006` — Desabilitação e comprometimento administrativo de credencial | Implementar as operações de ciclo de vida de credencial de 08 §§17.2–17.3: |
| 07 | `IAS-BL-F05-007` — Operações autorizadas de Role e idempotência | Implementar exclusivamente as operações administrativas autorizadas de papéis conforme 08 §19 e 08 §26.1: |
| 08 | `IAS-BL-F05-008` — Operações autorizadas de Capability e idempotência | Implementar exclusivamente as operações administrativas autorizadas de capacidades conforme 08 §20 e 08 §26.1: |
| 09 | `IAS-BL-F05-009` — Vínculos de papéis de conta: assign e remove | Implementar as operações de vínculo entre Conta e Papel utilizando estritamente as rotas reais de 08 §21.1–21.2: |
| 10 | `IAS-BL-F05-010` — Vínculos de capacidades de papéis: assign e remove | Implementar as operações de vínculo entre Papel e Capacidade utilizando estritamente as rotas reais de 08 §21.3–21.4: |
| 11 | `IAS-BL-F05-011` — Paginação e listagens administrativas | Implementar o padrão de paginação por cursor de 08 §7 e 08 §34.2: |
| 12 | `IAS-BL-F05-012` — Problem Details e catálogo estável de erros administrativos | Implementar respostas de erro conforme especificação RFC 7807 (application/problem+json) e a matriz exata de 08 §29 e 08 §34.3: |

**Critério de saída da F05:** nenhuma linha pode ser tratada como concluída sem o DoD de `14 §21`, as validações aplicáveis de `13` e o gate específico da fase. Se uma execução for fracionada, todas as partes compartilham as restrições e evidências do item normativo.

### 13.7 F06 — Ciclo de sessão e renovação

**Pré-requisito de entrada:** Gate F05. **Estratégia:** Rotação single-use e janela técnica sob testes concorrentes; em seguida reuse, logout, alteração própria e gestão de sessão. **Validação local dominante:** CONC-01 e CONC-02 aplicáveis; refresh de 5s, reuse, sessões, logout e troca própria. **Gate:** gate F06 de `14` integralmente comprovado.

| Ordem proposta | Item normativo (1:1 com tarefa) | Entrega de engenharia e referência direta |
|---:|---|---|
| 01 | `IAS-BL-F06-001` — Refresh single-use com rotação | Implementar POST /v1/auth/refresh conforme 08 §14.2, 10 §5 e 07 §11.1: |
| 02 | `IAS-BL-F06-002` — Janela técnica de reapresentação de 5 segundos | Implementar o tratamento de concorrência não punitiva de 07 §6.3 e 10 §5.3: |
| 03 | `IAS-BL-F06-003` — Detecção e contenção de reuse fora da janela | Implementar o mecanismo de defesa contra furto de refresh token de 10 §5.4: |
| 04 | `IAS-BL-F06-004` — Logout | Implementar POST /v1/auth/logout conforme 08 §14.3: |
| 05 | `IAS-BL-F06-005` — Alteração própria de senha e efeitos transacionais completos | Implementar POST /v1/auth/password/change conforme 08 §14.4, 07 §11.2, 10 §6 e 08 §34.3: |
| 06 | `IAS-BL-F06-006` — Listagem administrativa de sessões | Implementar GET /v1/admin/accounts/{account_id}/sessions conforme 08 §18.1: |
| 07 | `IAS-BL-F06-007` — Revogação administrativa unitária de sessão | Implementar POST /v1/admin/sessions/{session_id}/revoke conforme 08 §18.2: |
| 08 | `IAS-BL-F06-008` — Revogação administrativa de todas as sessões da conta | Implementar POST /v1/admin/accounts/{account_id}/sessions/revoke conforme 08 §18.3: |
| 09 | `IAS-BL-F06-009` — Avaliação de expiração idle e absolute | Implementar decisão consistente de expiração temporal em tempo de execução conforme 10 §3: |

**Critério de saída da F06:** nenhuma linha pode ser tratada como concluída sem o DoD de `14 §21`, as validações aplicáveis de `13` e o gate específico da fase. Se uma execução for fracionada, todas as partes compartilham as restrições e evidências do item normativo.

### 13.8 F07 — Integração de serviço

**Pré-requisito de entrada:** F01/F02 efetivamente concluídas. **Estratégia:** Trilha potencialmente paralela após F02: provisionar cliente/credencial, autenticar serviço e emitir claims próprios; integrar rate limit e auditoria. **Validação local dominante:** erros exatos, credencial inválida, client auth, JWT de serviço e ausência de cross-use humano. **Gate:** gate F07 de `14` integralmente comprovado.

| Ordem proposta | Item normativo (1:1 com tarefa) | Entrega de engenharia e referência direta |
|---:|---|---|
| 01 | `IAS-BL-F07-001` — Persistência e gerenciamento de ServiceClient | Implementar acesso e persistência da entidade ServiceClient de 07 §7.1: |
| 02 | `IAS-BL-F07-002` — ServiceCredential e comparação segura | Implementar gerenciamento de credenciais de serviço de 07 §7.2: |
| 03 | `IAS-BL-F07-003` — POST /v1/service/token e precisão contratual de erros | Implementar o endpoint de emissão de token de serviço conforme 08 §23.2 e 08 §34.3: |
| 04 | `IAS-BL-F07-004` — Emissão e claims do token de serviço | Implementar a estrutura do JWT de serviço de 08 §23.3 (Plano SEG-03 de 13): |
| 05 | `IAS-BL-F07-005` — Conexão de rate limiting de serviço | Conectar a autenticação de serviço ao mecanismo durável de rate limiting de IAS-BL-F01-011: |
| 06 | `IAS-BL-F07-006` — Auditoria durável de eventos de serviço | Registrar os eventos de auditoria do catálogo fechado via writer transacional de F01: |

**Critério de saída da F07:** nenhuma linha pode ser tratada como concluída sem o DoD de `14 §21`, as validações aplicáveis de `13` e o gate específico da fase. Se uma execução for fracionada, todas as partes compartilham as restrições e evidências do item normativo.

### 13.9 F08 — Hardening de segurança, borda e conformidade transversal

**Pré-requisito de entrada:** Gates F04, F05, F06 e F07. **Estratégia:** Consolidar defesa de borda sobre endpoints já existentes, sem rebaixar controles exigidos desde fases anteriores. **Validação local dominante:** SEG-01..SEG-06 conforme aplicáveis, trusted proxies, 64 KiB, CSRF/Origin e fail-closed. **Gate:** gate F08 de `14` integralmente comprovado.

| Ordem proposta | Item normativo (1:1 com tarefa) | Entrega de engenharia e referência direta |
|---:|---|---|
| 01 | `IAS-BL-F08-001` — Hardening de rate limiting e políticas transversais de borda | Consolidar as políticas de limitação de taxa em todas as rotas expostas (Plano SEG-01 de 13): |
| 02 | `IAS-BL-F08-002` — Bloqueios de abuso e proteção contra enumeração | Consolidar as defesas contra ataques de enumeração e força bruta distribuída (Plano SEG-02 de 13): |
| 03 | `IAS-BL-F08-003` — Trusted proxies, canonicalização de IP efetivo e anti-spoofing | Consolidar a extração e validação do endereço IP efetivo conforme o Plano SEG-05 de 13 e 09 §12: |
| 04 | `IAS-BL-F08-004` — CORS, Origin e CSRF transversais | Aplicar os controles de origem de 08 §§11, 26 e 09 §16: |
| 05 | `IAS-BL-F08-005` — Parsing estrito e limites de requisição | Aplicar proteções na camada de transporte HTTP conforme 08 §33.1 e 09 §24: |
| 06 | `IAS-BL-F08-006` — Consolidação transversal de idempotência | Assegurar a conformidade em todas as exatamente cinco operações mutáveis que exigem Idempotency-Key conforme 08 §26.1: |
| 07 | `IAS-BL-F08-007` — Padronização de fail-closed e classificação de falhas | Consolidar a taxonomia de tratamento de falhas de 08 §28 e 09 §36: |
| 08 | `IAS-BL-F08-008` — Sanitização central de respostas e sinks de observabilidade | Garantir a minimização de dados e proteção de segredos em todas as saídas (Plano SEG-06 de 13): |

**Critério de saída da F08:** nenhuma linha pode ser tratada como concluída sem o DoD de `14 §21`, as validações aplicáveis de `13` e o gate específico da fase. Se uma execução for fracionada, todas as partes compartilham as restrições e evidências do item normativo.

### 13.10 F09 — Auditoria avançada, exportação e observabilidade

**Pré-requisito de entrada:** Gates F01–F08. **Estratégia:** Construir leitura/exportação de auditoria sobre writer prévio; complementar retenção, pseudonimização e telemetria sem novas semânticas de eventos. **Validação local dominante:** auditoria de leitura/export, artefato JSONL, retenção, pseudonimização, métricas sem segredos. **Gate:** gate F09 de `14` integralmente comprovado.

| Ordem proposta | Item normativo (1:1 com tarefa) | Entrega de engenharia e referência direta |
|---:|---|---|
| 01 | `IAS-BL-F09-001` — Consulta administrativa autorizada de auditoria | Implementar a interface de consulta interativa de auditoria de 12 §11: |
| 02 | `IAS-BL-F09-002` — Exportação normativa de auditoria | Implementar a operação privilegiada de exportação em lote de auditoria de 12 §12 (recurso normativo integrante da V1): |
| 03 | `IAS-BL-F09-003` — Reconciliação operacional de containment_evidence | Implementar o procedimento de reconciliação para evidências contingenciais de 07 §10.2 e 12 §10: |
| 04 | `IAS-BL-F09-004` — Retenção e expurgo programado de registros | Implementar os procedimentos operacionais de purga de 12 §§13–15: |
| 05 | `IAS-BL-F09-005` — Pseudonimização determinística de identificadores | Implementar o procedimento operacional de pseudonimização de 07 §10.1 e 12 §16: |
| 06 | `IAS-BL-F09-006` — Logs estruturados | Implementar emissão de logs operacionais conforme 12 §20: |
| 07 | `IAS-BL-F09-007` — Métricas normativas | Implementar e expor o catálogo normativo de métricas definido em 12 §21, preservando nomes, tipos, unidades, labels permitidos, cardinalidade e minimização: |
| 08 | `IAS-BL-F09-008` — Tracing distribuído | Instrumentar tracing conforme 12 §§22–23, cobrindo as operações normativas, respeitando sampling, minimização, baixa cardinalidade e proibição de uso como segunda auditoria: |
| 09 | `IAS-BL-F09-009` — Sinais de alerta e neutralidade topológica | Implementar a emissão de sinais para monitoramento operacional: |

**Critério de saída da F09:** nenhuma linha pode ser tratada como concluída sem o DoD de `14 §21`, as validações aplicáveis de `13` e o gate específico da fase. Se uma execução for fracionada, todas as partes compartilham as restrições e evidências do item normativo.

### 13.11 F10 — Operação, rotação, recovery e continuidade

**Pré-requisito de entrada:** Gate F09. **Estratégia:** Exercitar rotações/cutover e recovery; testar backup/restore e matriz pós-restore em estado seguro antes de readiness. **Validação local dominante:** OPS-01..OPS-05, RTO/RPO, rotação, contingência 503/not_ready, matriz de 9 cenários. **Gate:** gate F10 de `14` integralmente comprovado.

| Ordem proposta | Item normativo (1:1 com tarefa) | Entrega de engenharia e referência direta |
|---:|---|---|
| 01 | `IAS-BL-F10-001` — Rotação ordinária de SigningKey | Implementar o procedimento de rotação programada de 11 §10: |
| 02 | `IAS-BL-F10-002` — Contenção por comprometimento de SigningKey | Implementar a retirada emergencial de chave de 11 §10.6: |
| 03 | `IAS-BL-F10-003` — Rotação de chaves HMAC por finalidade | Implementar o cutover isolado para cada família de segredos HMAC de 09 §4 e 11 §12: |
| 04 | `IAS-BL-F10-004` — Substituição de ServiceCredential | Implementar a substituição operacional de credencial de serviço de 11 §11: |
| 05 | `IAS-BL-F10-005` — Recuperação administrativa emergencial (recover-admin) | Implementar o modo operacional recover-admin de IAS-DEC-061 e 11 §13: |
| 06 | `IAS-BL-F10-006` — Backup e procedimentos de cópia de segurança | Implementar procedimentos executáveis de backup de 11 §14: |
| 07 | `IAS-BL-F10-007` — Restore conservador e readiness durante inconsistência | Implementar a restauração conservadora de 11 §14 e 13 (Plano OPS-02): |
| 08 | `IAS-BL-F10-008` — Reconciliação pós-restore e validação da matriz de 9 cenários OPS-05 | Implementar a suíte executável para os nove cenários mandatórios de reconciliação pós-restore de 11 §§14.9, 19 e 13 §7.5: |

**Critério de saída da F10:** nenhuma linha pode ser tratada como concluída sem o DoD de `14 §21`, as validações aplicáveis de `13` e o gate específico da fase. Se uma execução for fracionada, todas as partes compartilham as restrições e evidências do item normativo.

### 13.12 F11 — Integração e homologação da V1

**Pré-requisito de entrada:** Gate F10. **Estratégia:** Executar ensaios finais com stack/hardware de 13 e evidências associadas ao commit; só revisão humana libera release. **Validação local dominante:** QG-01..QG-05, CONC, SEG, CARGA, OPS, contrato 100%, cobertura, revisão independente e gate humano. **Gate:** gate F11 de `14` integralmente comprovado.

| Ordem proposta | Item normativo (1:1 com tarefa) | Entrega de engenharia e referência direta |
|---:|---|---|
| 01 | `IAS-BL-F11-001` — OpenAPI 3.0 executável e validação por kin-openapi | Transcrever integralmente os contratos de 08 para especificação OpenAPI 3.0 oficial: |
| 02 | `IAS-BL-F11-002` — Suíte de testes E2E completa | Implementar e executar bateria de testes ponta a ponta sobre o binário compilado do IAS: |
| 03 | `IAS-BL-F11-003` — Matriz de rastreabilidade executada | Consolidar o mapeamento formal de rastreabilidade bidirecional de 13 §8: |
| 04 | `IAS-BL-F11-004` — Planos de concorrência completos (CONC-01A a CONC-04) | Executar os ensaios de concorrência automatizados sob race detector: |
| 05 | `IAS-BL-F11-005` — Planos de segurança completos (SEG-01 a SEG-06) | Executar a suíte de ensaios de segurança e abuso de 13: |
| 06 | `IAS-BL-F11-006` — Carga, desempenho e ensaio de pico temporário CARGA-02 | Executar ensaios na infraestrutura de referência com base pré-populada de 20.000 MAU: |
| 07 | `IAS-BL-F11-007` — Execução dos planos de operação e DR (OPS-01 a OPS-05) | Executar os ensaios de continuidade operacional de 13: |
| 08 | `IAS-BL-F11-008` — Quality Gate QG-01 (qualidade de código) | Comprovar a aprovação das ferramentas de análise estática de código: |
| 09 | `IAS-BL-F11-009` — Quality Gate QG-02 (ausência de data races) | Executar toda a suíte de testes unitários, de integração e de concorrência com a flag -race ativada no Go e comprovar zero data races no relatório race-report.txt. |
| 10 | `IAS-BL-F11-010` — Quality Gate QG-03 (cobertura de código) | Consultar integralmente item de origem, invariantes e testes. |
| 11 | `IAS-BL-F11-011` — Quality Gate QG-04 (conformidade OpenAPI 100%) | Validar que 100% das requisições e respostas trocadas durante a suíte de testes E2E estejam em conformidade estrita com o documento OpenAPI 3.0 via kin-openapi, com zero violações de contrato registradas em openapi-validation.log. |
| 12 | `IAS-BL-F11-012` — Quality Gate QG-05 (homologação de carga e desempenho) | Produzir o relatório consolidado load-test-summary.json comprovando o cumprimento de todas as metas normativas de rendimento, picos de tráfego e latências p95. |
| 13 | `IAS-BL-F11-013` — Pacote final de evidências reproduzíveis | Compilar e arquivar na esteira de validação o pacote completo de evidências documentais e técnicas: |
| 14 | `IAS-BL-F11-014` — Revisão técnica independente pré-release | Submeter o pacote compilado e todas as evidências a uma auditoria e revisão técnica independente adversarial, verificando: |
| 15 | `IAS-BL-F11-015` — Gate humano explícito de homologação e prontidão | A decisão de declarar a V1 concluída e apta para produção deverá ser uma decisão humana, formal, explícita e registrada, fundamentada na aprovação comprovada de todos os quality gates e planos de teste. |

**Critério de saída da F11:** nenhuma linha pode ser tratada como concluída sem o DoD de `14 §21`, as validações aplicáveis de `13` e o gate específico da fase. Se uma execução for fracionada, todas as partes compartilham as restrições e evidências do item normativo.

### 13.13 Requisitos transversais — aplicáveis a todas as ondas

Os dez itens `IAS-BL-X-001` a `IAS-BL-X-010` de `14 §17` são **checklists permanentes**, não uma fase final postergável. Devem ser anexados ao cartão de cada unidade conforme sua relevância: atomicidade, ordem global de locks, clock determinístico, Problem Details, minimização, proteção de segredos, compatibilidade, fail-closed, instância isolada e independência de domínio. **Nenhum deles é removido por não ter uma linha de implementação exclusiva.**

### 13.14 Fases, contagem e conferência de completude

| Fase | Quantidade de IDs de `14` nesta matriz | Verificação |
|---|---:|---|
| F00 | 4 | IDs contínuos de IAS-BL-F00-001 a IAS-BL-F00-004 |
| F01 | 11 | IDs contínuos de IAS-BL-F01-001 a IAS-BL-F01-011 |
| F02 | 7 | IDs contínuos de IAS-BL-F02-001 a IAS-BL-F02-007 |
| F03 | 6 | IDs contínuos de IAS-BL-F03-001 a IAS-BL-F03-006 |
| F04 | 11 | IDs contínuos de IAS-BL-F04-001 a IAS-BL-F04-011 |
| F05 | 12 | IDs contínuos de IAS-BL-F05-001 a IAS-BL-F05-012 |
| F06 | 9 | IDs contínuos de IAS-BL-F06-001 a IAS-BL-F06-009 |
| F07 | 6 | IDs contínuos de IAS-BL-F07-001 a IAS-BL-F07-006 |
| F08 | 8 | IDs contínuos de IAS-BL-F08-001 a IAS-BL-F08-008 |
| F09 | 9 | IDs contínuos de IAS-BL-F09-001 a IAS-BL-F09-009 |
| F10 | 8 | IDs contínuos de IAS-BL-F10-001 a IAS-BL-F10-008 |
| F11 | 15 | IDs contínuos de IAS-BL-F11-001 a IAS-BL-F11-015 |
| **Total** | **106** | **Sem IDs renumerados** |

A conferência de contagem demonstra a transcrição de títulos do backlog, **não** comprova implementação, nem substitui revisão manual de dependências e contratos.

## 14. Riscos, controles e critérios de escalonamento

| Risco | Fases sensíveis | Controle |
|---|---|---|
| Implementar primeiro endpoint antes de auditoria/idempotência/abuso | F01–F06 | Sequência F01, evidências de persistência e fail-closed |
| Bootstrap com bypass de regra de autorização | F02–F03 | Coordenação singleton, teste de concorrência, representabilidade, auditoria |
| Deadlock ou concessão parcial por ordem de locks | F02–F06 | `07 §11.1`, testes concorrentes e inspeção SQL |
| Divergência HTTP, cookie, claims, erros e paginação | F04–F08 | `08` como fonte literal; contrato automatizado |
| Replay de refresh ou falha na janela técnica | F06 | Planos CONC-01, política de reuse, testes com clock controlado |
| Confusão entre token de serviço e humano | F07 | Claims e erros próprios de `08 §23`; validação cruzada negativa |
| Controles de borda adiados ou desativados | F01, F04–F08 | Segurança mínima antecipada; F08 apenas consolidação |
| Vazamento de dados por logs, auditoria ou export | F01, F09 | Catálogo fechado `12`, SEG-06 nos cinco sinks |
| Restore cria permissões, sessões ou chaves inconsistentes | F10 | Readiness HTTP 503, matriz OPS-05 e reconciliação |
| CI verde sem atingir metas normativas | F11 | QG/CONC/SEG/CARGA/OPS completos, evidências por commit |
| Paralelismo de agentes sobre mesmas tabelas e contratos | Todas | Dono exclusivo por superfície crítica, revisão de integração |
| Planejamento excessivamente rígido sem validação real | Todas | Marcos por evidência, sem data artificial; revisão de risco após gates |

## 15. Premissas operacionais a confirmar — sem bloquear a elaboração

Estas lacunas **não** são autorização para preencher silenciosamente; são decisões de execução/provisionamento futuras e deverão ser aprovadas **antes da atividade afetada**:

| ID de planejamento | Questão | Valor nesta versão | Gate de resolução |
|---|---|---|---|
| IAS-15-A-01 | Hospedagem do repositório, proteção de branch e plataforma de PR | [A] não selecionadas | Antes de F00 |
| IAS-15-A-02 | Plataforma e runners de CI/CD, versionamento de ferramentas | [A] não selecionados | Antes de F00/F01 |
| IAS-15-A-03 | Responsáveis/segregação mínima de revisão, quem aprova merge | [A] ainda não nomeados | Antes do primeiro PR |
| IAS-15-A-04 | Hosts, namespaces/isolamento, gestão de segredos e certificados | [A] devem cumprir `11`, sem fornecedor presumido | Antes de provisionar |
| IAS-15-A-05 | Agenda real, disponibilidade de colaboradores, capacidade e estimativas | [A] não aferidas; nenhuma data de release fixada | Antes de cronograma vinculante |
| IAS-15-A-06 | Uso autorizado de agentes de IA e delegação por tarefa | [A] humano definirá; plano neutro por padrão | Antes de delegar execução |
| IAS-15-A-07 | Política operacional de retenção de evidências e backup de CI | [A] ajustar ao `12`, `13` e contexto de implantação | Antes de arquivar evidência real |
| IAS-15-A-08 | Ambiente definitivo de carga e DR equivalente ao de `13 §2` | [A] provedor não escolhido; requisitos normativos já fixados | Antes dos ensaios F11 |
| IAS-15-A-09 | Cronograma de promoção e operação produtiva por aplicação | [A] requer decisão humana e estratégia de rollout de `11` | Antes de release |

Estas perguntas devem ser tratadas sem reabrir decisões de produto já aprovadas; se alguma escolha operacional exigir mudança de arquitetura, ela muda de classe e aciona a governança do §11.

## 16. Critérios documentais de aceite cumpridos para homologação

A aprovação deste documento (Gate D15-APV) foi formalizada após revisão técnica independente e conferência regressiva que confirmaram:

1. Presença e rastreabilidade de todos os itens F00–F11 do documento 14, sem exclusões ou duplicações.
2. Sequência coerente com `14 §18`, inclusive paralelismo condicional F07 e dependência F08 das duas trilhas.
3. Preservação de `00`–`13`, com remissões exatas para rotas, schema, locks, estados, auditoria, sessões e ensaios.
4. Nenhuma alteração canônica silenciosa ou funcionalidade futura promovida à V1.
5. PRs/testes/migrations/rollback e requisitos de evidência definidos para cada tarefa, com fronteira de aprovação explícita.
6. Distinção entre normas aprovadas, convenções operacionais e decisões humanas pendentes.
7. Política formal de bloqueios, escalonamento, revisão independente e gate humano.
8. Nenhuma implementação, migration, teste, deploy ou benchmark declarado como executado.
9. Plano independente de fornecedores de agentes de IA, com supervisão humana e reprodutibilidade.
10. Revisão regressiva da coerência entre **este documento e a baseline** antes da aprovação.

## 17. Gate de continuidade deste documento

```text
14 v0.2.4: APROVADO
15 v1.0.0: APROVADO
Revisões técnicas documentais: CONCLUÍDAS
Gate D15-APV: CONCLUÍDO
Gate DEV-START: NÃO AUTORIZADO
Implementação de código: NÃO INICIADA
Migrations e deploy: NÃO EXECUTADOS
```

**Próximo passo:** O plano mestre de implementação está formalmente homologado e aprovado na versão `1.0.0` (Gate `D15-APV`). Qualquer início de execução física da fase F00 permanece estritamente bloqueado até a concessão de autorização humana **separada, expressa e posterior** (Gate `DEV-START`), conforme definido em §3.2. A aprovação documental deste plano não autoriza por si o início da codificação do produto.

---

