# Rodada de Decisões 11 --- Provisionamento e Configuração do IAS

**Projeto:** Identity and Access Server --- IAS\
**Documento de destino:** `11-provisionamento-e-configuracao.md`\
**Data da rodada:** 2026-09-26\
**Estado:** decisões preparatórias aprovadas pelo responsável do
projeto; ciclo de revisão encerrado e documento 11 aprovado expressamente em 2026-09-27, conforme §9.\
**Natureza:** registro documental de decisões. Não autoriza
implementação, migrations, deploy, testes executáveis ou prontidão
produtiva.

------------------------------------------------------------------------

## 1. Objetivo

Registrar de forma consolidada as decisões tomadas na rodada
preparatória para `11-provisionamento-e-configuracao.md`.

A rodada especializa aspectos operacionais já reservados ao documento
11, preservando a hierarquia documental vigente:

1.  `00-decisoes-canônicas.md`;
2.  `01-requisitos-consolidados.md`;
3.  documentos especializados pertinentes `02`--`10`;
4.  backlog;
5.  plano mestre;
6.  `README.md`;
7.  documento-base histórico.

As decisões abaixo não substituem decisões canônicas anteriores. Quando
uma matéria já está determinada em fonte superior, a decisão desta
rodada deve ser interpretada como especialização compatível, e não como
nova regra concorrente.

------------------------------------------------------------------------

## 2. Premissas preservadas

A rodada não altera:

-   isolamento de uma instância IAS por aplicação consumidora;
-   independência entre IAS e domínio da aplicação;
-   PostgreSQL como estado compartilhado autoritativo da V1;
-   arquitetura de sessão persistente + access token assinado de curta
    duração;
-   validação local pela API consumidora;
-   separação das dimensões de estado da conta e credencial;
-   fronteiras de autorização estrutural e contextual;
-   linguagem Go e stack de persistência já aprovadas;
-   ausência de CLI dedicada;
-   comandos operacionais pertencentes ao mesmo artefato executável do
    IAS;
-   proibição de redução das proteções mínimas de segurança por
    configuração;
-   ausência de autorização para implementação nesta fase.

------------------------------------------------------------------------

## 3. Decisões aprovadas

### Q01 --- Fontes e precedência da configuração

**Decisão:** arquivo declarativo + variáveis de ambiente, com
precedência explícita e determinística.

Precedência conceitual:

``` text
defaults seguros do IAS
→ arquivo de configuração
→ overrides autorizados por variáveis de ambiente
```

A configuração não poderá utilizar overrides para reduzir proteções
obrigatórias ou contrariar decisões canônicas.

O documento 11 deverá definir quais propriedades admitem override e sua
representação concreta.

**Classificação:** especialização de baseline superior de configuração.

------------------------------------------------------------------------

### Q02 --- Validação da configuração

**Decisão:** validação estrita com `fail-fast`.

Antes da prontidão operacional, a configuração efetiva deverá ser
validada. Impedem a inicialização normal, conforme aplicável:

-   propriedade obrigatória ausente;
-   valor inválido;
-   combinação inconsistente;
-   schema incompatível;
-   tentativa de reduzir baseline obrigatório de segurança.

Warnings poderão existir apenas para condições genuinamente não
bloqueantes. Um warning não poderá tornar aceitável uma configuração
insegura.

**Classificação:** especialização de baseline superior.

------------------------------------------------------------------------

### Q03 --- Fornecimento de segredos

**Decisão:** modelo abstrato de fontes de segredo, com implementação
mínima na V1.

O IAS não será acoplado a produto específico de vault ou cloud provider.

A V1 poderá suportar fontes mínimas como:

``` text
environment
file
```

A configuração deverá referenciar a origem do segredo; valores
resolvidos não poderão ser expostos em configuração renderizada, logs,
erros ou respostas administrativas.

Segredo obrigatório ausente ou inválido deverá produzir falha
fechada/fail-fast conforme sua função.

**Classificação:** especialização da política já existente de segredos
externos.

------------------------------------------------------------------------

### Q04 --- Trusted proxies

**Decisão:** lista explícita de proxies e redes confiáveis.

O operador deverá declarar endereços e/ou CIDRs autorizados. Somente
conexões provenientes das fontes explicitamente confiáveis poderão
estabelecer informações encaminhadas de origem segundo as regras já
aprovadas no documento de segurança.

Configuração inválida ou ambígua deverá falhar de forma segura.

O documento 11 não deverá redefinir as semânticas de `Forwarded`,
`X-Forwarded-For` ou regras equivalentes já pertencentes ao documento
09.

**Classificação:** especialização operacional da baseline de segurança.

------------------------------------------------------------------------

### Q05 --- Bootstrap inicial --- decisão corrigida após checagem de precedência

**Decisão final:** bootstrap explícito, separado, transacional e seguro
para repetição, sem repetir efeitos já efetivados.

A formulação inicial da rodada tratava o bootstrap como execução única
com rejeição simples de repetição. A checagem posterior identificou que
a fonte canônica exige bootstrap seguro para repetição. A decisão foi
então corrigida para preservar a precedência documental.

Comportamento conceitual:

``` text
primeira execução válida
→ estabelece o estado inicial necessário

nova execução após efetivação
→ reconhece estado já efetivado
→ não cria novo administrador
→ não duplica concessões
→ não repete efeitos
→ não transforma bootstrap em mecanismo de recuperação
→ termina de forma segura e determinística
```

A primeira credencial administrativa deverá ser fornecida por mecanismo
seguro compatível com Q03 e nunca registrada ou impressa em logs.

**Classificação:** correção para conformidade com decisão canônica; não
constitui alteração do cânone.

------------------------------------------------------------------------

### Q06 --- Recuperação do último administrador

**Decisão:** procedimento operacional dedicado, offline/controlado e
distinto do bootstrap e da administração normal.

Separação conceitual:

``` text
bootstrap inicial
≠ administração normal
≠ recuperação administrativa emergencial
```

A recuperação deverá exigir, no mínimo:

-   acesso operacional privilegiado;
-   configuração/manifesto específico;
-   material secreto por mecanismo seguro quando aplicável;
-   validação das precondições;
-   operação explícita;
-   resultado auditável.

Não haverá endpoint público de recuperação administrativa.

O escopo da operação deverá ser somente o necessário para restaurar
controle administrativo legítimo da instância.

**Classificação:** componente da nova política transversal de recuperação administrativa emergencial; promovida posteriormente em `IAS-DEC-061`.

------------------------------------------------------------------------

### Q07 --- Interfaces operacionais

**Decisão:** separar administração normal por API de operações locais
executadas pelo mesmo artefato IAS.

Conceitualmente:

``` text
administração normal
→ API administrativa

provisionamento, infraestrutura e emergência
→ modos/comandos locais do executável IAS
```

Exemplos conceituais, sem fixar antecipadamente sintaxe definitiva:

``` text
ias migrate
ias bootstrap
ias recover-admin
ias rotate ...
```

Isso não cria um produto CLI dedicado.

Operações de rotação deverão ser classificadas conforme sua natureza:
administração ordinária poderá permanecer na API quando já prevista;
operações dependentes de material externo ou infraestrutura poderão
utilizar modo operacional local.

**Classificação:** especialização de decisão superior que já proíbe CLI
dedicada.

------------------------------------------------------------------------

### Q08 --- Rotação de material de assinatura

**Decisão:** ciclo explícito `prepare → activate → retire`, com rollback
seguro condicionado à fase.

Fluxo conceitual:

``` text
preparar novo material
→ disponibilizar o material necessário
→ validar coerência
→ publicar material público quando aplicável
→ ativar para emissão
→ preservar material anterior pelo período necessário
→ retirar material anterior
```

Disponibilizar uma chave não significa torná-la automaticamente ativa.

Antes da ativação deverá existir caminho seguro de rollback. Após
ativação, qualquer retorno deverá considerar tokens já emitidos e
preservar os invariantes criptográficos e de sessão vigentes.

Rotação periódica totalmente automática não integra, por inferência, a
baseline da V1.

**Classificação:** especialização operacional do lifecycle
criptográfico.

------------------------------------------------------------------------

### Q09 --- Substituição de `ServiceCredential`

**Decisão:** preparação externa + ativação explícita, sem sobreposição
de validade na V1.

Fluxo conceitual:

``` text
credencial A válida
→ preparar B de forma segura
→ entregar/configurar B no consumidor
→ ativação/cutover explícito
→ A deixa de ser válida
→ B passa a ser válida
```

Não haverá período em que A e B sejam simultaneamente válidas.

O IAS não prometerá zero downtime por meio de dupla validade, pois isso
contrariaria a baseline vigente.

O documento 11 deverá especificar comportamento diante de:

-   falha de entrega;
-   falha antes da ativação;
-   falha durante o cutover;
-   rollback permitido pela fase.

O segredo em claro seguirá Q03 e não será posteriormente recuperável do
IAS.

**Classificação:** especialização da baseline já aprovada de credencial
corrente única/sem sobreposição.

------------------------------------------------------------------------

### Q10 --- Migrations, deploy e startup

**Decisão:** migrations são etapa operacional explícita anterior ao
rollout; replicas de runtime não alteram automaticamente o schema no
startup.

Fluxo conceitual:

``` text
nova versão
→ validar configuração
→ executar migrations explicitamente
→ confirmar sucesso
→ iniciar/atualizar replicas
→ validar readiness
→ liberar tráfego
```

Cada versão do IAS deverá conhecer o intervalo de schema com o qual é
compatível.

Schema incompatível deverá impedir prontidão e recebimento de tráfego.

Migrations serão executadas por modo operacional local do mesmo artefato
IAS, preservando a stack e as regras de migration já aprovadas.

Rollback somente poderá ser declarado quando código, migration e dados
permitirem retorno seguro.

**Classificação:** especialização da baseline de migrations e
compatibilidade.

------------------------------------------------------------------------

### Q11 --- Backup e restore

**Decisão:** backup coordenado do estado persistente + proteção
independente dos segredos, com restore conservador.

Fluxo conceitual:

``` text
restaurar PostgreSQL
→ restaurar/disponibilizar segredos e materiais necessários
→ verificar consistência e compatibilidade
→ aplicar regras conservadoras de segurança
→ validar readiness
→ somente então liberar tráfego
```

Metas existentes de recuperação permanecem:

``` text
RPO ≤ 15 minutos
RTO ≤ 2 horas
```

Essas metas não são consideradas validadas até que sejam demonstradas
pelos testes e evidências previstos nos documentos posteriores.

Se não houver prova segura de preservação da revogação de sessões, o
procedimento deverá invalidá-las conservadoramente.

Credenciais ou chaves cuja condição segura não possa ser determinada não
poderão tornar-se automaticamente válidas.

Inconsistência relevante de credenciais, chaves ou material obrigatório
deverá manter readiness negativa.

**Classificação:** especialização operacional da baseline de
recuperação.

------------------------------------------------------------------------

### Q12 --- Evolução da configuração

**Decisão:** schema de configuração versionado, evolução compatível e
validação estrita.

A configuração deverá possuir versão explícita de schema.

Comportamento conceitual:

``` text
configuração conhecida e compatível
→ aceita

campo desconhecido
→ erro

campo inválido
→ erro

versão incompatível
→ erro

propriedade obsoleta ainda suportada
→ warning explícito + comportamento documentado

propriedade removida
→ rejeição após o limite de compatibilidade aprovado
```

Uma versão nova poderá aceitar configuração anterior somente quando sua
semântica permanecer inequivocamente compatível.

Uma atualização não poderá reinterpretar silenciosamente configuração
existente.

O lifecycle de depreciação deverá respeitar a política canônica de
compatibilidade e evolução.

**Classificação:** especialização de versionamento e compatibilidade.

------------------------------------------------------------------------

### Q13 --- Primeira concessão operacional sem delegador apto

**Decisão:** manifesto operacional declarativo, explícito e revisável.

Quando existir uma capacidade que nenhum administrador atual esteja apto
a delegar, a primeira concessão ocorrerá por procedimento operacional
excepcional, fora da API administrativa normal e executado pelo mesmo
artefato IAS.

O manifesto deverá identificar, conforme a operação:

-   capacidade;
-   papel ou papéis envolvidos;
-   beneficiários esperados;
-   demais elementos necessários à validação do efeito.

O manifesto não deverá conter credenciais ou segredos.

Fluxo conceitual:

``` text
carregar manifesto
→ validar schema
→ resolver capacidade, papéis e beneficiários
→ calcular efeitos
→ verificar invariantes
→ validar operação
→ efetivar de forma coordenada
→ registrar auditoria
```

Separação obrigatória:

``` text
bootstrap
≠ administração normal
≠ primeira concessão operacional
≠ recuperação emergencial
```

Novas capacidades administrativas não serão concedidas automaticamente
durante migration ou atualização.

**Classificação:** especialização de `IAS-DEC-051` e dos casos
operacionais já previstos.

------------------------------------------------------------------------

### Q14 --- Efeitos permitidos da recuperação administrativa emergencial

**Decisão:** duas modalidades conservadoras, com precondições distintas.

#### Modalidade A --- Recuperar uma conta administrativa existente

Preferencial quando uma conta existente puder voltar a prover controle
administrativo sem violar invariantes de segurança.

Credenciais comprometidas, revogadas ou inválidas não serão simplesmente
reativadas. Novo material seguro deverá ser estabelecido quando
necessário.

#### Modalidade B --- Criar nova conta administrativa de recuperação

Permitida somente quando recuperar uma conta existente não for possível
ou seguro.

A criação deverá estar sujeita a condições mais restritivas e deverá
existir apenas para restabelecer autoridade administrativa legítima
segundo o catálogo vigente.

A conta criada não constituirá categoria permanente de superusuário.

#### Regras comuns

As duas modalidades exigirão:

``` text
acesso operacional privilegiado
+ configuração/manifesto explícito
+ material secreto por mecanismo seguro
+ validação do estado atual
+ precondições específicas
+ operação mínima necessária
+ efeitos de segurança obrigatórios
+ auditoria
```

`recover-admin` não será bypass administrativo genérico e não poderá:

-   conceder arbitrariamente capacidades de aplicação;
-   alterar regras de domínio;
-   restaurar credenciais revogadas por simples reativação;
-   reutilizar segredos antigos;
-   contornar a administração ordinária quando ela estiver disponível e
    apta.

**Classificação:** especialização da recuperação operacional do último
administrador.

------------------------------------------------------------------------


### Q15 — Predicado de entrada em `recover-admin`

**Decisão:** ausência de autoridade administrativa efetivamente utilizável.

`recover-admin` é mecanismo de último recurso. Somente poderá ser considerado quando não existir caminho administrativo ordinário, legítimo e efetivamente utilizável capaz de restabelecer o controle necessário da instância.

Conceitualmente:

```text
administração ordinária legítima e utilizável existe
→ recovery proibido

nenhum caminho administrativo ordinário legítimo e utilizável existe
+ demais precondições de recovery satisfeitas
→ recovery pode prosseguir
```

A mera conveniência, dificuldade operacional ou preferência por não utilizar um caminho administrativo ordinário disponível não constitui condição suficiente.

**Classificação:** decisão de produto + segurança necessária para resolver Q71; promovida em `IAS-DEC-061`.

---

### Q16 — Recovery e `Account.disabled`

**Decisão:** recovery não executa `Account.disabled → active`.

Na modalidade de recuperação de conta existente, a conta somente poderá ser considerada quando seu `account_status` já estiver apto. Recovery não cria transição excepcional para reabilitar conta desabilitada.

Conceitualmente:

```text
conta existente + account_status apto
+ demais precondições satisfeitas
→ modalidade de recuperação da conta pode ser considerada

account_status = disabled
→ recovery não reativa a conta
```

Se não existir conta recuperável e Q15 estiver satisfeita, poderá ser considerada a modalidade de criação controlada de nova conta administrativa.

**Classificação:** decisão de produto + segurança que preserva o modelo de estados vigente; promovida em `IAS-DEC-061` sem exigir alteração de 03/04.

---

### Q17 — Efeitos obrigatórios de segurança do recovery

**Decisão:** contenção administrativa global.

Uma recuperação confirmada estabelece nova fronteira de confiança administrativa.

Conceitualmente:

```text
validar precondições
→ estabelecer nova autoridade administrativa segura
→ revogar sessões administrativas existentes
→ invalidar/substituir material administrativo anterior
  que não possa permanecer confiável
→ não reutilizar credencial comprometida/revogada/substituída
→ alterar authorization_version somente se R/E mudar
→ preservar sessões normais, salvo efeito exigido por outra regra
→ auditar obrigatoriamente
→ confirmar efeitos de forma coordenada, sem sucesso parcial
```

Na recuperação de conta existente, a credencial anterior não é simplesmente reativada: novo material seguro é estabelecido.

Na criação de nova conta administrativa, a conta recebe somente autoridade administrativa compatível com o catálogo vigente e necessária ao restabelecimento legítimo do controle; não recebe capacidades arbitrárias da aplicação e não constitui categoria permanente de superusuário.

Detalhes de locks, repetição, ordem operacional, falhas e execução permanecem no documento 11; schema/retention de auditoria no 12; evidência executável no 13.

**Classificação:** política geral de segurança necessária para resolver Q71; promovida em `IAS-DEC-061`.

## 4. Relação entre os mecanismos operacionais

A rodada consolida quatro mecanismos distintos:

``` text
bootstrap
→ estabelece o estado administrativo inicial

administração normal
→ utiliza contratos e autoridade da API administrativa

primeira concessão operacional
→ resolve excepcionalmente ausência de delegador apto

recuperação administrativa
→ restabelece controle administrativo quando a administração ordinária deixou de ser possível
```

Nenhum desses mecanismos poderá ser usado como substituto silencioso de
outro.

------------------------------------------------------------------------

## 5. Fronteiras documentais

O documento 11 deverá detalhar procedimentos, configuração e invariantes
operacionais sem absorver responsabilidades dos documentos posteriores.

### Documento 11

Deverá tratar, entre outros:

-   formato e schema da configuração;
-   precedência;
-   fontes de segredo;
-   trusted proxies no plano operacional;
-   modos/comandos operacionais;
-   bootstrap;
-   primeira concessão operacional;
-   atualização operacional;
-   recuperação administrativa;
-   migrations e rollout;
-   rotação operacional de material;
-   substituição operacional de `ServiceCredential`;
-   backup e restore;
-   compatibilidade de configuração.

### Documento 12

Permanece responsável pelo aprofundamento de:

-   catálogo e schema de eventos;
-   retenção;
-   auditoria operacional detalhada;
-   métricas;
-   traces;
-   alertas e evidências observacionais.

### Documento 13

Permanece responsável pela validação executável, incluindo:

-   migrations;
-   bootstrap e repetição segura;
-   recuperação administrativa;
-   primeira concessão operacional;
-   rotação e rollback;
-   backup e restore;
-   RPO/RTO;
-   compatibilidade;
-   falhas;
-   segurança;
-   critérios de release.

------------------------------------------------------------------------

## 6. Checagem de consistência realizada antes deste registro

Após as 12 decisões iniciais foi realizada checagem cruzada contra a
baseline documental.

A checagem identificou:

1.  necessidade de corrigir Q05 para preservar a exigência canônica de
    bootstrap seguro para repetição;
2.  ausência de decisão especializada para primeira concessão
    operacional, originando Q13;
3.  necessidade de delimitar os efeitos permitidos da recuperação do
    último administrador, originando Q14.

Após a aprovação de Q13 e Q14 e a correção de Q05, não foi identificado
outro conflito bloqueante nessa checagem interna.

Essa conclusão era **avaliação do autor da rodada**, não validação
independente. A revisão por terceiro era o próximo gate nessa etapa histórica; o encerramento posterior está registrado em §9.

------------------------------------------------------------------------

## 7. Pontos que o revisor independente deve verificar

A revisão independente deverá, sem presumir a correção desta rodada:

-   confrontar cada decisão com `00`--`10` e com o documento-base
    histórico;
-   verificar se alguma decisão contradiz fonte de maior precedência;
-   verificar se algo classificado como especialização na realidade
    altera comportamento canônico;
-   identificar decisões ainda ausentes para a elaboração segura do
    documento 11;
-   verificar se Q03 cria implicitamente mecanismo de segredos não
    autorizado;
-   verificar se Q04 preserva integralmente a semântica de origem/proxy
    do 09;
-   verificar idempotência e segurança da Q05;
-   verificar separação entre bootstrap, concessão operacional e
    recuperação;
-   verificar se Q08/Q09 preservam lifecycle e ausência de sobreposição
    vigentes;
-   verificar se Q10 é compatível com migrations e rollout N/N−1;
-   verificar se Q11 impede ressurreição insegura de sessões,
    credenciais e chaves;
-   verificar se Q12 é compatível com a política canônica de evolução;
-   verificar se Q13 cria qualquer bypass de autorização;
-   verificar se Q14 cria superusuário, bypass permanente ou caminho de
    recuperação excessivamente poderoso;
-   verificar a fronteira correta entre documentos 11, 12 e 13;
-   identificar qualquer necessidade de promoção/sincronização em `00`
    ou `01`.

------------------------------------------------------------------------


## 8. Resolução da revisão técnica independente

A revisão independente da rodada identificou um bloqueio normativo concentrado em Q06/Q14: a recuperação administrativa emergencial resolvia materialmente Q71, ainda aberta em `IAS-DEC-046`, e portanto não poderia permanecer classificada apenas como especialização do documento 11.

Foram também identificadas duas lacunas bloqueantes:

1. ausência de predicado objetivo para entrada em recovery;
2. ambiguidade sobre eventual `Account.disabled → active`.

E foi solicitado fechamento da política geral dos efeitos de segurança do recovery.

As lacunas foram resolvidas por decisão humana expressa:

- **Q15:** recovery somente quando não houver autoridade administrativa ordinária legítima e efetivamente utilizável;
- **Q16:** recovery não executa `Account.disabled → active`;
- **Q17:** recovery confirmado aplica contenção administrativa global, preservando sessões normais salvo regra vigente em contrário.

Essas decisões, combinadas com Q06/Q14, foram promovidas em:

```text
IAS-DEC-061 — Recuperação administrativa emergencial
```

e sincronizadas em:

```text
IAS-REQ-FUN-077 — Recuperar autoridade administrativa emergencialmente
```

O achado editorial sobre o nome da rodada também foi corrigido: este registro passa a se chamar `rodada-de-decisoes-11.md`.

Os demais achados importantes da revisão — concorrência/repetição do bootstrap, TOCTOU da primeira concessão, lifecycle operacional de SigningKey, falhas de cutover de ServiceCredential, migration dirty/parcial e matriz conservadora de restore — não exigem nova decisão canônica segundo o parecer; deverão ser especificados no documento 11 sob as decisões superiores já aprovadas.

A sincronização não constitui validação de implementação nem autoriza código, migrations, deploy ou testes executáveis.

## 9. Gate

**Estado vigente — 2026-09-27:** documento 11 **Aprovado**, versão `0.2.0-proposta` com identificador preservado conforme padrão de 01–10. O responsável informou a conclusão da revisão técnica independente global e concedeu aprovação humana expressa. **GATE LIBERADO** para elaboração de `12-observabilidade-auditoria-e-retencao.md`; 12 não está elaborado nem aprovado. Implementação continua não autorizada.

### Registro histórico da preparação e correção — 2026-09-26

Este registro não aprova `11-provisionamento-e-configuracao.md`. O documento
foi elaborado como `0.1.0-proposta` e corrigido como `0.2.0-proposta` em
2026-09-26, após autorização do responsável para tratar os achados da revisão.

As correções especificam o contrato de configuração/overrides de Q01/Q12
e a operação de HMAC remetida por 09 §§11.8/23.4/38. São escolhas
especializadas propostas em 11 §§3.7/4.5, sujeitas a nova revisão global;
não promovem nova decisão canônica, não aprovam 11 e não liberam 12.
A revisão anterior foi interrompida após achados materiais, sem leitura
integral de todas as fontes; sua conclusão não constitui aprovação global.

Fluxo previsto à época (concluído pela aprovação registrada acima):

``` text
rodada de decisões
→ checagem interna
→ revisão independente da rodada
→ resolução de Q71 por Q15–Q17
→ promoção em 00 e sincronização em 01
→ revisão pontual de consistência da sincronização
→ elaboração do documento 11
→ revisão técnica independente do documento 11
→ correções
→ aprovação humana expressa
```

Nenhuma implementação é autorizada por este documento.
