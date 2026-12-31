# Rodada de decisões --- Documento 12

**Projeto:** Identity and Access Server --- IAS\
**Documento-alvo:** `12-observabilidade-auditoria-e-retencao.md`\
**Estado da rodada:** Concluída\
**Questões resolvidas:** 19/19\
**Finalidade:** registrar as decisões preparatórias aprovadas para a
elaboração do documento 12 e a decisão humana posterior 12-Q19, tomada após
a segunda revisão independente da v0.2.0-proposta.

------------------------------------------------------------------------

## 1. Escopo e valor deste registro

Este documento registra as decisões tomadas na rodada preparatória de
`12-observabilidade-auditoria-e-retencao.md`.

Ele **não substitui** as fontes normativas vigentes do IAS. A elaboração
do documento 12 deverá continuar respeitando a hierarquia documental do
projeto, em especial:

1.  `00-decisoes-canônicas.md`;
2.  `01-requisitos-consolidados.md`;
3.  documentos especializados aplicáveis de `02` a `11`;
4.  demais documentos conforme a hierarquia normativa vigente.

As decisões abaixo especializam pontos deliberadamente reservados ao
documento 12. Elas não autorizam, por si só:

-   alteração de arquitetura;
-   alteração de schema aprovado;
-   criação ou alteração de contratos públicos de API;
-   criação de novos estados, papéis ou capacidades;
-   introdução de infraestrutura externa;
-   implementação do IAS.

Se a elaboração do documento 12 revelar incompatibilidade com decisões
superiores ou exigir mudança de schema, API, segurança ou arquitetura já
aprovada, o ponto afetado deverá ser interrompido e submetido ao
processo formal de decisão.

------------------------------------------------------------------------

## 2. Bloco A --- Auditoria

### 12-Q01 --- Catálogo de eventos de auditoria

**Decisão aprovada:** Opção 2 --- Catálogo fechado por evento semântico.

A V1 adotará um catálogo fechado de `event_type` semânticos.

Regras:

-   categorias poderão ser utilizadas para classificação;
-   `event_type` identificará o evento concreto;
-   `result` permanecerá dimensão separada;
-   novos tipos não poderão ser criados arbitrariamente por configuração
    ou pela aplicação consumidora;
-   o catálogo exaustivo será derivado das operações já aprovadas nos
    documentos 02--11;
-   a elaboração do catálogo não poderá criar novas funcionalidades por
    inferência.

------------------------------------------------------------------------

### 12-Q02 --- Taxonomia de resultado

**Decisão aprovada:** Opção 2 --- `success | denied | failure`.

O campo `result` terá vocabulário fechado:

-   `success`: operação ou efeito concluído conforme esperado;
-   `denied`: IAS recusou deliberadamente a operação por política,
    autorização, estado, limite ou controle de segurança;
-   `failure`: operação não pôde ser concluída devido a falha técnica ou
    operacional.

Não serão introduzidos na V1, por inferência:

-   `partial`;
-   `cancelled`;
-   `unknown`.

Distinção normativa:

-   `event_type` descreve **o que ocorreu**;
-   `result` descreve **como a operação terminou**.

------------------------------------------------------------------------

### 12-Q03 --- Schema semântico dos eventos

**Decisão aprovada:** Opção 3 --- Schema-base obrigatório + contrato
específico por `event_type`.

Todo `AuditEvent` seguirá um schema-base comum. Cada `event_type` terá
contrato próprio classificando os campos contextuais como:

-   `required`;
-   `conditional`;
-   `not_applicable`.

O modelo conceitual preservado inclui:

-   `event_type` / `type`;
-   `result`;
-   `occurred_at`;
-   `request_id`;
-   `actor_reference`;
-   `target_reference`;
-   `session_reference`;
-   `technical_origin`;
-   `metadata`.

Ausências legítimas serão representadas pela semântica de
ausência/nulidade prevista no modelo aprovado. Não deverão ser criados
valores artificiais como `"unknown"`, `"system"` ou UUIDs inventados
apenas para preencher campos.

------------------------------------------------------------------------

### 12-Q04 --- `metadata` e `technical_origin`

**Decisão aprovada:** Opção 3 --- Allowlist específica por
`event_type` + limites globais.

Regras para `metadata`:

-   cada `event_type` terá allowlist própria;
-   chaves não declaradas serão proibidas;
-   somente dados necessários a identidade, acesso, segurança, auditoria
    e operação do IAS poderão ser registrados;
-   dados de domínio não poderão ser incluídos por conveniência;
-   segredos e material de credencial serão proibidos;
-   haverá limites globais explícitos de tamanho e minimização.

`technical_origin` também seguirá estrutura fechada e minimizada,
contendo apenas atributos técnicos necessários e documentados.

Os campos concretos, formatos e limites deverão ser definidos
normativamente no documento 12.

------------------------------------------------------------------------

### 12-Q05 --- Auditoria do acesso à própria auditoria

**Decisão aprovada:** Opção 3 --- Auditar cada operação lógica de acesso
à auditoria, com regra explícita de não recursão.

Regras:

-   acesso a registros de auditoria será auditado por operação lógica
    iniciada por ator;
-   não haverá um novo evento para cada linha retornada;
-   operações como consulta, exportação, purga e reconciliação deverão
    ser representadas conforme o catálogo definitivo;
-   consultas paginadas poderão permanecer correlacionadas como uma
    única operação lógica;
-   a escrita interna do evento que registra o acesso à auditoria não
    gerará recursivamente outro evento;
-   consulta operacional posterior desse evento será normalmente
    auditada;
-   a entrega de dados deverá respeitar as garantias superiores de
    preservação da evidência antes da entrega quando aplicáveis.

**Estado do bloco A:** 5/5 resolvidas.

------------------------------------------------------------------------

## 3. Bloco B --- Acesso, consulta e exportação

### 12-Q06 --- Modelo de acesso operacional

**Decisão aprovada:** Opção 3 --- Acesso operacional mediado pelo IAS,
sem criar nova API pública.

O acesso operacional a `audit_events` e `containment_evidence` será
mediado pelo IAS e sujeito a:

-   identidade operacional explicitamente autorizada;
-   menor privilégio;
-   separação de autoridade entre consulta, exportação, purga e
    reconciliação quando aplicável;
-   auditoria obrigatória;
-   proibição de bypass por acesso administrativo genérico;
-   minimização de dados;
-   ausência de nova rota HTTP pública por inferência.

O documento 12 define a fronteira de segurança e autoridade, não cria
silenciosamente novo contrato público.

Se a implementação futura exigir nova rota, nova capacidade
administrativa ou alteração de `08-contratos-da-api.md`, a mudança
deverá retornar ao processo formal de decisão.

------------------------------------------------------------------------

### 12-Q07 --- Consultas e limites operacionais

**Decisão aprovada:** Opção 3 --- Modelo fechado de filtros, com
ordenação determinística, paginação/lotes e limites explícitos de janela
e volume.

As consultas operacionais utilizarão linguagem restrita e documentada.

Filtros conceitualmente elegíveis incluem, quando aprovados no catálogo:

-   intervalo temporal;
-   `event_type`;
-   `result`;
-   `actor_reference`;
-   `target_reference`;
-   `session_reference`;
-   `request_id`;
-   outros somente quando expressamente documentados.

Regras:

-   não haverá consulta arbitrária sobre `metadata`;
-   ordenação será determinística;
-   consultas utilizarão paginação ou lotes limitados;
-   haverá tamanho máximo por página/lote;
-   haverá limites de janela temporal e custo/volume;
-   filtros e parâmetros não reconhecidos serão rejeitados;
-   SQL fornecido pelo operador não será aceito.

Os valores quantitativos concretos deverão ser definidos no documento 12
de maneira compatível com as metas aprovadas.

Esta decisão define semântica operacional e não cria novos query
parameters ou endpoints HTTP.

------------------------------------------------------------------------

### 12-Q08 --- Exportação de auditoria

**Decisão aprovada:** Opção 3 --- Exportação controlada, minimizada,
privilegiada e auditada, sem pipeline externo automático na V1.

A exportação será operação privilegiada distinta da consulta normal.

Deverá:

-   exigir autoridade específica;
-   utilizar o modelo fechado de seleção da Q07;
-   aplicar regras de minimização;
-   ser auditada;
-   respeitar o catálogo de campos permitido;
-   não reconstruir informações deliberadamente não registradas;
-   não incluir segredos, tokens, cookies, hashes proibidos ou dados de
    domínio.

A V1 não introduzirá por esta decisão:

-   SIEM automático;
-   object storage automático;
-   envio por e-mail;
-   webhook;
-   pipeline permanente de exportação;
-   fila/outbox ou infraestrutura equivalente.

O documento 12 deverá especializar formato, limites, campos exportáveis,
correlação, comportamento em falha, exportação parcial e proteção do
artefato enquanto sob responsabilidade do IAS.

**Estado do bloco B:** 3/3 resolvidas.

------------------------------------------------------------------------

## 4. Bloco C --- Retenção, purga e privacidade

### 12-Q09 --- Faixas configuráveis de retenção

**Decisão aprovada:** Opção 3 --- Faixas fechadas com piso, default e
teto.

Permanecem inalterados os defaults já aprovados:

-   auditoria de segurança: **365 dias**;
-   logs operacionais: **30 dias**;
-   métricas agregadas: **90 dias**.

Cada retenção configurável terá:

-   `minimum`;
-   `default`;
-   `maximum`.

Valores fora da faixa aprovada serão inválidos.

Os pisos e tetos concretos deverão ser derivados no documento 12
considerando finalidade, segurança, investigação, minimização,
privacidade, capacidade e períodos já aprovados. Os defaults não serão
reabertos.

------------------------------------------------------------------------

### 12-Q10 --- Retenção por categoria de dados

**Decisão aprovada:** Opção 3 --- Política por categoria semântica de
dado.

O documento 12 estabelecerá catálogo fechado de categorias semânticas de
retenção.

Cada categoria deverá documentar:

-   finalidade;
-   evento que inicia a contagem;
-   prazo/default aplicável;
-   configurabilidade;
-   piso/teto quando aplicável;
-   condição de elegibilidade para purga;
-   exceções de segurança;
-   fonte normativa.

A lista definitiva será derivada dos documentos 00--11.

Categorias conceituais poderão incluir, conforme sustentação normativa:

-   `security_audit`;
-   `operational_log`;
-   `aggregated_metric`;
-   `containment_evidence`;
-   estado de sessão encerrada;
-   evidência de refresh consumido;
-   estado de idempotência;
-   estado de proteção contra abuso.

O mesmo acontecimento poderá produzir dados sujeitos a categorias e
prazos distintos.

A eliminação de estado operacional não poderá eliminar antecipadamente
evidência de auditoria sujeita à sua própria política.

------------------------------------------------------------------------

### 12-Q11 --- Protocolo de purga

**Decisão aprovada:** Opção 3 --- Purga incremental, determinística,
auditada, concorrência-segura e retomável, com elegibilidade específica
por categoria.

A purga deverá:

1.  identificar candidatos;
2.  confirmar elegibilidade;
3.  selecionar lote limitado;
4.  revalidar invariantes e dependências;
5.  executar a remoção;
6.  registrar evidência operacional/auditoria;
7.  prosseguir de forma retomável.

Regras:

-   cada categoria terá condição explícita de elegibilidade;
-   expiração de prazo, isoladamente, não será necessariamente
    suficiente;
-   lotes serão limitados;
-   seleção será determinística;
-   operação será idempotente/retomável;
-   concorrência não poderá remover estado que deixou de ser elegível;
-   identidade operacional seguirá menor privilégio;
-   a auditoria da purga não registrará conteúdo sensível eliminado;
-   categorias permanecerão independentes;
-   falha não relaxará critérios de elegibilidade;
-   backlog de purga permanecerá observável.

Tamanho de lotes, frequência e demais limites técnicos serão
especializados sem alterar essa semântica.

------------------------------------------------------------------------

### 12-Q12 --- Pseudonimização após exclusão/anonimização

**Decisão aprovada:** Opção 3 --- Substituição determinística por
pseudônimo não reversível.

Quando a identidade original não puder permanecer, mas a correlação
histórica ainda for necessária para finalidade legítima de segurança,
deverá ser usado pseudônimo:

-   determinístico dentro da fronteira necessária de correlação;
-   não reversível a partir dos dados armazenados na auditoria;
-   isolado por instância IAS;
-   sem e-mail, nome, UUID original ou identificador diretamente
    recuperável;
-   sem dados de domínio;
-   com material criptográfico protegido fora dos registros de auditoria
    quando necessário.

A pseudonimização não poderá alterar o significado histórico do evento.

**Especialização posterior:** a Q19, tomada após a segunda revisão
independente da v0.2.0-proposta, definiu o mecanismo físico como `UPDATE`
operacional excepcional e controlado das referências identificáveis no próprio
`audit_events`. Essa decisão não reabre a semântica de Q12 e não transforma a
tabela em registro genericamente editável.

O mecanismo concreto deve preservar simultaneamente:

-   imutabilidade do significado histórico da evidência;
-   eliminação da referência identificável;
-   correlação pseudonimizada necessária à segurança;
-   append-only para operações normais do IAS;
-   schema físico vigente de 07.

A análise de compatibilidade requerida por Q19 concluiu que a especialização
cabe no schema vigente de 07, exigindo apenas sincronização normativa pontual,
sem mudança física.

**Estado do bloco C:** 5/5 resolvidas, considerando Q19 como decisão humana
posterior de especialização física.

------------------------------------------------------------------------


### 12-Q19 --- Mecanismo físico de pseudonimização

**Natureza da decisão:** decisão humana posterior à rodada preparatória
Q01--Q18, tomada após a segunda revisão independente da
`12-observabilidade-auditoria-e-retencao.md` v0.2.0-proposta.

**Contexto.** A Q12 já havia aprovado a substituição determinística por
pseudônimo não reversível, mas preservava corretamente como aberto o mecanismo
físico capaz de conciliar eliminação da referência identificável, correlação
histórica necessária e a semântica append-only de `audit_events`.

**Problema.** Era necessário escolher se a pseudonimização poderia reescrever
controladamente referências identificáveis do próprio `audit_events` ou se
exigiria representação indireta/estrutura adicional.

**Alternativas consideradas:**

1. atualização controlada das referências no próprio `audit_events`;
2. representação indireta das referências;
3. estrutura/mapeamento separado;
4. outra solução física sujeita a decisão posterior.

**Decisão aprovada:** **Opção 1 --- Atualização controlada das referências no
próprio `audit_events`.**

Após exclusão ou anonimização da identidade, quando a correlação histórica
ainda for necessária por razões de segurança/auditoria, um processo
operacional privilegiado poderá substituir referências diretamente
identificáveis existentes no `audit_events` por pseudônimos determinísticos.

**Justificativa.** A solução especializa a exceção necessária sem transformar
`AuditEvent` em registro genericamente editável e, conforme a análise de
compatibilidade com 07, cabe no schema vigente sem exigir nova tabela, coluna,
índice, constraint ou migration.

**Consequências:**

- operações normais do IAS permanecem append-only e sem `UPDATE`/`DELETE`;
- a pseudonimização passa a ser exceção operacional explícita e auditável;
- a correlação histórica necessária pode ser preservada sem conservar a
  referência diretamente identificável;
- a política de retenção continua independente da pseudonimização;
- a derivação concreta do pseudônimo deve obedecer às propriedades de
  segurança definidas no documento 12 sem armazenar segredo ou mapping
  reversível no evento.

**Restrições obrigatórias:**

1. o `UPDATE` é excepcional e exclusivo da pseudonimização exigida após
   exclusão/anonimização;
2. somente referências identificáveis aplicáveis podem ser substituídas;
3. `event_type`, `result`, `occurred_at`, `request_id`, `correlation_id`,
   `technical_origin`, `metadata` e o significado histórico do evento não são
   alterados por esse processo;
4. `actor_kind` e `target_kind` não são reescritos apenas para ocultar a
   identidade; continuam descrevendo a classe semântica histórica;
5. `actor_reference` e `target_reference` são os campos elegíveis na V1 quando
   representarem diretamente a identidade abrangida pela
   exclusão/anonimização;
6. `session_reference` não integra o escopo autorizado de pseudonimização da
   V1; qualquer tratamento futuro dessa referência exige demonstração
   documental de necessidade e preservação de sua semântica, sem ser inferido
   apenas por compatibilidade com o tipo físico `uuid`;
7. a representação textual do pseudônimo deve pertencer a namespace sintático
   reservado e inequivocamente reconhecível, definido no documento 12, sem
   tornar reversível a derivação;
8. a autoridade de pseudonimização é operacional, separada do runtime e de
   menor privilégio;
9. a própria operação é auditável;
10. o processamento é idempotente, concorrência-seguro e isolado por instância;
11. o pseudônimo é determinístico dentro da instância IAS e não permite
    recuperar a identidade original a partir da própria auditoria;
12. dados de domínio permanecem proibidos;
13. chave, salt secreto, pepper, identificador original, mapping reversível ou
    outro segredo operacional não podem ser armazenados no evento;
14. a operação não altera silenciosamente o significado histórico da
    evidência;
15. retenção, purge e pseudonimização permanecem mecanismos independentes.

**Distinção normativa:**

``` text
operações normais do IAS
→ INSERT + SELECT restrito
→ UPDATE proibido
→ DELETE proibido

manutenção operacional autorizada
→ conforme política específica

pseudonimização
→ UPDATE excepcional e controlado
→ somente sobre referências identificáveis autorizadas
→ somente para cumprir a política de exclusão/anonimização
```

**Documentos potencialmente afetados:**

- `07-esquema-do-banco.md`: sincronização normativa pontual da exceção,
  preservando o schema físico;
- `12-observabilidade-auditoria-e-retencao.md`: fechamento do contrato da
  pseudonimização, autoridade, concorrência, auditoria e interação com
  retenção/purge/exportação.

**Gate resultante:** a decisão humana de pseudonimização deixa de estar aberta.
A nova baseline afetada deve ser submetida a revisão técnica independente
final; a decisão não autoriza implementação.

------------------------------------------------------------------------

## 5. Bloco D --- Contingência e reconciliação

### 12-Q13 --- Reconciliação de `containment_evidence`

**Decisão aprovada:** Opção 3 --- Reconciliação aditiva e rastreável.

`containment_evidence` permanecerá como evidência histórica original da
contingência.

Após recuperação do caminho normal, a reconciliação poderá produzir
registros adicionais necessários ao histórico normal, mas deverá:

-   preservar a evidência original;
-   ser idempotente;
-   ser rastreável;
-   ser aditiva;
-   manter correlação explícita;
-   não reescrever `AuditEvent` existente;
-   distinguir o instante do incidente original do instante de
    reconciliação;
-   utilizar autoridade operacional apropriada;
-   ser auditada;
-   ser retomável.

A reconciliação **não repetirá a contenção de segurança original**. Ela
reconcilia evidência e histórico operacional.

A ocorrência de uma tentativa de reconciliação, por si só, não torna a
evidência original elegível para purga.

------------------------------------------------------------------------

### 12-Q14 --- Falhas, retries e retenção de `containment_evidence`

**Decisão aprovada:** Opção 3 --- Retry controlado + estado explícito +
retenção protegida.

A reconciliação terá estado durável explícito conforme o schema vigente, preservando estritamente `reconciliation_state = pending | reconciled`. A expressão “estado operacional” da rodada não autoriza novos valores, colunas ou máquina de estados. Tentativas, falhas e backoff pertencem à telemetria/protocolo operacional enquanto não houver decisão formal em contrário.

Regras:

-   retries serão idempotentes;
-   haverá espera/backoff controlado;
-   tentativas terão momento e resultado observáveis conforme o modelo
    aprovado;
-   falhas persistentes serão visíveis por sinais operacionais;
-   retry não repetirá a contenção original;
-   falha de reconciliação não poderá causar perda da evidência;
-   retomada após reinício deverá ser segura;
-   `containment_evidence` não será elegível para purga enquanto uma
    reconciliação obrigatória estiver pendente;
-   após reconciliação, seguirá a categoria semântica de retenção
    aplicável;
-   falha persistente gerará sinal operacional, não descarte automático.

Números concretos de tentativas e backoff poderão ser especializados
tecnicamente, desde que não alterem essa semântica.

**Estado do bloco D:** 2/2 resolvidas.

------------------------------------------------------------------------

## 6. Bloco E --- Observabilidade

### 12-Q15 --- Contrato de logs estruturados

**Decisão aprovada:** Opção 3 --- Envelope obrigatório + campos
contextuais fechados.

Todos os logs operacionais seguirão envelope JSON obrigatório e estável.

O documento 12 deverá definir:

-   campos obrigatórios;
-   tipos e semântica;
-   níveis de severidade aceitos;
-   campos contextuais permitidos;
-   regras de ausência;
-   limites de tamanho;
-   limites de cardinalidade;
-   conteúdos explicitamente proibidos.

Conceitualmente, o envelope poderá conter elementos como:

-   timestamp;
-   level;
-   component;
-   operation;
-   `request_id`;
-   outcome;
-   contexto técnico permitido.

Logs são sinais operacionais e **não substituem** `AuditEvent` ou
`containment_evidence`.

Não deverá haver duplicação desnecessária do conteúdo de auditoria nos
logs.

Identificadores pessoais ou de conta não deverão ser registrados por
conveniência quando `request_id`, identificadores técnicos minimizados
ou a auditoria forem suficientes para correlação.

------------------------------------------------------------------------

### 12-Q16 --- Catálogo de métricas

**Decisão aprovada:** Opção 3 --- Catálogo mínimo fechado + extensões
internas controladas.

A V1 terá catálogo normativo mínimo e fechado.

Para cada métrica obrigatória, o documento 12 deverá especificar:

-   nome;
-   tipo;
-   unidade;
-   finalidade;
-   labels permitidas;
-   labels proibidas;
-   condição de atualização;
-   restrições de cardinalidade.

O catálogo deverá cobrir as famílias já aprovadas, incluindo:

-   latência;
-   volume;
-   erros;
-   autenticação;
-   renovação;
-   rate limiting;
-   pool do PostgreSQL.

Labels de alta cardinalidade ou com exposição desnecessária não deverão
ser usadas, incluindo, salvo decisão superior específica:

-   `user_id`;
-   e-mail;
-   `session_id`;
-   `request_id`;
-   identificador de token;
-   IP individual;
-   `actor_reference`;
-   `target_reference`.

`request_id` permanece apropriado para logs e traces, não para label de
métrica.

Métricas internas adicionais poderão existir desde que:

-   respeitem as mesmas regras de segurança e cardinalidade;
-   não integrem automaticamente o contrato estável da V1;
-   não alterem as métricas normativas;
-   não introduzam dados de domínio;
-   não criem dependência funcional do IAS.

------------------------------------------------------------------------

### 12-Q17 --- Política de traces

**Decisão aprovada:** Opção 3 --- Instrumentação obrigatória das
operações essenciais + sampling controlado.

O documento 12 definirá um conjunto fechado de operações essenciais que
obrigatoriamente deverão ser instrumentáveis, derivado das operações já
aprovadas em 02--11.

O contrato de tracing deverá definir, conforme aplicável:

-   operação;
-   spans essenciais;
-   duração;
-   resultado técnico;
-   correlação permitida;
-   atributos técnicos de baixa cardinalidade.

A política poderá utilizar sampling controlado e explicitamente
configurado.

O sampling nunca poderá afetar:

-   `AuditEvent`;
-   `containment_evidence`;
-   decisões de segurança;
-   execução funcional;
-   métricas normativas.

Traces e spans não poderão conter:

-   senhas;
-   tokens completos;
-   cookies;
-   segredos;
-   hashes/digests proibidos;
-   corpos sensíveis;
-   dados de domínio;
-   identificadores pessoais desnecessários.

Tracing não será uma segunda base de auditoria.

Indisponibilidade de collector/backend de tracing não poderá impedir a
operação funcional do IAS.

**Estado do bloco E:** 3/3 resolvidas.

------------------------------------------------------------------------

## 7. Bloco F --- Sinais alertáveis

### 12-Q18 --- Sinais mínimos e condições de alerta

**Decisão aprovada:** Opção 3 --- Catálogo fechado de sinais alertáveis,
sem canal de notificação.

O documento 12 definirá um catálogo mínimo e fechado de condições que
deverão ser detectáveis pelos sinais produzidos pelo IAS.

O catálogo deverá abranger, conforme operações efetivamente aprovadas:

-   degradação de disponibilidade/readiness;
-   crescimento anormal de erros;
-   falhas ou degradação do PostgreSQL/pool;
-   falhas de autenticação e sinais de abuso;
-   acionamentos relevantes de rate limiting/bloqueio;
-   falhas de renovação;
-   indícios operacionais relacionados a replay/contenção;
-   `containment_evidence` pendente ou com reconciliação
    persistentemente falhando;
-   backlog ou falhas relevantes de purga;
-   falhas em operações críticas administrativas ou de segurança;
-   problemas relevantes de rotação, chaves ou credenciais quando
    pertencentes às operações já aprovadas.

Responsabilidade:

**IAS** - produzir sinais suficientes; - manter semântica estável; -
expor as informações necessárias à detecção.

**Infraestrutura/operador** - observar os sinais; - configurar
thresholds permitidos; - gerar alertas; - selecionar canais; -
encaminhar notificações.

O IAS não incorporará por esta decisão:

-   e-mail de alerta;
-   Slack;
-   PagerDuty;
-   webhook de alerta;
-   sistema próprio de notificações;
-   outro canal externo automático.

Algumas condições poderão ser booleanas e diretamente detectáveis.
Thresholds dependentes de carga, janela e ambiente não serão
universalmente inventados sem evidência operacional.

**Estado do bloco F:** 1/1 resolvida.

------------------------------------------------------------------------

## 8. Resumo consolidado da rodada e da decisão posterior

  Bloco       Tema                              Questões Estado
  ----------- ------------------------------- ---------- ----------------------
  A           Auditoria                         Q01--Q05 5/5 resolvidas
  B           Acesso, consulta e exportação     Q06--Q08 3/3 resolvidas
  C           Retenção, purga e privacidade     Q09--Q12 + Q19 5/5 resolvidas
  D           Contingência e reconciliação      Q13--Q14 2/2 resolvidas
  E           Observabilidade                   Q15--Q17 3/3 resolvidas
  F           Sinais alertáveis                      Q18 1/1 resolvida
  **Total**                                       **19** **19/19 resolvidas**

------------------------------------------------------------------------

## 9. Decisões preservadas e não reabertas

Esta rodada não reabre, entre outras, as seguintes decisões superiores:

-   PostgreSQL como mecanismo obrigatório de estado compartilhado da V1;
-   coordenação transacional dos efeitos internos obrigatórios;
-   `AuditEvent` como registro append-only no nível da aplicação;
-   mecanismo arquitetural de `containment_evidence`;
-   defaults de retenção de 365 dias para auditoria de segurança, 30
    dias para logs operacionais e 90 dias para métricas agregadas;
-   retenção operacional de 30 dias já aprovada para evidências de
    renovação após fechamento definitivo, conforme regras do documento
    10;
-   proibição de segredos e material de credencial em logs/auditoria;
-   fronteira entre IAS e domínio da aplicação consumidora;
-   contratos públicos já aprovados em 08;
-   schema físico já aprovado em 07;
-   ausência de canais externos avançados de alerta na V1;
-   ausência de infraestrutura alternativa inferida para substituir
    PostgreSQL na evidência crítica.

------------------------------------------------------------------------

## 10. Especializações ainda necessárias no documento 12

A conclusão da rodada não significa que todas as tabelas normativas do
documento 12 já estejam escritas.

A primeira versão completa deverá derivar dos documentos 00--11, sem
criar novos requisitos, pelo menos:

1.  catálogo exaustivo de `event_type`;
2.  matriz `required | conditional | not_applicable` por evento;
3.  allowlist de `metadata` e estrutura de `technical_origin`;
4.  catálogo de operações de acesso à auditoria;
5.  filtros e limites quantitativos de consulta;
6.  contrato operacional de exportação;
7.  pisos e tetos concretos das retenções configuráveis;
8.  catálogo completo de categorias semânticas de retenção;
9.  critérios concretos de elegibilidade e execução de purga;
10. mecanismo compatível de pseudonimização e append-only;
11. protocolo detalhado de reconciliação de `containment_evidence`;
12. parâmetros operacionais de retry/backoff compatíveis com a semântica
    aprovada;
13. envelope normativo de logs;
14. catálogo normativo de métricas;
15. conjunto de operações essenciais para tracing;
16. política concreta de sampling;
17. catálogo de sinais mínimos alertáveis;
18. critérios verificáveis e testes documentais correspondentes.

Esses itens são **derivações/especializações** das decisões aprovadas, e
não autorização para introduzir comportamento novo.

------------------------------------------------------------------------

## 11. Pontos de interrupção obrigatória

A elaboração do documento 12 deverá interromper o tópico afetado e
retornar ao processo formal de decisão se for constatada necessidade de:

-   alterar decisão canônica;
-   alterar requisito consolidado;
-   modificar schema físico aprovado em 07;
-   criar ou alterar contrato público de 08;
-   alterar estados ou transições;
-   modificar modelo de autorização;
-   alterar arquitetura de sessão/token/reauth;
-   introduzir nova infraestrutura obrigatória;
-   criar nova funcionalidade de produto;
-   relaxar regra de segurança aprovada;
-   violar semântica append-only;
-   ampliar o IAS para responsabilidades de domínio.

Nenhuma dessas mudanças poderá ser tratada como simples detalhe técnico
do documento 12.

------------------------------------------------------------------------

## 12. Gate de continuidade

**Resultado da rodada:** APROVADO PARA CONTINUIDADE DOCUMENTAL.

As 18 questões preparatórias originais foram resolvidas e a decisão humana
posterior Q19 foi incorporada. O conjunto Q01--Q19 está concluído para
continuidade documental.

Está liberada a elaboração/revisão da versão subsequente de:

`12-observabilidade-auditoria-e-retencao.md`

A liberação é exclusivamente para **elaboração e revisão documental**.

Ela **não autoriza implementação**.

Durante a elaboração, qualquer incompatibilidade com 00--11 ou
necessidade de alteração de arquitetura, segurança, schema ou contrato
deverá ser formalmente registrada e submetida à aprovação antes de
prosseguir no ponto afetado.
