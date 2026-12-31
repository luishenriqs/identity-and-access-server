# Identity and Access Server — IAS

## 11 — Provisionamento e Configuração

**Status do documento:** Aprovado  
**Versão:** 0.2.0-proposta  
**Data:** 2026-09-27  
**Data de aprovação documental:** 2026-09-27  
**Escopo:** configuração por instância, fontes de segredos, trusted proxies, modos operacionais, bootstrap, primeira concessão, recuperação administrativa, migrations e rollout, operação de chaves e credenciais de serviço, backup e restore  
**Implementação:** não autorizada por este documento

**Registro da aprovação — 2026-09-27:** o responsável pelo projeto aprovou expressamente o documento 11 após revisão técnica independente global e cruzada, concluída conforme informado na autorização de fechamento. O identificador `0.2.0-proposta` é preservado para rastreabilidade, seguindo o padrão de aprovação coordenada de 01–10; o sufixo não indica o status vigente. O estado é **Aprovado**. Registros históricos de pendências abaixo descrevem etapas encerradas. A aprovação é documental, libera somente a elaboração de 12 e não autoriza implementação.

### Histórico de versões

| Versão | Data | Síntese |
|---|---|---|
| `0.2.0-proposta` (aprovação) | 2026-09-27 | Aprovação humana expressa após revisão independente global concluída, conforme autorização de fechamento; conteúdo técnico preservado, gate de elaboração de 12 liberado, implementação não autorizada. Identificador revisado mantido conforme padrão de 01–10. |
| `0.2.0-proposta` | 2026-09-26 | Correções materiais autorizadas pelo responsável após revisão: contrato documental de configuração/overrides e rotação operacional de HMAC; sincronização editorial das remissões de Q71. Exige nova revisão global; não aprova 11, não libera 12 e não autoriza implementação. |
| `0.1.0-proposta` | 2026-09-26 | Proposta inicial após rodada preparatória e promoção de Q71 em 00/01. |

---

## 1. Finalidade, autoridade e limites

Este documento especializa o provisionamento e a configuração operacional da V1 do Identity and Access Server — IAS. Ele concretiza, sem alterar seu sentido, as decisões canônicas, requisitos e invariantes aprovados nos documentos anteriores.

A hierarquia aplicável é:

1. `00-decisoes-canônicas.md`;
2. `01-requisitos-consolidados.md`;
3. documentos especializados pertinentes `02`–`10`;
4. este documento;
5. documentos posteriores em seus próprios temas;
6. documento-base histórico.

Em caso de divergência, prevalece a fonte de maior precedência. Nenhuma configuração, comando ou procedimento descrito aqui cria exceção implícita a decisão superior.

### 1.1 Fontes principais

Este documento preserva especialmente:

- `IAS-DEC-001`–`012`, quanto ao isolamento da instância e fronteira de domínio;
- `IAS-DEC-031`, quanto a `SigningKey`, JWKS e rotação;
- `IAS-DEC-038`, quanto a configuração, migrations, bootstrap, health checks e ausência de CLI dedicada;
- `IAS-DEC-042`, quanto a compatibilidade evolutiva;
- `IAS-DEC-046`, quanto ao último administrador em operações ordinárias;
- `IAS-DEC-049`–`051`, quanto a efetivação, auditoria, primeira concessão e atualização;
- `IAS-DEC-053`–`060`, quanto a estado compartilhado, fronteira transacional, persistência e contingência;
- `IAS-DEC-061`, quanto à recuperação administrativa emergencial;
- `IAS-REQ-FUN-062`, `068`, `074`, `076` e `077`;
- os estados aprovados de `ServiceCredential` e `SigningKey` em 04;
- a arquitetura e as dependências de 06;
- o schema, constraints e ordem física já aprovados em 07;
- os contratos de 08;
- as regras de segurança e trusted proxies de 09;
- as semânticas de sessões, tokens e renovação de 10;
- Q01–Q17 da rodada preparatória do documento 11.

### 1.2 Premissas preservadas

A V1 mantém:

```text
uma aplicação consumidora
→ uma instância exclusiva do IAS
→ um PostgreSQL lógico exclusivo
→ configuração, segredos, chaves e credenciais próprios
```

Não existe configuração global compartilhada entre instâncias como fonte de autoridade da V1.

O IAS continua responsável por identidade, credenciais, autenticação, sessões, autorização estrutural, segurança genérica e auditoria. A aplicação consumidora continua responsável por domínio e autorização contextual.

PostgreSQL permanece o único mecanismo obrigatório de estado compartilhado. Redis, filas, brokers e caches distribuídos não são introduzidos por este documento.

### 1.3 Fora do escopo

Este documento não:

- redefine rotas, payloads, erros ou contratos HTTP de 08;
- redefine parsing ou semântica de segurança já fixada em 09;
- cria estados, transições, papéis ou capacidades;
- altera schema físico aprovado em 07;
- define catálogo/schema final de eventos, retenção, métricas, traces ou alertas, pertencentes a 12;
- declara testes, RPO/RTO, restore, concorrência ou segurança como validados; evidência executável pertence a 13;
- autoriza código, migration, deploy ou operação produtiva.

---

## 2. Modelo operacional da instância

### 2.1 Artefato executável

A V1 utiliza o mesmo artefato executável do IAS para runtime e operações controladas. Não existe CLI dedicada separada.

Conceitualmente, o executável deve distinguir modos como:

```text
serve
migrate
bootstrap
grant-operational
recover-admin
key operation
service-credential operation
configuration validation
```

Os nomes acima são **identificadores conceituais**, não contrato definitivo de linha de comando. A sintaxe executável poderá ser escolhida na implementação desde que preserve as operações e invariantes deste documento e não crie superfície pública incompatível.

Cada execução deve possuir um único modo operacional principal. Um modo operacional não inicia implicitamente o runtime HTTP normal, salvo quando a própria operação for `serve`.

### 2.2 Princípio de privilégio

Modos operacionais privilegiados exigem acesso ao ambiente operacional da instância e não constituem API administrativa alternativa.

A disponibilidade do binário, por si só, não concede autoridade. Cada operação deve validar suas precondições específicas, configuração, material autorizado e estado corrente antes de efetivar qualquer mudança.

Não existe comando genérico equivalente a “executar como superusuário”.

### 2.3 Separação dos caminhos privilegiados

São mecanismos distintos:

| Mecanismo | Finalidade | Não pode substituir |
|---|---|---|
| Bootstrap | estabelecer o estado administrativo inicial | recovery, primeira concessão, administração normal |
| Administração normal | operar pelos contratos e capacidades aprovados | comandos operacionais privilegiados |
| Primeira concessão operacional | conceder explicitamente capacidade quando não há delegador apto | bootstrap, recovery, concessão automática |
| Atualização administrativa | preparar catálogo/autoridade para nova versão | auto-grant ao papel inicial |
| Recovery administrativo | restabelecer controle quando não há caminho administrativo ordinário utilizável | bootstrap, primeira concessão, administração paralela |

Nenhum mecanismo pode ser selecionado apenas porque é mais conveniente que o caminho correto.

---

## 3. Configuração da instância

### 3.1 Fonte e precedência

A configuração não secreta utiliza arquivo declarativo versionável, validado por schema.

A configuração efetiva segue a precedência:

```text
defaults seguros do IAS
→ arquivo declarativo
→ overrides autorizados por variáveis de ambiente
```

Um valor posterior somente substitui o anterior quando a propriedade admitir override. Overrides não podem reduzir baseline obrigatório de segurança ou contrariar decisões canônicas.

A V1 não utiliza banco de dados como fonte de autoridade da configuração estática da instância.

### 3.2 Schema de configuração

Todo arquivo declara explicitamente sua versão de schema.

O parser deve:

- aceitar apenas versões de schema suportadas pela versão do IAS;
- rejeitar versão ausente;
- rejeitar campos desconhecidos;
- rejeitar duplicidade ambígua de propriedade;
- validar tipo, domínio, faixa e combinações;
- não reinterpretar silenciosamente propriedade removida ou renomeada;
- não converter automaticamente configuração incompatível em configuração “aproximada”.

A evolução do schema segue `IAS-DEC-042`. Mudança incompatível exige política de compatibilidade e migração explícita; remoções exigem depreciação conforme a baseline.

### 3.3 Categorias de configuração

A configuração deve separar conceitualmente:

1. identidade da instância e endpoints próprios;
2. PostgreSQL e pool;
3. emissor, audiências e parâmetros de tokens;
4. sessões, cookies, CSRF e origem;
5. políticas de senha e autenticação;
6. rate limiting e controles de abuso;
7. trusted proxies;
8. referências a segredos;
9. parâmetros de chaves e JWKS;
10. cliente/credencial de serviço quando aplicável;
11. limites HTTP/operacionais;
12. health/readiness;
13. parâmetros de auditoria/observabilidade que não pertencem ao catálogo do documento 12.

O catálogo concreto de campos de configuração é definido em §3.7. Categorias conceituais não autorizam propriedades adicionais por inferência.

### 3.4 Overrides por ambiente

Overrides por variável de ambiente obedecem exclusivamente à allowlist de §3.7. A implementação não pode ampliá-la sem revisão documental do schema.

Somente as propriedades marcadas como autorizadas no catálogo admitem override. Um override não pode:

- habilitar feature fora da V1;
- remover validação;
- alterar estados ou lifecycles;
- desativar proteção mínima;
- transformar segredo em valor exposto no arquivo;
- mudar silenciosamente semântica de uma propriedade.

A configuração efetiva deve ser determinística a partir das mesmas entradas.

### 3.5 Validação e fail-fast

Antes de declarar readiness, validar:

- schema;
- propriedades obrigatórias;
- faixas;
- combinações;
- referências de segredo necessárias;
- compatibilidade de schema de banco;
- identidade da instância e recursos associados;
- configuração de proxy/origem quando necessária;
- disponibilidade do material criptográfico requerido pelo modo;
- limites mínimos de segurança.

Configuração ausente, inválida, incompatível ou insegura impede readiness e, quando necessária para iniciar com segurança, impede o startup normal.

Warnings são permitidos apenas para condições genuinamente não bloqueantes.

### 3.6 Renderização e diagnóstico

Qualquer diagnóstico ou visualização de configuração deve:

- omitir valores secretos resolvidos;
- identificar a origem lógica do valor quando seguro;
- permitir distinguir default, arquivo e override sem revelar segredo;
- não registrar senha, token, chave privada, segredo de serviço, cookie ou material equivalente;
- produzir erro suficientemente preciso para correção operacional sem vazar material sensível.

---

### 3.7 Contrato documental do arquivo e dos overrides

Esta revisão especifica **JSON UTF-8**, com objeto único na raiz, sem comentários, chaves duplicadas, valores `null`, coerção de tipos ou propriedades adicionais em qualquer nível. `schema_version` é a string exata `"1"`. A notação com pontos nas tabelas indica objetos aninhados; não permite chaves literais com pontos. Objetos opcionais ausentes recebem somente os defaults documentados. Objetos obrigatórios não são sintetizados.

O arquivo é selecionado explicitamente por `IAS_CONFIG_FILE`, caminho absoluto de arquivo local. Essa variável seleciona a fonte; não é propriedade do JSON nem override de uma política. Ausência, arquivo ilegível ou mais de uma fonte de seleção impedem execução. Não há busca implícita no diretório corrente, includes, interpolação de shell ou expansão de variáveis dentro do JSON.

#### 3.7.1 Catálogo fechado

`Obrigatório` significa sem default. `Serve` exige o campo para runtime; operações locais exigem os campos utilizados por sua finalidade, conforme §3.7.4. Toda propriedade presente é validada mesmo quando não for utilizada pelo modo selecionado. Tipos `integer` aceitam apenas representação decimal inteira sem expoente ou parte fracionária. Segundos são segundos inteiros; um dia equivale a 86400 segundos. Strings não sofrem trim ou normalização silenciosa.

| Propriedade | Tipo e obrigatoriedade/default | Validação | Override |
|---|---|---|---|
| `schema_version` | string, obrigatório | exatamente `"1"` | não |
| `instance.name` | string, obrigatório | não vazia, sem controles; rótulo operacional exclusivo no inventário, não novo ID de entidade | não |
| `instance.configuration_revision` | string, obrigatório | não vazia, sem controles; revisão imutável do conjunto arquivo/overrides/referências | não |
| `database.connection_ref` | referência de segredo, obrigatório nos modos que usam PostgreSQL | DSN completo resolvido externamente; banco exclusivo da instância; não registrar DSN | sim |
| `database.max_connections` | integer, obrigatório em serve | maior que zero; orçamento agregado de réplicas/modos deve caber no PostgreSQL provisionado | sim |
| `http.listen_address` | string, obrigatório em serve | endereço IP literal e porta de 1 a 65535; IPv6 entre colchetes | sim |
| `http.transport` | string, obrigatório em serve | enum fechado `tls` ou `trusted_proxy` | não |
| `http.max_header_bytes` | integer, default 32768 | de 32768 a 65536 inclusive; limite agregado finito de headers, conforme §16 | sim |
| `http.tls_certificate_file` | string, obrigatório somente em `tls` | caminho absoluto, certificado público válido para o endpoint; proibido em `trusted_proxy` | sim |
| `http.tls_private_key_ref` | referência de segredo, obrigatório somente em `tls` | chave correspondente ao certificado; proibido em `trusted_proxy` | sim |
| `tokens.issuer` | string, obrigatório em serve | URI HTTPS absoluta, sem userinfo, query ou fragmento; comparação exata de `iss` | não |
| `tokens.normal_audience` | string, obrigatório em serve | identificador não vazio, sem controles, da API consumidora; comparação exata | não |
| `tokens.administrative_audience` | string, obrigatório em serve | identificador não vazio, sem controles, diferente da audiência normal | não |
| `tokens.human_ttl_seconds` | integer, default 600 | de 300 a 900 inclusive, conforme 10 §3 | sim |
| `tokens.service_ttl_seconds` | integer, default 300 | de 60 a 600 inclusive, conforme 10 §3 | sim |
| `sessions.normal.idle_timeout_seconds` | integer, default 2592000 | de 86400 a 2592000 inclusive | sim |
| `sessions.normal.absolute_timeout_seconds` | integer, default 7776000 | de 604800 a 7776000 inclusive; maior que idle da categoria | sim |
| `sessions.administrative.idle_timeout_seconds` | integer, default 43200 | de 1800 a 43200 inclusive | sim |
| `sessions.administrative.absolute_timeout_seconds` | integer, default 604800 | de 3600 a 604800 inclusive; maior que idle da categoria | sim |
| `web.allowed_origins` | array de strings, obrigatório em serve | não vazio, sem duplicatas; origens HTTPS exatas, sem path/query/fragmento/userinfo, sem curinga, no mesmo site da implantação IAS | sim |
| `proxy.trusted_cidrs` | array de strings, default `[]` | redes IPv4/IPv6 válidas, sem bits de host ou duplicatas; endereço individual representado por /32 ou /128 | sim |
| `proxy.header` | string, default `none` | enum fechado `none`, `forwarded`, `x-forwarded-for`; regras cruzadas abaixo | sim |
| `password.argon2_memory_kib` | integer, default 19456 | no mínimo 19456; custo deve ser suportado pela instância e calibrado conforme 00/09/13 | não |
| `password.argon2_iterations` | integer, default 2 | no mínimo 2; sem redução para atingir latência | não |
| `password.argon2_parallelism` | integer, default 1 | no mínimo 1; calibração sem reduzir os demais pisos | não |
| `password.blocklist_file` | string, obrigatório para login/criação/substituição de senha | caminho absoluto de lista local versionada de senhas comuns/comprometidas, não vazia e legível | sim |
| `password.pepper_ref` | referência de segredo, opcional sem default | segredo exclusivo de senha, externo; ausência somente quando os verificadores existentes não dependem dele | não |
| `secrets.rate_limit_hmac_ref` | referência de segredo, obrigatório em serve | material exclusivo de proteção de sujeitos/controles de abuso | sim |
| `secrets.idempotency_hmac_ref` | referência de segredo, obrigatório em serve | material exclusivo de fingerprints de idempotência | sim |
| `secrets.idempotency_previous_hmac_refs` | array de referências de segredo, default `[]` | versões anteriores ainda necessárias para comparar registros válidos; sem duplicatas ou chave igual à corrente; §4.5 | sim |
| `secrets.service_credential_hmac_ref` | referência de segredo, obrigatório em serve | material exclusivo de digest de credencial de serviço | sim |

Uma referência de segredo é uma string em uma das formas exatas `env:NOME` ou `file:CAMINHO_ABSOLUTO`. `NOME` segue `[A-Z_][A-Z0-9_]*`; o nome é resolvido de forma exata, rejeitando colisões por case na plataforma. Caminhos de arquivo são nativos absolutos (por exemplo, `file:C:/secrets/ias/key-v2` ou `file:/run/secrets/ias/key-v2`), sem expansão, URI remota ou componente `..`. O prefixo seleciona a fonte `environment` ou `file`; o sufixo nunca é o segredo. A finalidade decorre exclusivamente da propriedade, sem permitir intercâmbio entre finalidades. Valor resolvido ausente/vazio é erro. O parser específico do material valida seu formato; não remover bytes silenciosamente para fazer material inválido parecer válido.

Para as três chaves HMAC, o valor resolvido é base64 canônico RFC 4648 de pelo menos 32 bytes aleatórios independentes gerados por CSPRNG; whitespace ou base64 não canônico são erro. A mesma chave ou a mesma referência não pode servir a duas finalidades. Esse formato é custódia operacional; digests HMAC-SHA-256 continuam integrais conforme 09, sem alterar representação persistida de 07.

Referências privadas de `SigningKey` continuam no campo `private_key_reference` já definido em 07; usam a mesma gramática `env:`/`file:` e apontam para material ES256 externo. O arquivo não contém seleção de chave ativa nem cópia de catálogo do banco. Papéis, capacidades, contas, `ServiceClient`, audiências/scopes permitidos por cliente e estados de segurança seguem a autoridade persistente e os procedimentos aprovados; não são campos de configuração estática que sobrescrevam o banco no startup.

#### 3.7.2 Allowlist e processamento determinístico

Para cada linha com `Override = sim`, existe exatamente uma variável: prefixo `IAS_CFG__`, seguido do caminho da propriedade em maiúsculas, com cada ponto convertido em `__`. Exemplo: `tokens.service_ttl_seconds` corresponde somente a `IAS_CFG__TOKENS__SERVICE_TTL_SECONDS`.

O conteúdo da variável é **um valor JSON completo do mesmo tipo**: `300` para integer, `"env:IAS_DATABASE_V2"` para referência, `["https://app.example.test"]` para array. String sem aspas JSON, vazio, `null`, tipo incorreto, objeto ou concatenação de valores são rejeitados. Arrays são substituídos integralmente; não há merge por índice. Objetos não admitem override em bloco. Variável com prefixo reservado `IAS_CFG__` sem correspondência exata na allowlist é erro, inclusive tentativa de alterar campo marcado `não`; não ignorar typo ou diferença de case. Outras variáveis do processo não são configuração IAS; referências `env:` são resolvidas separadamente.

Ordem obrigatória: selecionar arquivo → verificar sintaxe, versão, propriedades e tipos presentes → aplicar defaults de campos opcionais ausentes → aplicar overrides autorizados → validar obrigatoriedade, faixas e combinações da configuração efetiva → resolver os segredos necessários ao modo → verificar compatibilidade operacional. Override não encobre erro sintático, campo desconhecido ou tipo inválido no arquivo. Campo obrigatório pode ser suprido por override somente quando a tabela o permite.

Não existe hot reload de nenhuma propriedade do schema `1`. Alterar arquivo, override ou referência exige validação e novo startup/rollout. A revisão operacional identifica o conjunto efetivo, incluindo nomes de referências e versões externas imutáveis, sem valores secretos; não basta conservar a revisão do arquivo quando um override mudou. Nunca trocar o conteúdo de uma referência secreta em uso sob o mesmo nome como forma de contornar §4.5.

#### 3.7.3 Combinações e parâmetros não configuráveis neste schema

- `http.transport = trusted_proxy` exige fronteira de entrada isolada, terminação HTTPS no proxy autorizado e `proxy.trusted_cidrs` não vazio. Uma conexão direta não confiável não herda origem encaminhada. Em `tls`, o próprio listener usa certificado/chave válidos; ambos os modos preservam os cookies Secure e a topologia HTTPS de 08/09.
- Lista de proxies vazia exige `proxy.header = none`; lista não vazia exige exatamente `forwarded` ou `x-forwarded-for`. Parsing, conflitos e cadeia não avaliável seguem 09 §12, sem fallback para outro header.
- Os dois pares de timeout obedecem a `absolute > idle`. Aumento de configuração não estende prazo absoluto de sessão já criada; política temporal existente segue 10. Redução ou mudança de política deve preservar os limites persistidos e ser tratada explicitamente no rollout, sem reescrever sessões por inferência.
- Custos de senha não têm teto de segurança inventado aqui: o orçamento real de memória/CPU precisa comportá-los; incapacidade de executar a política segura impede prontidão. A calibração não se presume demonstrada por aceitar um integer.
- `ES256`, cookies/paths/atributos, CSRF, 4096 bytes de JWT, quotas e bloqueios de 00/09, tetos de sessões, clock skew máximo, janelas técnicas e TTL de idempotência conservam suas baselines. Não existe switch para desligá-los. Faixas ainda não aprovadas não viram overrides arbitrários; ampliar este catálogo requer revisão, respeitando a configurabilidade delegada pelas fontes superiores.
- Catálogo e retenção de auditoria/observabilidade serão especializados em 12. Sua futura configuração exigirá evolução explícita deste schema; não há objeto livre `extensions`, `security` ou `observability` que aceite propriedades desconhecidas. As obrigações já vigentes de 00/09 continuam aplicáveis mesmo sem knobs neste schema.

#### 3.7.4 Modos e exemplo mínimo de estrutura

`serve` exige todos os campos indicados para runtime. `migrate` exige identidade, revisão e conexão PostgreSQL da identidade operacional de migration, sem carregar por necessidade artificial chaves de assinatura. Bootstrap/recovery exigem também política/material de senha e os materiais usados em seus efeitos; concessão, rotação e restore exigem as dependências de seus procedimentos. Seus manifestos são entradas separadas; nenhum campo de operação pode ser injetado no schema de runtime. Validação sem execução sempre verifica o schema completo presente e declara o modo validado; validar configuração de migration não prova prontidão de serve.

Exemplo documental de `serve`, com defaults de durações e senha; referências externas precisam existir e ser válidas. Não é segredo, arquivo de deploy nem evidência executável:

```json
{
  "schema_version": "1",
  "instance": {"name": "app-exemplo", "configuration_revision": "config-2026-09-26-01"},
  "database": {"connection_ref": "env:IAS_DATABASE_V1", "max_connections": 10},
  "http": {"listen_address": "127.0.0.1:8080", "transport": "trusted_proxy"},
  "tokens": {
    "issuer": "https://ias.example.test",
    "normal_audience": "api-exemplo",
    "administrative_audience": "ias-admin-exemplo"
  },
  "web": {"allowed_origins": ["https://app.example.test"]},
  "proxy": {"trusted_cidrs": ["127.0.0.1/32"], "header": "forwarded"},
  "password": {"blocklist_file": "/etc/ias/password-blocklist-v1.txt"},
  "secrets": {
    "rate_limit_hmac_ref": "env:IAS_ABUSE_HMAC_V1",
    "idempotency_hmac_ref": "env:IAS_IDEMPOTENCY_HMAC_V1",
    "service_credential_hmac_ref": "env:IAS_SERVICE_HMAC_V1"
  }
}
```

## 4. Segredos

### 4.1 Modelo abstrato

Segredos não são persistidos no arquivo versionável. A configuração contém referência à origem.

A V1 admite, no mínimo, abstrações equivalentes a:

```text
environment
file
```

Isso não seleciona fornecedor de vault, cloud ou secret manager. Implementações futuras podem adicionar adaptadores sem alterar o consumidor lógico, desde que respeitem a governança documental.

### 4.2 Regras das fontes

Uma referência de segredo deve identificar de forma inequívoca:

- tipo de fonte;
- localização lógica necessária;
- finalidade esperada.

O valor resolvido permanece em memória apenas pelo período necessário à operação. Não deve ser ecoado em logs, mensagens de erro, configuração renderizada, auditoria ou resposta administrativa.

Para fonte `file`, o IAS deve recusar uso quando não puder ler o material de forma segura ou quando a representação não satisfizer o formato esperado. Permissões concretas do sistema operacional são requisito de implantação a ser validado em 13; este documento não presume um único sistema operacional.

### 4.3 Falha e disponibilidade

Segredo obrigatório ausente, vazio, malformado, incompatível ou inacessível resulta em falha fechada da função dependente.

Se o material for indispensável à operação segura do runtime, readiness é negativa.

Não existe fallback automático para segredo antigo, valor default inseguro ou material armazenado no PostgreSQL quando a fonte aprovada é externa.

### 4.4 Rotação

Rotação de segredo deve preservar a política própria do material. Este documento não cria regra universal de coexistência: cada tipo segue seu lifecycle aprovado.

Em particular:

- `SigningKey` admite coexistência pública para validação segundo seu lifecycle;
- `ServiceCredential` não admite dois segredos simultaneamente utilizáveis;
- chaves de HMAC de controles de segurança só podem coexistir quando a política especializada permitir e sem zerar estado protegido;
- segredo invalidado não é recuperado do IAS para rollback.

### 4.5 Rotação operacional das chaves HMAC

#### 4.5.1 Escolha e fronteira de coordenação

As três finalidades de 09 são independentes: proteção de sujeitos/abuso, fingerprint de idempotência e digest de `ServiceCredential`. Rotacionar uma não troca as outras. Pepper de senha e `SigningKey` não integram esse conjunto. SHA-256 de refresh/CSRF não ganha chave HMAC por analogia.

Este documento aprovado utiliza **cutover com escritores interrompidos e reinício coordenado**. Não depende de coluna nova, prefixo inserido em digest, tabela de versões, broker ou lock local tratado como autoridade global. Os `bytea` de 07 e a ordem global de locks permanecem inalterados. Para idempotência, versões antigas podem continuar apenas para comparação; para abuso, a troca só ocorre após expiração comprovada do estado dependente; para serviço, usa substituição explícita das credenciais.

Antes de qualquer cutover:

1. identificar instância, finalidade, referências imutáveis antiga/nova, revisão efetiva e réplicas/processos que podem escrever; registrar intenção operacional sem valores secretos;
2. gerar material novo independente, disponibilizá-lo pela fonte aprovada e validar formato e separação de finalidade; a referência antiga não é sobrescrita;
3. retirar a instância de tráfego, impedir novas execuções operacionais concorrentes e reinícios automáticos de réplicas antigas; interromper todos os escritores do conjunto, inclusive jobs e acessos diretos autorizados;
4. drenar requisições/transações em curso ou confirmar seu rollback/resultado no PostgreSQL; conexão pendente, commit ambíguo ou escritor não inventariado impede a troca;
5. obter exclusividade operacional verificável sobre o deployment e aplicar os locks persistentes de 07 às alterações de dados. Uma anotação de manutenção, arquivo local ou variável de ambiente não prova ausência de outro escritor;
6. verificar as precondições específicas abaixo usando tempo PostgreSQL e preservar a evidência/auditoria obrigatória; aplicar configuração como revisão única com rollback por fase;
7. iniciar somente réplicas com a mesma revisão e materiais correspondentes ao estado confirmado, validar dependências e apenas então liberar tráfego. Revisões mistas não são aceitas durante esse cutover.

A interrupção é um procedimento operacional externo; não cria estado de conta, emergency mode persistente, endpoint ou autoridade genérica. Se o ambiente não consegue cercar todos os escritores e impedir reinício da configuração anterior, o procedimento não prossegue. Readiness é negativa durante a manutenção; não há promessa de rotação sem indisponibilidade.

#### 4.5.2 HMAC de sujeitos e controles de abuso

Não é possível recalcular todos os `subject_digest` a partir do banco: e-mail/IP em claro não são armazenados nessas tabelas. A baseline deste documento **não migra digests por inferência e não troca a chave com quotas/bloqueios ainda vigentes**.

Depois de cercar os escritores, manter a chave antiga e aguardar o término natural do estado dependente, verificado no PostgreSQL:

- para `rate_limit_attempts`, não pode existir ocorrência pertencente a `(T − W, T]` em nenhuma dimensão; `W = 15 minutos` para login e `W = 1 minuto` para refresh/admin, conforme 07/09;
- para `login_failure_states`, nenhum bloqueio pode estar vigente e todo contador remanescente deve ser zero ou elegível ao reset pelo predicado ordinário de término seguro de sua janela. `blocked_until IS NULL` isoladamente não prova contador expirado;
- qualquer ocorrência futura, relógio incoerente, janela cuja expiração não seja demonstrável ou transação não resolvida mantém o cutover proibido. Não criar prazo de expiração adicional para forçar a rotação.

Só depois dessa comprovação a nova referência pode substituir a antiga. Expirar por tempo não é apagar antecipadamente estado; a retenção física continua pertencendo a 12. Linhas históricas permanecem inelegíveis para decisões atuais pelo predicado temporal, sem exigir exclusão para liberar a troca. A configuração antiga e o material devem continuar recuperáveis de forma protegida enquanto forem necessários à reconciliação de backups; isso não os torna aceitos pelo runtime novo.

Antes de liberar tráfego, repetir a prova temporal e verificar que não ocorreu escrita depois do cercamento. Após a primeira admissão com a chave nova, rollback para a antiga é proibido enquanto houver estado protegido sob a nova. Outra troca exige o mesmo procedimento. Se a chave anterior perdeu confiança, não retomar serviço com ela para evitar indisponibilidade; manter falha fechada até cumprir as condições de transição. Caso os dados não permitam provar término seguro de um contador, será necessária revisão explícita de procedimento/representação para migração conservadora; não há autorização implícita para zerá-lo.

#### 4.5.3 HMAC de fingerprints de idempotência

O TTL de registros válidos não pode ser encurtado pela rotação. Para não exigir que toda rotação aguarde o TTL padrão de 24 horas, o schema de configuração contém a chave corrente e uma lista explícita de referências anteriores ainda confiáveis, todas exclusivas dessa finalidade.

No cutover, a antiga corrente passa para `idempotency_previous_hmac_refs`, preservando também as anteriores ainda necessárias; a nova torna-se `idempotency_hmac_ref`. Todas precisam estar disponíveis antes da prontidão. Nenhuma linha ganha coluna de versão e nenhum fingerprint persistido é regravado a partir de digest: sem payload original não se recalcula HMAC.

Para request novo, criar fingerprint somente com a corrente. Para registro existente ainda válido, sob a coordenação e autoridade atuais de 07/08:

1. validar/canonicalizar o request conforme 09, preservando a versão de representação aplicável;
2. calcular os candidatos com a corrente e cada referência anterior configurada;
3. comparar os candidatos integrais em tempo constante apropriado, sem revelar qual chave coincidiu e sem retorno antecipado que exponha sua posição;
4. correspondência permite apenas a semântica já aprovada de replay/resultado irrecuperável, nunca nova autorização ou reemissão de segredo;
5. ausência de correspondência significa conflito somente quando o inventário de chaves cobre comprovadamente todos os registros ainda válidos. Material ausente, comprometido ou inventário ambíguo causa falha fechada, não falso conflito nem equivalência presumida.

O procedimento conserva as referências anteriores até que não exista registro válido que possa depender delas. Como 07 não identifica a chave por linha, usar limite conservador: com escritores antigos drenados, obter no PostgreSQL o maior `expires_at` de todos os registros confirmados antes do cutover e registrar esse limite no controle operacional da revisão, sem copiar fingerprints/payloads. Nenhum escritor posterior pode usar as chaves anteriores para registros novos. Retirada somente após esse limite, com relógio confiável e prova de ausência de escritor antigo, repetida sob manutenção; na dúvida, conservar o material confiável ou manter falha fechada.

Retirar uma chave não remove os registros nem altera retenção de 12. Restore ou rollback invalida uma inferência baseada somente no prazo registrado se trouxer outro conjunto de registros; exige reconciliar os `expires_at` e o inventário novamente. Se chave antiga foi comprometida/perdida, registros ainda válidos que possam depender dela não são apagados ou tratados como novos: o caminho idempotente permanece fechado até expiração comprovada ou recuperação segura do material confiável. Essa contenção pode prejudicar disponibilidade; não é declarada compatível com RTO/SLO sem evidência em 13.

#### 4.5.4 HMAC de `ServiceCredential`

Trocar a chave HMAC não é a mesma operação que trocar um `client_secret`. Não é possível converter o digest antigo em um digest novo sem o segredo; não introduzir armazenamento recuperável de `client_secret` para esse fim.

Sob manutenção de §4.5.1, inventariar todas as credenciais correntes. Para cada cliente ativo cuja credencial esteja ativa, preparar/entregar um **novo** segredo independente conforme §11, calculando seu digest com a nova chave HMAC. A preparação não habilita o segredo novo.

Efetivar o lote sob locks dos clientes/credenciais na ordem de 07, em uma única transação PostgreSQL com auditoria obrigatória: substituir cada credencial ativa afetada segundo §11/07; para credenciais já inativas ou clientes inativos, encerrar a condição corrente e descartar o digest antigo, preservando a inatividade, sem criar credencial utilizável. O procedimento exige autorização operacional explícita para esse conjunto e não reativa clientes ou credenciais. Cliente ativo que já estava sem credencial utilizável continua não pronto; seu restabelecimento exige substituição explícita posterior.

O lote remove todos os digests correntes dependentes da chave antiga antes de ativar a revisão nova. Falta de entrega, lote incompleto ou impossibilidade de confirmar todos os efeitos impede commit. A alteração externa de configuração não é transação distribuída: após commit, manter tráfego cercado até a revisão nova estar instalada em todas as réplicas. Após cutover, nenhuma autenticação tenta a chave HMAC antiga como fallback.

Falha antes do commit conserva o estado anterior e permite cancelar a operação se o material antigo ainda for confiável. Commit confirmado não permite restaurar segredo antigo nem os digests anteriores; falha de distribuição da configuração exige concluir a revisão nova. Se houver perda dos novos segredos, executar outra substituição segura. Commit ambíguo exige verificar IDs, condição corrente e resultado durável antes de qualquer repetição; nunca confirmar sucesso por inferência.

#### 4.5.5 Falhas, restore e evidência

O controle operacional contém instância, revisão, finalidade, referências/versões externas, inventário de escritores, fase confirmada e condições de retomada, sem segredos ou digests sensíveis. Ele apoia a reconciliação; não substitui a autoridade dos dados do PostgreSQL nem concede autorização de domínio.

Restore precisa reconciliar também as chaves de abuso, fingerprints válidos e digests de serviço com o snapshot. Não liberar tráfego somente porque uma chave nova está acessível: ela pode não corresponder aos dados restaurados. A incerteza mantém as funções dependentes fechadas e readiness negativa, conforme §14. Retorno a material comprometido é proibido em qualquer fase.

12 detalhará eventos, acesso e retenção dessa evidência. 13 deverá demonstrar ausência de escritores concorrentes, falha entre commit e instalação de configuração, bloqueio/quota ainda vigente, fingerprint válido sob chave anterior, retirada prematura, perda/comprometimento de chave e restore com versões divergentes. Esta especificação não declara esses cenários testados nem as metas de disponibilidade/recuperação atingidas.

---

## 5. Trusted proxies e origem efetiva

### 5.1 Configuração

A instância declara explicitamente:

- proxies/endpoints ou CIDRs confiáveis;
- formato de header encaminhado aceito quando aplicável.

Sem política explícita de proxy confiável:

```text
ignorar Forwarded / X-Forwarded-For / equivalente
usar endereço observado da conexão
```

### 5.2 Semântica preservada

Este documento não redefine 09.

Quando o peer imediato é confiável e o formato aceito está configurado, a cadeia é interpretada do peer conhecido em direção à origem, avançando pelos elementos confiáveis e usando o primeiro elemento não confiável como origem efetiva.

Não combinar automaticamente formatos conflitantes.

Headers encaminhados recebidos diretamente de origem não confiável não possuem autoridade.

Cadeia ausente, malformada ou ambígua torna a origem não avaliável; quando o controle depende dela, aplicar falha fechada.

### 5.3 Atualização

Mudança de trusted proxies é mudança sensível de configuração.

Uma nova configuração deve ser completamente validada antes de substituir a anterior. Réplicas não devem operar indefinidamente com políticas divergentes de confiança durante um rollout.

A estratégia concreta de distribuição da configuração deve impedir que a instância seja declarada pronta quando sua política de origem não corresponde à configuração destinada àquela versão/implantação.

---

## 6. Health, liveness e readiness

### 6.1 Liveness

Liveness responde apenas se o processo está vivo e capaz de executar seu ciclo básico. Não deve exigir que todas as dependências externas estejam saudáveis.

### 6.2 Readiness

Readiness representa aptidão para receber o tráfego correspondente.

Runtime não está pronto quando, entre outras condições aplicáveis:

- configuração efetiva é inválida;
- schema PostgreSQL é incompatível;
- PostgreSQL obrigatório não pode ser usado com segurança;
- controle obrigatório de abuso não pode ser avaliado;
- material criptográfico necessário à emissão não está disponível;
- identidade/configuração da instância é inconsistente;
- restore ou migration ainda não concluiu a reconciliação obrigatória;
- uma operação de segurança deixou condição cujo estado seguro não pode ser comprovado.

Readiness negativa não autoriza modo degradado que elimine controles obrigatórios.

### 6.3 Escopo

A rota e o contrato HTTP são os definidos em 08. Métricas e alertas sobre health pertencem a 12. Ensaios de comportamento pertencem a 13.

---

## 7. Bootstrap inicial

### 7.1 Finalidade

Bootstrap estabelece o estado administrativo inicial de uma instância ainda não inicializada.

Ele é:

- explícito;
- separado do runtime normal;
- transacional para seus efeitos internos obrigatórios;
- seguro para repetição;
- auditável;
- incapaz de funcionar como recovery posterior.

### 7.2 Entradas

O bootstrap recebe configuração explícita e revisável que identifica, no mínimo, o necessário para:

- reconhecer a instância;
- criar a primeira conta administrativa;
- estabelecer os vínculos administrativos iniciais aprovados;
- obter a credencial inicial por fonte segura;
- validar o catálogo vigente.

A senha/segredo inicial não integra logs nem saída de sucesso.

### 7.3 Primeira execução

Antes da efetivação:

1. validar configuração e schema;
2. validar que a instância ainda não possui o estado administrativo inicial já efetivado;
3. validar catálogo e representação dos tokens;
4. preparar material necessário fora da transação quando permitido;
5. abrir a fronteira transacional aplicável;
6. revalidar o estado autoritativo;
7. criar os efeitos iniciais exatamente uma vez;
8. preservar auditoria obrigatória no mesmo sucesso;
9. confirmar somente após todos os efeitos internos obrigatórios.

Falha antes do commit não autoriza declarar bootstrap concluído.

### 7.4 Repetição segura

Nova execução após bootstrap confirmado deve:

- reconhecer o estado já efetivado;
- não criar segunda conta inicial;
- não duplicar papel, vínculo ou capacidade;
- não substituir credencial;
- não renovar segredo;
- não alterar autorização;
- não repetir efeitos auditáveis como se fossem nova inicialização;
- terminar de forma determinística e segura.

A resposta operacional pode indicar “já inicializado” sem revelar material sensível.

### 7.5 Concorrência e estado parcial

Execuções concorrentes devem ser coordenadas pelo estado autoritativo da instância, não por lock apenas local ao processo.

No máximo uma execução pode efetivar a inicialização. A perdedora deve observar o resultado confirmado e seguir a semântica de repetição segura.

Se existir estado incompatível que não possa ser reconhecido inequivocamente como “não inicializado” ou “bootstrap concluído”, o procedimento falha fechado. Não completar ou apagar estado ambíguo por inferência.

Bootstrap não corrige perda posterior de autoridade. Essa função pertence exclusivamente ao recovery de §13.

---

## 8. Primeira concessão operacional

### 8.1 Finalidade

Quando uma capacidade existe mas não há administrador apto a delegá-la, a primeira concessão exige procedimento operacional explícito conforme `IAS-DEC-051` e `IAS-REQ-FUN-068`.

O procedimento também se aplica à ausência posterior de delegador apto para aquela concessão, sem transformar-se em administração paralela.

### 8.2 Manifesto

A operação utiliza manifesto declarativo, explícito e revisável.

O manifesto identifica:

- versão/formato;
- instância alvo;
- capacidade ou conjunto estritamente necessário;
- papéis que receberão os vínculos;
- todos os beneficiários humanos afetados;
- intenção/motivo operacional;
- identificador de operação quando necessário à repetição segura.

O manifesto não contém senha, chave privada, segredo de serviço, refresh token ou outro segredo.

### 8.3 Validação

Antes da efetivação:

- validar schema do manifesto;
- validar que a capacidade e os papéis pertencem à instância;
- validar beneficiários;
- validar estados atuais;
- validar que realmente não existe delegador apto para realizar a concessão pelo caminho ordinário aplicável;
- validar limites de representação de token;
- validar invariantes de autorização;
- validar que a operação não cria capacidade, papel ou beneficiário implícito.

Se a administração ordinária puder realizar legitimamente a operação, usar o caminho ordinário.

### 8.4 TOCTOU e atomicidade

A validação preliminar não autoriza o commit.

Imediatamente antes de efetivar, sob a coordenação persistente aplicável, revalidar:

- ausência do delegador apto que justificou o caminho;
- estado de papéis/capacidades/beneficiários;
- autoridade e catálogo;
- representação;
- demais invariantes afetados.

Mudança concorrente que invalide qualquer precondição cancela a concessão.

Todos os efeitos internos obrigatórios da concessão, versões, revogações quando aplicáveis, idempotência e auditoria devem obedecer à fronteira transacional aprovada. Não existe sucesso parcial por beneficiário.

### 8.5 Repetição

Repetição do mesmo manifesto não pode duplicar vínculos ou produzir efeitos adicionais indevidos.

Manifesto diferente não herda autorização de uma execução anterior.

A operação não cria autorização permanente para futuras concessões.

---

## 9. Atualização do catálogo administrativo

Nova versão do IAS pode introduzir nova capacidade administrativa somente conforme a governança superior.

Antes de liberar tráfego atualizado:

1. migrations compatíveis necessárias devem estar concluídas;
2. o catálogo da versão deve estar representável;
3. a nova capacidade deve ser atribuída explicitamente;
4. deve existir conta apta com o catálogo administrativo completo vigente;
5. nenhuma capacidade nova é concedida automaticamente ao papel inicial;
6. readiness da versão atualizada só pode ser positiva quando suas precondições forem satisfeitas.

Se não existir delegador apto para a primeira atribuição necessária, aplica-se §8, não bootstrap e não recovery.

---

## 10. `SigningKey` e JWKS

### 10.1 Lifecycle preservado

Este documento utiliza exclusivamente os estados aprovados:

```text
prepared
active
verification_only
retired
```

Não cria estado intermediário persistente adicional.

A chave privada permanece externa ao PostgreSQL e ao repositório. PostgreSQL contém somente metadados/material público conforme 07.

### 10.2 Preparação

Preparar nova chave:

1. gerar par `ES256` sob custódia de segredos;
2. registrar metadados necessários de forma coordenada;
3. manter a chave em `prepared`;
4. verificar que o material privado pode ser obtido pela instância autorizada;
5. não assinar nem publicar no JWKS enquanto `prepared`.

Falha nessa fase permite abandonar o material preparado sem alterar a chave ativa. A limpeza deve ser auditável e não retirar a chave ativa.

### 10.3 Ativação inicial

Uma instância que precisa emitir tokens só pode ficar pronta para emissão quando houver exatamente a condição de chave ativa exigida pelo lifecycle e o material privado correspondente estiver disponível.

Ativação move `prepared → active` e torna o material público publicável no JWKS.

Não confirmar ativação se réplicas destinadas ao tráfego não puderem operar coerentemente com a nova chave.

### 10.4 Rotação ordinária

Fluxo conceitual:

```text
nova chave prepared
→ validar disponibilidade
→ ativar nova chave
→ antiga active passa a verification_only
→ nova active assina emissões
→ ambas públicas conforme lifecycle
→ aguardar prazo seguro
→ antiga verification_only passa a retired
```

A rotação ordinária ocorre no máximo a cada 90 dias.

A chave anterior deve permanecer publicada por período superior à validade máxima dos tokens emitidos com ela mais o clock skew aprovado.

Consumidores seguem a política de refresh de JWKS de `IAS-DEC-031`.

### 10.5 Rollback por fase

**Antes da ativação:** remover/abandonar a candidata `prepared` é permitido sem alterar a chave ativa, desde que a limpeza não deixe metadados enganosos.

**Após a ativação:** não “desfazer” a rotação reativando arbitrariamente uma chave que já tenha alcançado `retired`. A recuperação deve respeitar as transições de 04. Enquanto a chave anterior ainda estiver em `verification_only`, ela continua apenas para verificação; não volta a assinar por conveniência.

Se a nova chave ativa não puder permanecer segura/operável, deve-se preparar e ativar material seguro conforme o lifecycle, ou aplicar retirada emergencial quando houver comprometimento.

### 10.6 Comprometimento

`active` ou `verification_only` comprometida pode ser retirada emergencialmente para `retired`, inclusive com remoção imediata do JWKS segundo a política aprovada.

Segurança prevalece sobre disponibilidade.

Se não houver chave ativa segura, emissão de tokens fica indisponível e readiness para emissão é negativa até ativação segura de outra chave.

Tokens já emitidos com chave comprometida podem deixar de validar após retirada emergencial; isso é consequência intencional da contenção.

---

## 11. `ServiceCredential`

### 11.1 Invariantes

Por `ServiceClient`:

```text
0..1 ServiceCredential corrente
somente a corrente pode ser utilizável
cliente provisionado e pronto → exatamente 1 corrente e utilizável
```

A V1 não admite duas credenciais simultaneamente utilizáveis.

`inactive → active` não integra a V1. Segredo antigo não é ressuscitado.

### 11.2 Preparação externa

A substituição pode preparar um novo segredo antes do cutover, desde que ele ainda não seja aceito para autenticação.

O novo segredo deve ser:

- gerado por mecanismo seguro;
- entregue/configurado no consumidor pelo canal operacional apropriado;
- nunca persistido em claro pelo IAS;
- irrecuperável do IAS após a entrega inicial.

Preparação não transforma a nova credencial em simultaneamente válida com a atual.

### 11.3 Cutover

Fluxo:

```text
A corrente/utilizável
→ preparar B sem torná-la utilizável
→ distribuir/configurar B
→ confirmar intenção de cutover
→ revalidar ServiceClient e estado corrente
→ efeito seguro de substituição
→ A deixa de ser corrente/utilizável e perde digest verificável
→ B torna-se a única corrente/utilizável
```

A transição deve preservar a garantia estrutural de uma única corrente.

### 11.4 Falhas

**Falha antes da preparação:** A permanece corrente.

**Falha após gerar B, antes de distribuí-la:** B deve ser descartada com segurança; A permanece corrente.

**Falha após distribuir B, antes do cutover:** B ainda não autentica. A permanece corrente. A operação pode ser retomada somente com prova operacional suficiente de qual material está sendo ativado; não regenerar silenciosamente e assumir que o consumidor possui o novo valor.

**Falha no cutover sem commit:** A permanece corrente.

**Commit confirmado e resposta operacional perdida:** o IAS não reenvia B nem reativa A por inferência. O operador deve verificar o estado autoritativo. Se o consumidor não possuir B utilizável, pode haver indisponibilidade até nova substituição segura.

**Falha após cutover:** rollback não significa restaurar A. Deve ocorrer nova substituição segura, porque A deixou de ser corrente e seu segredo não pode ser ressuscitado.

### 11.5 Disponibilidade

A ausência de sobreposição pode produzir janela de indisponibilidade operacional. Essa consequência é aceita pela baseline atual e não autoriza dupla validade.

Alterar essa política exige nova decisão especializada/aprovação.

---

## 12. Migrations, rollout e rollback

### 12.1 Execução separada

Migrations são executadas explicitamente pelo mesmo artefato IAS em modo operacional separado, usando a stack aprovada em `IAS-DEC-056`.

Réplicas de runtime não executam migrations automaticamente no startup.

Fluxo:

```text
validar artefato/configuração
→ serializar execução de migration
→ executar migrations
→ confirmar schema compatível
→ iniciar/atualizar réplicas
→ verificar readiness
→ liberar tráfego
```

### 12.2 Serialização

Somente uma execução de migration pode alterar o schema lógico da instância por vez.

A coordenação deve usar mecanismo autoritativo compartilhado compatível com PostgreSQL/migration tooling, não lock apenas local de processo.

Uma segunda execução deve esperar ou falhar de forma determinística; nunca executar DDL concorrente assumindo que scripts idempotentes tornam a concorrência segura.

### 12.3 Compatibilidade de schema

Cada versão do IAS declara o intervalo de schema que suporta.

Runtime com schema fora desse intervalo não recebe tráfego e apresenta readiness negativa.

Atualização compatível segue expand-before-contract:

1. expandir schema de forma compatível;
2. executar código capaz de coexistir conforme política N/N−1 aprovada;
3. concluir rollout;
4. somente depois remover representação antiga quando a depreciação e compatibilidade permitirem.

Migration não altera silenciosamente semântica aprovada de tabela, constraint ou estado de 07.

### 12.4 Estado parcial e `dirty`

Migration interrompida ou marcada `dirty` é condição bloqueante.

O runtime não deve inferir que o schema está utilizável apenas porque parte das alterações existe.

O procedimento deve:

- detectar versão/estado da migration;
- impedir readiness quando a compatibilidade não puder ser comprovada;
- exigir intervenção operacional explícita para resolver `dirty`;
- não avançar automaticamente para migrations posteriores;
- não marcar sucesso sem confirmação do mecanismo de migration.

A correção de uma migration parcial deve respeitar o histórico e a política do mecanismo aprovado; não editar retrospectivamente migration já aplicada em produção como forma silenciosa de reparo.

### 12.5 Role de migration

A identidade operacional usada para migration deve possuir somente os privilégios necessários para modificar o schema da instância e não deve ser a credencial normal do runtime quando isso ampliar desnecessariamente sua autoridade.

A separação concreta de roles depende da implantação, mas o runtime não deve depender de privilégio de DDL para funcionar normalmente.

### 12.6 Rollout

Durante rollout:

- versões coexistentes somente recebem tráfego quando o schema for compatível com ambas;
- configuração deve ser compatível com a versão executada;
- novas capacidades administrativas seguem §9;
- readiness impede tráfego para réplica incompatível;
- rollback só é anunciado como disponível se código anterior, schema e dados continuarem compatíveis.

### 12.7 Rollback

Rollback de código não desfaz automaticamente migration.

Rollback de migration somente é permitido quando a migration correspondente for explicitamente reversível sem perda/inconsistência e a versão de código de destino aceitar o estado resultante.

Quando isso não puder ser garantido, a estratégia segura é roll-forward/correção, não downgrade presumido.

---

## 13. Recuperação administrativa emergencial

### 13.1 Finalidade e entrada

Recovery é último recurso conforme `IAS-DEC-061`.

Somente pode ser iniciado quando:

```text
não existe caminho administrativo ordinário,
legítimo e efetivamente utilizável
capaz de restabelecer o controle necessário
```

Conveniência, preferência ou dificuldade operacional não satisfaz a precondição.

A verificação deve considerar o estado autoritativo atual imediatamente antes da efetivação. Se surgir caminho administrativo ordinário legítimo durante a operação, recovery não confirma.

### 13.2 Manifesto e acesso operacional

Recovery exige:

- acesso operacional privilegiado à instância;
- manifesto/configuração explícita e revisável;
- identificação da modalidade;
- conta alvo existente ou dados mínimos da nova conta, conforme modalidade;
- autoridade administrativa a restabelecer, limitada ao catálogo vigente;
- motivo e referência operacional;
- referência segura ao novo material de credencial;
- confirmação inequívoca da instância alvo.

O manifesto não contém segredo em claro.

### 13.3 Modalidade A — recuperar conta existente

É preferencial quando:

- a conta existe;
- `account_status` já é apto;
- nenhuma transição proibida é necessária;
- recuperar essa conta é seguro;
- a precondição geral de recovery está satisfeita.

Recovery não executa `Account.disabled → active`.

A credencial anterior não é reativada. Deve ser estabelecido novo material seguro conforme a política vigente.

Se o estado da conta ou de sua credencial tornar a modalidade insegura ou incompatível, usar modalidade B somente se suas precondições forem satisfeitas.

### 13.4 Modalidade B — criar nova conta

Somente quando modalidade A for impossível ou insegura.

A nova conta:

- é uma conta administrativa normal após a efetivação;
- não possui categoria `root`, `superuser` ou bypass permanente;
- recebe somente autoridade administrativa compatível com o catálogo vigente necessária ao restabelecimento do controle;
- não recebe capacidades arbitrárias da aplicação consumidora;
- fica sujeita às mesmas regras ordinárias posteriores.

### 13.5 Efetivação e contenção

Antes do commit, revalidar:

- inexistência de caminho administrativo ordinário utilizável;
- modalidade e alvo;
- estados;
- catálogo;
- representação;
- material novo;
- concorrência relevante.

Recovery confirmado:

1. estabelece a nova autoridade/credencial segura;
2. revoga as sessões administrativas existentes;
3. invalida ou substitui material administrativo anterior que não possa permanecer confiável;
4. não reutiliza credencial comprometida, revogada ou substituída;
5. altera `authorization_version` somente se `R` ou `E` efetivamente mudar;
6. preserva sessões normais salvo efeito obrigatório de outra regra;
7. preserva auditoria obrigatória;
8. confirma todos os efeitos internos obrigatórios sem sucesso parcial.

### 13.6 Concorrência e repetição

Duas execuções concorrentes não podem produzir duas recuperações independentes.

A coordenação deve usar estado autoritativo persistente. Após uma recuperação confirmar e restabelecer caminho administrativo ordinário, nova execução deixa de satisfazer a precondição de entrada.

Repetição após commit não cria outra conta, não substitui novamente credencial e não concede novamente autoridade. Se o resultado anterior não puder ser provado de forma segura, falhar fechado e exigir verificação operacional; não repetir efeitos por inferência.

### 13.7 Encerramento

Recovery não estabelece “modo de emergência” persistente no runtime.

A operação termina quando os efeitos obrigatórios são confirmados. A partir daí, a conta recuperada/criada utiliza administração normal.

Não permanece credencial mestre, bypass ou capability oculta.

---

## 14. Backup e restore

### 14.1 Objetivos

A operação deve ser desenhada para as metas aprovadas:

- **RPO ≤ 15 minutos**;
- **RTO ≤ 2 horas**.

Este documento registra a obrigação operacional. Cumprimento deve ser demonstrado em 13; não é declarado validado aqui.

### 14.2 Escopo do backup

Backup deve considerar separadamente:

1. PostgreSQL autoritativo;
2. configuração não secreta versionada;
3. material secreto externo;
4. chaves privadas correspondentes aos metadados de `SigningKey`;
5. segredos operacionais necessários;
6. metadados/artefatos de implantação necessários à recuperação.

Segredos não devem ser copiados para o backup do PostgreSQL apenas para obter “backup completo”.

O mecanismo externo deve possuir proteção/backup próprios compatíveis com a política da instância.

### 14.3 Princípio de consistência

Restore é restauração de uma **instância coerente**, não apenas de um dump.

Antes de liberar tráfego, deve ser possível estabelecer correspondência segura entre:

- PostgreSQL restaurado;
- versão/configuração do IAS;
- schema/migrations;
- chaves privadas externas e `SigningKey`;
- `ServiceCredential` corrente e material efetivamente distribuído;
- sessões, famílias, membros e revogações;
- material de controles de segurança cuja continuidade seja obrigatória.

Incerteza relevante resulta em fail-closed/readiness negativa.

### 14.4 Sessões e revogações

Restore não deve ressuscitar silenciosamente sessão ou família cuja revogação posterior ao ponto restaurado não possa ser demonstrada como preservada.

Quando não for possível comprovar continuidade segura de sessões/renovações após restore, aplicar estratégia conservadora de invalidação das sessões/famílias afetadas antes de liberar tráfego.

Isso não altera `account_status` nem reativa credencial.

Tokens de acesso já emitidos continuam sujeitos à sua validação local e janela temporal; restore não promete revogação global instantânea desses JWTs.

### 14.5 Credenciais humanas

Restore não reativa verificador ou estado de credencial que se saiba ter sido substituído, desabilitado ou comprometido depois do ponto restaurado.

Se a consistência não puder ser comprovada, a instância não deve declarar autenticação pronta com material possivelmente obsoleto. O procedimento de recuperação deve escolher contenção compatível com as regras vigentes, sem inventar transição de estado.

### 14.6 `SigningKey`

Metadado restaurado só pode ser utilizado quando o material privado externo correspondente estiver disponível e seu estado de confiança for conhecido.

Chave `retired` não retorna a `active` por restore.

Chave retirada por comprometimento não deve voltar ao JWKS ou à assinatura por causa de snapshot antigo.

Se não houver chave ativa segura, emissão permanece indisponível até ativação segura de material conforme §10.

### 14.7 `ServiceCredential`

Restore não torna novamente corrente/utilizável uma credencial substituída ou inativada.

Se PostgreSQL restaurado indicar material incompatível com o segredo efetivamente instalado no consumidor e a consistência não puder ser provada, autenticação de serviço deve falhar fechada até nova substituição segura.

Não usar overlap temporário como mecanismo de recuperação.

### 14.8 Procedimento de restore

Fluxo conceitual:

```text
isolar instância de tráfego
→ restaurar PostgreSQL
→ restaurar/associar configuração correta
→ verificar schema
→ resolver referências a segredos
→ reconciliar SigningKey
→ reconciliar ServiceCredential
→ avaliar sessões/revogações
→ aplicar contenções conservadoras necessárias
→ validar configuração e dependências
→ readiness
→ liberar tráfego
```

Nenhuma etapa de reconciliação pode ser omitida por presumir que backups externos têm o mesmo instante lógico.

### 14.9 Testes

13 deverá exercitar, ao menos:

- restore dentro do RPO;
- medição de RTO;
- backup parcialmente indisponível;
- PostgreSQL mais antigo que segredo externo;
- segredo externo mais antigo que PostgreSQL;
- chave comprometida após o snapshot;
- `ServiceCredential` rotacionada após o snapshot;
- sessão revogada após o snapshot;
- migration entre backup e restore;
- falha durante reconciliação.

---

## 15. Compatibilidade de configuração e atualização

### 15.1 Regra geral

Configuração é parte da compatibilidade operacional da versão.

Uma nova versão não deve reinterpretar silenciosamente configuração antiga.

Cada release deve documentar:

- versões de schema aceitas;
- propriedades novas;
- propriedades depreciadas;
- propriedades removidas;
- necessidade de migration de configuração;
- compatibilidade com schema PostgreSQL;
- precondições de rollout/rollback.

### 15.2 Campos desconhecidos

Campos desconhecidos são erro, não warning.

Essa regra impede que erro de digitação ou configuração destinada a versão futura seja ignorado silenciosamente.

### 15.3 Depreciação

Propriedade depreciada continua com semântica documentada durante o período compatível. Se houver substituta, conflito entre ambas deve ser rejeitado ou resolvido por regra explícita documentada; nunca por ordem incidental de parsing.

Remoção exige versão compatível com a política de `IAS-DEC-042`.

### 15.4 Mudanças sensíveis

Alterações em:

- emissor/audiência;
- cookie/origin;
- trusted proxies;
- fonte de segredo;
- material de assinatura;
- parâmetros que afetam sessão/token;
- limites de segurança;
- conexão com PostgreSQL;
- identidade da instância

exigem validação completa antes de ativação.

Este documento não estabelece hot reload geral. Uma configuração só pode ser aplicada em runtime sem restart quando a propriedade for explicitamente classificada como recarregável e a aplicação atômica/segura estiver especificada. Na ausência dessa classificação, a mudança requer novo startup/rollout.

---

## 16. Limites HTTP e representação

`IAS-DEC-052` limita cada access token compacto a 4096 bytes ASCII, mas esse valor não define sozinho o limite de headers do servidor/proxy.

A implantação deve configurar limites HTTP capazes de transportar com margem segura os headers contratuais necessários, sem permitir tamanhos arbitrários.

Neste documento, `http.max_header_bytes` fixa 32768 bytes como default e admite até 65536 bytes; a contagem abrange os nomes, separadores, valores e terminadores dos headers recebidos. O servidor e os proxies devem transportar os requests contratuais dentro desse orçamento, considerando Authorization, cookies dos dois contextos, CSRF, Origin e headers técnicos. Um limite particular de proxy por campo também precisa comportar o campo contratual completo. O body conserva seu limite próprio de 08, sem consumir o orçamento de headers.

Esses valores são especialização operacional aprovada documentalmente, não medição de capacidade. A implementação deverá aplicar a contagem documentada ou equivalência conservadora demonstrada em 13; default de biblioteca/proxy não substitui o contrato. Se a combinação real dos headers contratuais não couber na faixa, revisar explicitamente esta escolha antes de liberar a implantação, sem truncar artefatos ou relaxar o limite de 4096 bytes do JWT.

Requisições que excedam limites HTTP seguem o contrato de 08; este documento não cria novo código público.

---

## 17. Auditoria e observabilidade operacional

As operações deste documento são auditáveis conforme 00/01/05/09.

O documento 11 exige que a operação produza evidência durável quando a baseline exigir, mas não define o schema final do evento.

12 deverá definir eventos para, no mínimo:

- validação/ativação de configuração sensível;
- bootstrap;
- primeira concessão operacional;
- recovery administrativo;
- migration;
- rotação/retirada de `SigningKey`;
- substituição de `ServiceCredential`;
- cutover/retirada de chaves HMAC e preservação do estado dependente, conforme §4.5;
- backup/restore e contenções decorrentes.

Logs operacionais não substituem `AuditEvent`.

Nunca registrar:

- senha;
- segredo de serviço;
- refresh token;
- cookie;
- chave privada;
- valor secreto resolvido;
- digest que a política classifique como material sensível não necessário ao evento.

Métricas, traces, alertas, retenção, acesso e reconciliação pertencem a 12.

---

## 18. Falhas e princípios de recuperação

### 18.1 Falha antes do commit

Sem commit dos efeitos internos obrigatórios, a operação não é confirmada.

Material externo preparado deve ser descartado ou mantido apenas quando o procedimento da operação permitir retomada inequívoca sem torná-lo autoridade prematura.

### 18.2 Commit confirmado e resposta perdida

Não desfazer efeitos confirmados por inferência.

O operador deve consultar/verificar estado autoritativo por mecanismo apropriado e seguir a semântica específica da operação.

Segredo que só podia ser entregue uma vez não é reemitido automaticamente.

### 18.3 Commit ambíguo

Não repetir operação destrutiva ou de concessão apenas porque o cliente não recebeu confirmação.

Quando a operação possuir idempotência aprovada, recuperar resultado somente sob as regras de autoridade vigentes. Quando não houver recuperação segura, exigir verificação operacional.

### 18.4 Falha externa

Falha de coletor de observabilidade não desfaz operação cujo evento obrigatório já esteja durável no IAS.

Falha de secret store, PostgreSQL ou dependência necessária impede as funções que dependem de avaliação segura; não substituir por estado local.

---

## 19. Matriz de responsabilidades

| Tema | 11 | 12 | 13 |
|---|---|---|---|
| schema/precedência da configuração | define | observa mudanças | testa |
| fontes e operação de segredos | define | audita/alerta | testa falhas |
| rotação HMAC e continuidade de estado | define §4.5 | define eventos/retenção | testa cutover, retirada e restore |
| trusted proxies — configuração | define | observa | testa spoofing |
| semântica de origem | referencia 09 | observa | testa |
| bootstrap | define procedimento | define eventos | testa repetição/concorrência |
| primeira concessão | define procedimento | define eventos | testa TOCTOU/atomicidade |
| recovery | define procedimento | define eventos/alertas | testa falhas/concorrência |
| `SigningKey` | define operação | define eventos/alertas | testa rotação/JWKS |
| `ServiceCredential` | define operação | define eventos | testa cutover |
| migrations/rollout | define | observa | testa compatibilidade/falhas |
| backup/restore | define | registra/alerta | mede RPO/RTO e testa restore |
| retenção | referencia | define | valida |
| critérios de release | fornece precondições | fornece sinais | consolida evidência |

---

## 20. Rastreabilidade da rodada preparatória

| Questão | Incorporação principal |
|---|---|
| Q01 | §3.1, §3.4, §3.7 |
| Q02 | §3.2, §3.5 |
| Q03 | §4 |
| Q04 | §5 |
| Q05 | §7 |
| Q06 | §13 |
| Q07 | §2 |
| Q08 | §10 |
| Q09 | §11 |
| Q10 | §12 |
| Q11 | §14 |
| Q12 | §3.2, §3.7, §15 |
| Q13 | §8 |
| Q14 | §13.2–13.4 |
| Q15 | §13.1 |
| Q16 | §13.3 |
| Q17 | §13.5–13.7 |

Q06/Q14–Q17 são governadas normativamente por `IAS-DEC-061` e `IAS-REQ-FUN-077`.

---

## 21. Critérios documentais de aceite

Os critérios abaixo integram o aceite documental registrado em 2026-09-27; não representam evidência executável:

1. configuração possui fonte, precedência, schema e fail-fast determinísticos;
2. segredo não é transformado em configuração versionada;
3. trusted proxies preservam integralmente 09;
4. bootstrap é repetível sem repetir efeitos e não funciona como recovery;
5. primeira concessão é explícita, revisável, atômica e sem bypass permanente;
6. atualização não concede nova capacidade administrativa automaticamente;
7. `SigningKey` preserva exatamente o lifecycle aprovado;
8. `ServiceCredential` preserva credencial corrente única e ausência de overlap;
9. migration é separada do startup, serializada e compatível com rollout N/N−1;
10. estado `dirty`/parcial impede prontidão quando compatibilidade não é comprovável;
11. recovery respeita `IAS-DEC-061`, não executa `disabled → active` e não cria superusuário;
12. backup/restore não promete ressurreição segura de estado cuja continuidade não possa ser comprovada;
13. readiness falha fechada quando dependência obrigatória ou confiança não pode ser avaliada;
14. fronteiras entre 11, 12 e 13 estão preservadas;
15. nenhuma rota, estado, capability, schema físico ou lifecycle novo foi introduzido;
16. nenhuma validação executável foi declarada como realizada.
17. o catálogo de configuração e a allowlist são fechados, com tipos/unidades/faixas/regras cruzadas verificáveis;
18. rotação HMAC preserva quotas/bloqueios, fingerprints válidos e credencial corrente única, incluindo falha entre commit e configuração externa.

---

## 22. Riscos e pontos examinados na revisão independente

O roteiro da revisão independente concluída, conforme informado pelo responsável, abrangeu os pontos abaixo. Seu registro preserva a rastreabilidade do aceite, sem declarar ensaios de runtime:

- se a abstração de fontes de segredo permanece compatível com `IAS-DEC-038`;
- se a allowlist de overrides é suficiente para impedir redução silenciosa de segurança;
- se o tratamento de configuração desconhecida é compatível com `IAS-DEC-042`;
- se a repetição do bootstrap não cria nova forma de recovery;
- se a primeira concessão possui coordenação suficiente contra TOCTOU;
- se o rollback de `SigningKey` não viola estados de 04;
- se a falha pós-cutover de `ServiceCredential` não ressuscita segredo antigo;
- se migrations `dirty`/parciais são tratadas conservadoramente;
- se o restore evita reativar estado revogado, comprometido ou substituído;
- se recovery não pode ser utilizado quando administração ordinária ainda é legítima e utilizável;
- se a separação 11/12/13 é adequada;
- se alguma especialização deste documento deveria ser promovida por alterar política transversal.

Nenhum desses itens é declarado validado em runtime nesta versão.

---

## 23. Estado, dependências e gate

**Estado:** **Aprovado**, versão `0.2.0-proposta` (identificador preservado), em 2026-09-27. Revisão técnica independente global e aprovação humana concluídas conforme autorização expressa do responsável; gate de revisão encerrado.

### Dependências documentais

- 00 e 01 aprovados e sincronizados com Q71;
- 02–10 na baseline coordenada aprovada;
- rodada de decisões 11 revisada, com Q15–Q17 promovidas;
- remissões editoriais de Q71 sincronizadas em 02/04/05 com `IAS-DEC-061`; normas superiores preservadas.

### Histórico do pacote de preparação e correções

- `11-provisionamento-e-configuracao.md`: proposta inicial e revisão 0.2.0 de configuração/HMAC;
- `01-requisitos-consolidados.md`: registro editorial da versão 2.6.0-proposta já existente;
- `02`, `04` e `05`: remissões editoriais da resolução de Q71;
- rodada preparatória 11: estado de elaboração e registro das correções autorizadas.

As alterações normativas preexistentes de 00/01 sobre Q71 integram a preparação autorizada. Esta revisão de correções não modifica essas decisões, o schema físico de 07 ou contratos públicos de 08.

### Implementação prevista posteriormente

A aprovação documental está concluída; após autorização própria e planejamento correspondente, a implementação deverá decompor este documento em tarefas pequenas e reversíveis para:

- parser/schema/configuração;
- adaptadores de segredo;
- modos operacionais;
- bootstrap;
- concessão operacional;
- recovery;
- rotação de chaves;
- substituição de credencial de serviço;
- migrations/rollout;
- backup/restore;
- health/readiness.

Essa enumeração não autoriza implementação agora.

### Validação futura

13 deverá fornecer evidência executável para os invariantes operacionais, concorrência, falhas, compatibilidade, segurança, restore, RPO/RTO e critérios de release.

### Gate de continuidade

Fluxo documental concluído:

```text
11 v0.1.0-proposta
→ revisão interrompida após dois achados Important
→ correções autorizadas em 11 v0.2.0-proposta
→ revisão independente global concluída, conforme informado pelo responsável
→ aprovação humana expressa do documento 11 em 2026-09-27
→ gate de elaboração de 12 liberado
```

A aprovação do documento 11 é exclusivamente documental. A implementação continua não autorizada e depende de autorização própria e do plano mestre aplicável. O documento 12 ainda não foi elaborado nem aprovado; está somente liberado para elaboração.

**GATE LIBERADO — autorizado o início da elaboração de `12-observabilidade-auditoria-e-retencao.md`.** A revisão inicial interrompida foi sucedida pela revisão global concluída informada pelo responsável. Nenhuma validação executável de 13 é declarada realizada por este fechamento.
