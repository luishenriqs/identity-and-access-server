# Identity and Access Server — IAS

## Registro da rodada de decisões — preparação de `09-seguranca-e-ameacas.md`

**Data:** 2026-09-24  
**Versão:** `0.1.3`  
**Estado:** **Aprovado** em 2026-09-24; `09-QH-001` reconfirmada expressamente na Opção A com alcance corrigido; `09-QH-002` aprovada expressamente na Opção A; gate da rodada concluído e documento liberado como base para elaboração integral de `09-seguranca-e-ameacas.md`  
**Escopo:** classificar as lacunas relevantes para a conclusão de `09-seguranca-e-ameacas.md`, resolver por derivação ou recomendação técnica os pontos que não exigem deliberação de produto/arquitetura e isolar somente as matérias que exigem decisão humana expressa  
**Próximo documento:** elaboração integral de `09-seguranca-e-ameacas.md`

---

## 1. Finalidade

Esta rodada existe para evitar dois erros opostos:

1. reabrir decisões que já estão determinadas pelas fontes superiores; e
2. preencher silenciosamente lacunas que alterem comportamento, segurança ou arquitetura.

A análise aplica a hierarquia vigente:

```text
00-decisoes-canônicas.md
→ 01-requisitos-consolidados.md
→ documento especializado pertinente
→ backlog
→ plano mestre
→ README
→ documento-base histórico
```

O documento-base continua útil para finalidade e premissas, mas não substitui decisões e requisitos posteriores.

O IAS permanece um servidor reutilizável de identidade e acesso, implantado em instância exclusiva por aplicação consumidora, independente de domínio, com estado compartilhado obrigatório no PostgreSQL, segredos externos quando aplicável, sessões persistentes, access tokens curtos, validação local pela aplicação consumidora e renovação controlada pelo IAS.

---

## 2. Fontes examinadas

Foram consideradas, segundo a precedência vigente:

- documento-base histórico `IAS-arquitetura-proposta.md`;
- `00-decisoes-canônicas.md`, v4.3.0;
- `01-requisitos-consolidados.md`, v2.3.0;
- `02-casos-de-uso-e-atores.md`, v2.1.1;
- `03-entidades-e-relacionamentos.md`, v2.1.1;
- `04-estados-e-transicoes.md`, v2.1.1;
- `05-modelo-de-autorizacao.md`, v1.2.0;
- `06-arquitetura-e-integracoes.md`, v1.1.1;
- `07-esquema-do-banco.md`, v0.2.5, aprovado definitivamente;
- `08-contratos-da-api.md`, v0.2.1, aprovado documentalmente;
- `09-seguranca-e-ameacas.md`, v0.1.1-parcial, somente parcela antecipada de rate limiting aprovada.

Nenhuma implementação, benchmark, teste criptográfico, teste de concorrência, migration ou ensaio de segurança é declarado por esta rodada.

---

## 3. Critério de classificação

Cada matéria foi classificada em uma das categorias abaixo.

| Classe | Significado | Tratamento nesta rodada |
|---|---|---|
| `DERIVÁVEL` | A resposta decorre das fontes aprovadas sem escolha material nova. | Registrar como consequência; não solicitar nova decisão humana. |
| `RECOMENDAÇÃO FORTE` | Há detalhe técnico ainda não escrito, mas a arquitetura e as restrições reduzem suficientemente o espaço de solução. | Adotar a alternativa recomendada como proposta técnica para revisão; não tratar como decisão canônica nova. |
| `DECISÃO HUMANA` | Existem alternativas compatíveis com as fontes, mas a escolha muda comportamento de segurança, contenção, contrato futuro ou política observável. | Submeter ao responsável com contexto, alternativas e recomendação. |
| `ADIADA` | A matéria pertence predominantemente a documento posterior e não bloqueia a conclusão do 09. | Preservar explicitamente o encaminhamento; não antecipar. |

Uma recomendação técnica desta rodada somente se torna parte da especificação do 09 depois da aprovação da rodada e da revisão do documento especializado. Se uma revisão demonstrar que a matéria altera decisão canônica, a sincronização de `00`/`01` deverá ocorrer antes de tratá-la como vigente.

---

## 4. Resultado executivo da triagem

Após confronto das pendências históricas com 00–08 e a parcela aprovada de 09:

```text
Questões identificadas para deliberação humana individual: 2
- 09-QH-001: Opção A reconfirmada expressamente com o alcance corrigido.
- 09-QH-002: Opção A aprovada expressamente — lista explícita de proxies confiáveis.

Demais matérias:
- determinadas por fontes anteriores; ou
- resolvíveis por recomendação técnica forte; ou
- corretamente adiadas para 10–13/15.
```

A triagem inicial identificou `09-QH-001`; a revisão técnica identificou adicionalmente `09-QH-002`. Em 2026-09-24, o responsável reconfirmou expressamente `09-QH-001` na Opção A com o alcance corrigido e aprovou expressamente `09-QH-002` na Opção A — lista explícita de proxies confiáveis. Não foram identificadas outras escolhas materiais que exijam deliberação individual antes da elaboração integral do 09. As demais propostas técnicas desta rodada foram revisadas e ficam aprovadas como base especializada para a elaboração do documento 09, nos limites aqui registrados.

Não foi identificada necessidade de reabrir:

- algoritmo de rate limiting;
- topologia de estado compartilhado;
- algoritmo de assinatura `ES256`;
- estados de `SigningKey`;
- cookie, Origin ou estrutura HTTP de CSRF;
- formato do token de serviço;
- limite de 4096 bytes do JWS;
- schema físico aprovado em 07;
- contrato HTTP aprovado em 08.

---

## 5. Classificação das matérias relevantes ao 09

### 5.1 Rate limiting e proteção distribuída

**Classificação:** `DERIVÁVEL`.

Já estão aprovados:

- PostgreSQL como estado compartilhado obrigatório;
- falha fechada quando o controle não puder ser avaliado/persistido;
- janela móvel exata por ocorrências;
- admissão conjunta em múltiplas dimensões;
- instante autoritativo obtido no PostgreSQL após locks;
- preservação de ocorrências após recusas posteriores;
- ausência de fallback autoritativo local.

**Tratamento:** o 09 integral deverá incorporar a parcela já aprovada sem reabrir sua escolha.

---

### 5.2 Chave protegida para sujeitos de abuso

**Classificação:** `RECOMENDAÇÃO FORTE`.

A parcela atual de 09 já recomenda HMAC, segredo exclusivo da instância, separação por finalidade/dimensão, versão de chave e preservação de quotas durante rotação.

**Resolução técnica proposta:**

- usar HMAC-SHA-256 para derivar `subject_digest`;
- usar chave própria para essa finalidade, nunca reutilizar chave de assinatura, pepper de senha ou segredo de serviço;
- incluir domínio/finalidade e dimensão na entrada autenticada, evitando colisões semânticas entre conta, IP, sessão e outras dimensões;
- registrar versão lógica da chave quando necessária à coexistência;
- durante rotação, preservar consulta/avaliação dos sujeitos ainda ativos sob a chave anterior até o fim de todas as janelas relevantes;
- falhar fechado se a coexistência necessária não puder ser preservada;
- nunca armazenar e-mail normalizado ou IP em claro nas tabelas de limite.

**Motivo para não exigir decisão humana isolada:** a opção já está fortemente delimitada pela parcela aprovada de 09 e pelas exigências de minimização, isolamento e rotação sem reset de quota. A seleção de SHA-256 permanece uma proposta criptográfica especializada do 09, não uma derivação necessária de 00/01.

---

### 5.3 IP efetivo, proxy confiável e spoofing

**Classificação:** `DERIVÁVEL` para a fronteira de confiança; `DECISÃO HUMANA` (`09-QH-002`) para a interpretação da cadeia configurada; `RECOMENDAÇÃO FORTE` para canonicalização e hardening.

Já está decidido em `IAS-DEC-055` que header encaminhado só é confiável quando o peer imediato pertence à fronteira de proxy explicitamente configurada. A interpretação da cadeia após essa verificação não está decidida nas fontes superiores.

**Baseline derivável e controles técnicos propostos:**

- nunca confiar em `Forwarded`, `X-Forwarded-For` ou equivalente recebido diretamente de origem externa;
- o formato de header aceito deve ser configurado explicitamente pela instância; não combinar automaticamente múltiplos formatos conflitantes;
- sem política explícita de proxy confiável, ignorar headers encaminhados e usar o endereço observado na conexão;
- em cenário que dependa de forwarding, cadeia ausente, malformada ou ambígua torna a origem não avaliável e o controle dependente deve falhar fechado;
- canonicalizar IPv4/IPv6 antes da derivação da chave; portas não integram a identidade do IP;
- tratar IPv4 representado em IPv6 de modo determinístico para não criar quotas paralelas para o mesmo endereço;
- persistir somente a chave protegida necessária ao controle, não o IP em claro.

**Operação/configuração concreta:** documento 11.  
**Ensaios de spoofing, IPv4/IPv6 e múltiplos proxies:** documento 13.

**Escolha aprovada:** `09-QH-002` adota a Opção A — lista explícita de proxies confiáveis. A regra basal sem configuração permanece válida e não é alternativa concorrente: sem política explícita de proxy confiável, headers encaminhados são ignorados e prevalece o endereço observado na conexão.

---

### 5.4 Fingerprint de idempotência

**Classificação:** `RECOMENDAÇÃO FORTE`.

`IAS-DEC-059`, 07 e 08 já definem escopo, concorrência, TTL, replay e conflito. Falta apenas a construção segura do fingerprint.

**Resolução técnica proposta:**

- usar HMAC-SHA-256 com chave exclusiva de finalidade `idempotency-fingerprint`;
- calcular o fingerprint sobre uma representação canônica e específica da operação, composta somente pelos campos semanticamente relevantes do request já validado;
- incluir identificador lógico da operação/versão de representação para impedir equivalência acidental entre operações distintas;
- não usar o corpo HTTP bruto como contrato criptográfico;
- não persistir senha, segredo, token, cookie ou body completo;
- para requests que contenham senha/segredo, a construção keyed evita transformar o fingerprint persistido em verificador offline simples do segredo;
- a rotação do material criptográfico não pode impedir a comparação correta dos registros de idempotência ainda válidos durante o TTL aprovado; versão/coexistência de chaves ou mecanismo equivalente poderá cumprir esse invariante;
- mesma `Idempotency-Key` + fingerprint diferente continua resultando no conflito já aprovado em 08.

**Motivo para não exigir decisão humana isolada:** não altera a semântica pública aprovada; apenas fornece a construção criptográfica necessária para cumprir confidencialidade e comparação segura.

**Custódia e rotação concreta da chave:** documento 11. A representação canônica e sua versão deverão ser especificadas no 09 com precisão suficiente para preservar equivalência durante todo o TTL; a validação ocorrerá em 13.

---

### 5.5 Prova CSRF vinculada à sessão

**Classificação:** `RECOMENDAÇÃO FORTE`.

00/01/08 já fixam:

- cookie `HttpOnly`, `Secure`, host-only e `SameSite=Lax`;
- topologia same-site;
- `Origin` obrigatório nos fluxos definidos;
- `X-CSRF-Token` fora do cookie;
- prova vinculada à sessão;
- bootstrap de CSRF por endpoint próprio;
- `SessionCsrfState` já possui representação física em 07.

**Resolução técnica proposta:**

- usar prova opaca gerada por CSPRNG com no mínimo 256 bits de entropia;
- armazenar somente digest/HMAC da prova em `session_csrf_states`;
- vincular a prova à `Session` e, por consequência, ao contexto da sessão, sem aceitar prova de outra sessão;
- comparação em tempo constante;
- revogação/expiração da sessão torna a prova inutilizável;
- prova CSRF não é autenticação, autorização nem substituto da validação de `Origin`.

**Fronteira pendente para 10:** definir criação/entrega inicial, manutenção ou rotação em refresh e alteração de senha, comportamento de `POST /v1/auth/csrf` ao recuperar a prova, sobreposição eventual e concorrência entre abas. Como apenas o digest fica persistido, um valor anterior não pode ser reconstruído pelo IAS; o 10 deverá especificar como entregar uma prova utilizável sem invalidar indevidamente outras abas. O 09 não fixa quando provas são substituídas. O schema 07 atualmente prevê uma linha por `Session` em `session_csrf_states`; se a política escolhida em 10 exigir múltiplos digests simultâneos, sua compatibilidade física com 07 deverá ser examinada e sincronizada formalmente antes da implementação correspondente.

---

### 5.6 Segredo e digest de `ServiceCredential`

**Classificação:** `RECOMENDAÇÃO FORTE` para a parcela criptográfica; `ADIADA` para entrega/ativação operacional.

As fontes já exigem segredo aleatório exclusivo, persistência somente do digest e substituição sem sobreposição.

**Resolução técnica proposta para 09:**

- gerar `client_secret` com CSPRNG e pelo menos 256 bits de entropia;
- representar externamente como valor opaco seguro para transporte textual;
- persistir somente HMAC-SHA-256 usando chave exclusiva da finalidade de credencial de serviço;
- comparar o digest em tempo constante;
- nunca reutilizar Argon2id por analogia automática com senha humana: o segredo de serviço é aleatório de alta entropia e não uma senha memorizável;
- não reutilizar a chave de HMAC de rate limiting ou de idempotência;
- segredo anterior substituído/desativado não volta a ser utilizável.

**Entrega única, ativação, rollback, custódia e rotação operacional:** documento 11, preservando a baseline sem sobreposição aprovada em 04.

---

### 5.7 Ciclo criptográfico de `SigningKey`

**Classificação:** `DERIVÁVEL` para comportamento; `RECOMENDAÇÃO FORTE` para hardening; `ADIADA` para operação concreta.

Já estão aprovados:

- `ES256`;
- estados `prepared`, `active`, `verification_only`, `retired`;
- chave privada fora do PostgreSQL e do repositório;
- uma chave ativa para emissão normal;
- rotação ordinária sem lacuna;
- publicação da anterior por tempo superior ao token máximo + clock skew;
- rotação ordinária no máximo a cada 90 dias;
- retirada emergencial em comprometimento;
- ausência de chave ativa segura torna emissão indisponível/readiness negativa.

**Tratamento em 09:** modelar ameaças de exposição, substituição, uso indevido de `kid`, algoritmo inesperado, material público adulterado, rollback para chave retirada e indisponibilidade de cofre. Não inventar novo ciclo de estados.

**Custódia, mecanismo concreto de segredo, procedimentos de geração/rotação e recuperação:** documento 11.

---

### 5.8 Enumeração de contas e clientes de serviço

**Classificação:** `RECOMENDAÇÃO FORTE`.

**Resolução técnica proposta:**

- respostas públicas de autenticação não distinguem conta/cliente inexistente de credencial inválida além do contrato já aprovado;
- metadados de rate limiting, logs e auditoria não revelam e-mail/IP/segredo em claro;
- caminhos internos devem minimizar diferenças evitáveis de tempo e conteúdo;
- autenticação humana de conta inexistente deve executar trabalho de verificação compatível com a política de resistência a enumeração, sem criar estado de conta inexistente;
- autenticação de serviço desconhecida ou segredo incorreto usa o mesmo `service_authentication_failed` já aprovado;
- audiência/scope inválido ou não autorizado permanece consolidado em `service_authorization_denied`, conforme 08.

Testes estatísticos/observacionais pertencem a 13.

---

### 5.9 Parsing estrito e abuso de recursos

**Classificação:** `DERIVÁVEL` + `RECOMENDAÇÃO FORTE`.

08 já fixou requests estritos, limites de body, JWT, strings, páginas e scopes (`DERIVÁVEL`). 09 deverá transformar esses limites em controles de ameaça, sem escolher novos valores arbitrariamente. As técnicas defensivas abaixo são propostas especializadas (`RECOMENDAÇÃO FORTE`), não valores normativos já aprovados.

**Resolução técnica proposta:**

- rejeitar payload acima dos limites antes de trabalho criptográfico caro quando tecnicamente possível;
- limitar leitura do corpo e parsing de JSON;
- rejeitar campos desconhecidos e estruturas inválidas conforme 08;
- não alocar proporcionalmente a valores declarados sem limite;
- limitar custo de parsing de JWT/JWKS/headers e não aceitar algoritmo fora da allowlist;
- quando saturação ou indisponibilidade impedir avaliar ou persistir com segurança um controle obrigatório, falhar fechado na operação afetada; enquanto essa incapacidade persistir, a readiness será negativa. Saturação transitória isolada não determina automaticamente readiness negativa.

Capacidade concreta, pool, alarmes e limites operacionais: 11/12.  
Carga, fuzzing e abuso: 13.

---

### 5.10 Catálogo concreto de scopes de serviço

**Classificação:** `DERIVÁVEL` — **não criar catálogo nesta rodada**.

08 deliberadamente preservou o mecanismo de token de serviço sem inventar uma operação interna concreta para exercitá-lo. Está aprovado que:

- scopes são explícitos;
- comparação é exata e case-sensitive;
- não há wildcard, hierarquia, prefix matching ou implicação;
- capacidades humanas `ias.*` não são scopes;
- operação interna protegida concreta exige caso de uso, endpoint e scope explicitamente aprovados.

**Resolução:** o 09 pode definir ameaças e regras de validação de scopes, mas não deve inventar nomes de scopes ou endpoints. O catálogo concreto nasce junto de uma integração protegida aprovada. Configuração/provisionamento de scopes declarados pertence a 11.

Isso fecha a antiga Q55 no nível necessário ao 09 sem expandir o escopo da V1.

---

### 5.11 Normalização de e-mail e equivalência Go/PostgreSQL

**Classificação:** `RECOMENDAÇÃO FORTE` para a ameaça; validação executável em 13.

A regra normativa já é trim externo + minúsculas, sem remover pontos, `+` ou aplicar regra de provedor.

**Resolução técnica proposta:**

- a normalização autoritativa da aplicação deve produzir `normalized_email` antes da persistência;
- PostgreSQL deve preservar unicidade exatamente sobre esse valor já normalizado, sem introduzir regra de collation/case-folding diferente da aplicação;
- comparação usada em login/criação e chave protegida de abuso deve partir da mesma função de normalização;
- casos Unicode e equivalência de collation devem possuir testes cruzados Go/PostgreSQL antes da migration inicial ser considerada validada.

Não alterar a normalização normativa nesta rodada. A equivalência exigida já está registrada em 07: a aprovação documental do schema não comprova a configuração física de PostgreSQL/collation. O documento 13 deverá demonstrar a equivalência antes da validação da migration inicial; somente se essa demonstração exigir alteração física haverá sincronização formal de 07 antes da implementação afetada. Não reabrir 07 preventivamente.

---

## 6. Matérias corretamente adiadas

Os itens abaixo não devem ser respondidos no 09 além de suas ameaças e requisitos de interface:

| Matéria | Destino | Motivo |
|---|---|---|
| Efeito de `Credential.disabled` humana sobre sessões existentes | 10 | Reserva expressa de 03/04/05/07/08. |
| Concorrência de refresh, reuse técnico, abas e entrega/recuperação de segredos de renovação | 10 | Semântica detalhada de sessão/token. |
| Ciclo de vida da prova CSRF, bootstrap, refresh, alteração de senha e concorrência entre abas | 10 | 09 fixa as propriedades criptográficas, mas não pressupõe substituição nem coexistência de provas. |
| Faixas configuráveis de duração e políticas temporais detalhadas | 10/11 | Sessão/token + configuração. |
| Formato final de configuração, trusted proxies, recarga e precedência | 11 | Provisionamento/configuração. |
| Produto/cofre concreto de segredos, permissões e comandos de rotação | 11 | Operação, não política abstrata de segurança. |
| Entrega/ativação/rollback de `ServiceCredential` e `SigningKey` | 11 | Procedimento operacional. |
| Recuperação operacional do último administrador | 11 | Q71 explicitamente encaminhada. |
| Backup/restore executável | 11/13 | Procedimento e evidência. |
| Catálogo/schema/retention/reconciliação de auditoria | 12 | Documento especializado próprio. |
| Métricas, traces, alertas e retenção operacional | 12 | Observabilidade. |
| Benchmark, carga, fuzzing, concorrência, testes de spoofing e segurança | 13 | Evidência executável. |
| Critérios de release/evolução/backlog/plano mestre | 14/15 | Planejamento e implementação. |

Esses adiamentos não afirmam controles ainda não definidos como se já estivessem implementados. O 09 deverá registrar o risco residual e a dependência concreta de cada comportamento transferido; o ciclo de vida CSRF não pode ser encerrado no 09 em antecipação ao 10.

---

## 7. Questões para decisão humana nesta rodada

### `09-QH-001` — Efeito da desativação de serviço sobre tokens já emitidos

#### Contexto documentado

A V1 já estabelece:

- `ServiceClient active → inactive` impede nova troca de credenciais por token;
- `ServiceCredential active → inactive` impede nova autenticação com a credencial;
- não há reativação dessas entidades na V1;
- restabelecimento da credencial ocorre por substituição sem sobreposição;
- token de serviço é JWT ES256 de cinco minutos;
- token de serviço contém `sub` do `ServiceClient`, audiência e scopes, mas não identifica a `ServiceCredential` que originou sua emissão;
- o contrato 08 não introduziu introspecção nem registro individual de access tokens;
- o próprio documento 04 deixou expressamente para 08/09 decidir o eventual efeito de desativação imediata sobre tokens de serviço já emitidos.
- 08 define `POST /v1/service/token` para emissão por credencial, mas não aprova operação concreta da V1 autenticada por token de serviço; novos endpoints internos protegidos exigirão caso de uso, endpoint e scope expressamente aprovados.

Essa matéria altera o modelo de contenção de uma credencial de máquina e não deve ser preenchida apenas por conveniência de implementação.

#### Opção A — Contenção na emissão e política para futuros endpoints IAS — **APROVADA E RECONFIRMADA COM ALCANCE CORRIGIDO**

```text
ServiceClient -> inactive
    => bloqueia novas emissões
    => caso seja aprovada uma operação do IAS autenticada por token de
       serviço, ela deverá consultar o estado corrente do ServiceClient
       e rejeitar o cliente inactive, mesmo antes do exp.

ServiceCredential -> inactive ou substituída
    => bloqueia uso do segredo para novas emissões
    => não invalida por si só tokens já emitidos; sua validade técnica
       permanece limitada a exp (máx. 5 min), sem afastar verificações
       adicionais exigidas por eventual operação IAS aprovada.

comprometimento que exija contenção imediata
    => a inativação do ServiceClient impede novas emissões e terá efeito
       imediato apenas nas futuras operações IAS submetidas a essa
       verificação; consumidores locais podem aceitar token até exp.
```

**Vantagens:**

- prepara uma política de rejeição imediata no nível do cliente para eventuais operações protegidas do próprio IAS, ainda inexistentes no catálogo concreto da V1;
- preserva JWT curto e não exige armazenar access tokens;
- não exige adicionar `credential_id`/versão de credencial ao token aprovado em 08;
- evita transformar toda rotação ordinária de segredo em revogação prematura de tokens de cinco minutos;
- mantém separação entre “credencial apta a emitir novos tokens” e “cliente apto a usar identidade de serviço”.

**Custo:** eventual endpoint de serviço do próprio IAS, após aprovação de caso de uso, endpoint e scope, não poderá autorizar apenas pela assinatura local do JWT; também verificará o estado atual do `ServiceClient` no IAS.

**Alcance real na V1 contratada:** não há atualmente endpoint do IAS autenticado por service token ao qual essa segunda verificação se aplique. `POST /v1/service/token` utiliza credencial para emitir, e a desativação já impede novas emissões. Uma API consumidora que valida localmente um token já emitido poderá aceitá-lo até `exp`; desativar o `ServiceClient` não cria revogação instantânea global do JWT.

#### Opção B — Somente expiração natural

Desativar cliente ou credencial impediria apenas novas emissões. Tokens existentes continuariam válidos até `exp`.

**Vantagem:** implementação mais simples e puramente JWT durante os cinco minutos.

**Risco:** em uma eventual operação IAS autenticada por service token, desativar o cliente não produziria rejeição imediata; o token poderia ser aceito até `exp`. Na V1 atualmente contratada, a distinção prática pós-emissão entre A e B ainda não é exercitável em endpoint IAS.

#### Opção C — Invalidar por credencial

Desativar/substituir a `ServiceCredential` invalidaria imediatamente também todos os tokens emitidos a partir dela.

**Vantagem:** contenção mais granular.

**Custos:** exigiria introduzir vínculo/versão de credencial no token ou estado equivalente para validação, reabrindo parte do contrato e aumentando acoplamento e estado de revogação sem necessidade demonstrada para uma validade máxima de cinco minutos.

#### Decisão expressa do responsável

**Opção A reconfirmada expressamente em 2026-09-24 com o alcance corrigido acima.**

O ajuste não altera retroativamente o registro histórico da aprovação; explicita que a rejeição imediata só poderá ocorrer em eventual endpoint IAS autenticado por service token, enquanto a emissão é bloqueada de imediato e validadores locais podem aceitar JWT até `exp`.

#### Natureza da decisão

**Segurança e comportamento observável.**  
A decisão pode permanecer especializada em 09 nesta etapa. Sua promoção para `00-decisoes-canônicas.md`/`01-requisitos-consolidados.md` deverá ser reavaliada se passar a governar múltiplos documentos, um endpoint autenticado por service token for aprovado ou a semântica se tornar garantia transversal da V1. Esta rodada não executa promoção automaticamente.

#### Resposta registrada do responsável

```text
09-QH-001: Opção A
```

Essa resposta registra a decisão vigente de `09-QH-001`. A decisão permanece especializada em 09 nesta etapa, não promove automaticamente a matéria para 00/01 e não constitui, por si só, aprovação do documento 09 integral.

### `09-QH-002` — Interpretação da cadeia de proxies confiáveis

#### Contexto documentado

`IAS-DEC-055` só autoriza o uso de headers encaminhados dentro da fronteira explicitamente configurada; fora dela, vale o endereço observado da conexão. A seleção do header, dos saltos confiáveis e da proteção contra spoofing foi reservada ao 09/11. Sem configuração de proxy confiável, `Forwarded`/`X-Forwarded-For` não têm autoridade e deve prevalecer o endereço observado; essa regra basal não é uma opção concorrente.

#### Opção A — Lista explícita de proxies confiáveis — **APROVADA**

Quando o peer imediato estiver na lista confiável e o formato de header aceito estiver configurado, interpretar a cadeia a partir do peer conhecido em direção à origem, avançando pelos elementos confiáveis e tomando o primeiro elemento não confiável como origem efetiva. Cadeia necessária ausente, malformada ou ambígua implica falha fechada do controle dependente.

**Consequência:** suporta múltiplos proxies confiáveis e reduz spoofing por entrada externa, desde que lista, header e topologia estejam corretamente configurados. Requer especificação dos casos limítrofes e ensaios em 13.

#### Opção B — Número fixo de saltos confiáveis — **NÃO APROVADA**

Quando o peer imediato for confiável e a topologia for rígida, selecionar a posição da cadeia conforme número de saltos expressamente configurado, rejeitando cadeias incompatíveis com a topologia exigida.

**Consequência:** configuração simples para topologia estável, porém mudanças de caminho ou cadeias inconsistentes podem atribuir IP incorreto ou exigir falha fechada. Depende de contrato operacional rigoroso em 11.

#### Decisão expressa do responsável

**Opção A aprovada expressamente em 2026-09-24 — lista explícita de proxies confiáveis.**

**Segurança e operação observável.** Quando o peer imediato pertencer à lista confiável e o formato de header aceito estiver configurado, a cadeia será interpretada a partir do peer conhecido em direção à origem, avançando pelos elementos confiáveis e adotando o primeiro elemento não confiável como origem efetiva. Cadeia necessária ausente, malformada ou ambígua implica falha fechada do controle dependente. Configuração concreta permanece em 11 e testes de spoofing/canonicalização em 13. Não há promoção automática para 00/01, pois `IAS-DEC-055` já delega essa concretização a 09/11.

#### Resposta registrada do responsável

```text
09-QH-002: Opção A
```

---

## 8. Propostas técnicas a incorporar no 09 após aprovação da rodada

Com a revisão concluída, `09-QH-001` reconfirmada, `09-QH-002` decidida e esta rodada aprovada, a primeira versão integral de 09 deverá incorporar as seguintes propostas técnicas nos limites indicados:

1. HMAC-SHA-256 com separação de finalidade para chaves protegidas de rate limiting;
2. HMAC-SHA-256 dedicado para fingerprint de idempotência sobre representação canônica validada e versionada, preservando a comparação de registros ainda válidos durante rotação da chave;
3. HMAC-SHA-256 dedicado para digest de segredo de serviço de alta entropia;
4. prova CSRF opaca de alta entropia, vinculada à sessão e persistida apenas como digest/HMAC;
5. `Origin` e CSRF como controles cumulativos, nunca alternativos;
6. ciclo de vida, bootstrap, manutenção/rotação e concorrência da prova CSRF encaminhados a 10, sem escolha prévia de substituição no 09;
7. trust explícito de proxy e falha fechada quando a origem necessária não puder ser avaliada; interpretação da cadeia por lista explícita de proxies confiáveis, conforme `09-QH-002` Opção A aprovada;
8. canonicalização determinística de IPv4/IPv6 antes da derivação do sujeito;
9. resistência a enumeração e minimização de diferenças observáveis;
10. parsing/limites como defesa contra abuso de recursos;
11. preservação integral do ciclo de `SigningKey` já aprovado;
12. ausência de catálogo concreto de scopes sem integração protegida aprovada;
13. equivalência determinística da normalização de e-mail entre Go e PostgreSQL, com validação executável em 13 antes da migration inicial ser considerada validada, e sincronização de 07 somente se uma alteração física vier a ser necessária.

Esses pontos são **decisões e propostas especializadas aprovadas como base documental para elaboração do 09**, sem constituir evidência de implementação nem validação criptográfica executada.

---

## 9. Modelo de ameaças que o 09 deverá cobrir

A elaboração integral deverá cobrir, no mínimo, sem expandir o produto:

- credential stuffing e brute force;
- enumeração de conta e de `ServiceClient`;
- bypass ou reset de rate limiting;
- spoofing de IP e proxy headers;
- abuso de cardinalidade de sujeitos;
- CSRF;
- CORS/Origin incorretos;
- XSS como risco ao access token mantido em memória, sem alegar que CSRF o resolve;
- roubo/replay de refresh token;
- roubo/replay de service token;
- exposição/rotação de `client_secret`;
- exposição de signing key;
- `alg` confusion, `kid` abusivo e JWKS adulterado/desatualizado;
- idempotency-key reuse/conflict e fingerprint manipulável;
- exposição de senha/segredo por logs, auditoria, erro, tracing ou idempotência;
- SQL injection e construção dinâmica de identificadores;
- mass assignment/campos desconhecidos;
- payload/JWT/header oversized e exaustão de recursos;
- corrida entre revogação, autorização, emissão e alterações administrativas;
- falha parcial antes/depois de commit;
- indisponibilidade do PostgreSQL, mecanismo de segredos e material de assinatura;
- restore/rollback que tente ressuscitar material revogado;
- abuso de endpoints públicos JWKS/liveness/readiness;
- configuração insegura que tente reduzir baselines obrigatórias.

A presença de uma ameaça nesta lista não cria novo endpoint, ator, estado ou funcionalidade.

No 09 integral, ameaças materiais deverão ser rastreáveis por ativo protegido, fronteira de confiança, ameaça/pré-condição e vetor, controle preventivo/detectivo, comportamento de falha, risco residual e evidência esperada em 13. Controles transversais podem agregar campos quando isso não reduzir a verificabilidade. A exposição a token de serviço localmente validado até `exp` e as decisões de lifecycle CSRF transferidas a 10 deverão constar como riscos/limites correspondentes, sem presumir mitigação já implementada.

---

## 10. Candidatos a promoção normativa

`09-QH-001`, reconfirmada com o alcance corrigido, permanece inicialmente especializada em 09. Reavaliar promoção para 00/01 quando uma operação IAS autenticada por service token for aprovada, a política passar a governar múltiplos documentos ou se tornar garantia transversal da V1. `09-QH-002`, aprovada na Opção A, permanece especializada em 09/11 sob `IAS-DEC-055`.

As recomendações técnicas das seções 5 e 8 devem permanecer inicialmente no documento especializado 09, salvo se a revisão demonstrar que alguma delas:

- altera comportamento público;
- cria nova obrigação transversal;
- modifica arquitetura;
- muda decisão canônica vigente;
- precisa governar múltiplos documentos com precedência superior ao 09.

Nesse caso, a promoção deverá ser proposta e aprovada antes da sincronização.

---

## 11. Gate desta rodada

A rodada está **fechada e aprovada**. Os critérios do gate foram satisfeitos:

- `09-QH-001` foi reconfirmada expressamente na Opção A com o alcance corrigido;
- `09-QH-002` foi aprovada expressamente na Opção A — lista explícita de proxies confiáveis;
- a classificação derivável/recomendada/adiada tiver sido revisada;
- o 09 não fixar o ciclo de vida CSRF reservado a 10;
- a continuidade do fingerprint durante rotação e TTL estiver registrada, e a equivalência Go/PostgreSQL permanecer exigência de teste em 13, sem reabertura preventiva de 07;
- nenhuma recomendação contradizer 00–08;
- revisores confirmarem que não existe decisão material adicional escondida nas propostas técnicas;
- candidatos a promoção normativa forem identificados antes de alterar 00/01;
- ficar explícito que não houve implementação nem validação executável.

**Gate liberado em 2026-09-24.** A continuidade autorizada é:

```text
rodada de decisões aprovada
→ sincronização normativa, se necessária
→ elaboração integral de 09-seguranca-e-ameacas.md
→ revisão técnica independente
→ correções
→ aprovação documental do 09
→ 10-sessoes-tokens-e-reauth.md
```

---

## 12. Declaração desta versão

Esta versão é a **versão aprovada da rodada preparatória de decisões para `09-seguranca-e-ameacas.md`**. Registra a reconfirmação expressa da Opção A para `09-QH-001` com seu alcance corrigido e a aprovação expressa da Opção A para `09-QH-002`. Classifica as demais matérias como consequência documental, decisão/proposta técnica especializada ou encaminhamento posterior. O gate da seção 11 está concluído e esta rodada fica liberada como base para a elaboração integral do documento 09.

Não autoriza:

- implementação;
- código;
- SQL ou migrations;
- alteração automática de 00/01;
- mudança de contrato 08;
- criação de scope ou endpoint de serviço não aprovado;
- declaração de segurança validada;
- avanço automático para 10.

**Estado:** **Aprovado em 2026-09-24.** `09-QH-001` reconfirmada na Opção A com alcance corrigido; `09-QH-002` aprovada na Opção A; gate concluído e elaboração integral de `09-seguranca-e-ameacas.md` liberada.
