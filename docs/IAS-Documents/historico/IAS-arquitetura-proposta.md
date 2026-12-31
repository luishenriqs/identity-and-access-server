# Identity and Access Server — IAS

## Documento-base de arquitetura e proposta

**Status:** proposta conceitual inicial  
**Objetivo:** servir como fonte de contexto para a criação posterior da documentação técnica completa do projeto  

> **Nota de vigência:** este documento registra a proposta conceitual inicial.
> As decisões e os requisitos vigentes encontram-se em
> `00-decisoes-canônicas.md` e `01-requisitos-consolidados.md`.
> Em caso de divergência, prevalece a hierarquia documental definida
> nesses documentos.

---

## 1. Identificação do projeto

**Nome:** Identity and Access Server  
**Sigla:** IAS

O IAS será um servidor reutilizável de identidade e acesso, destinado a ser implantado de forma independente e exclusiva para cada aplicação consumidora.

Cada aplicação utilizará sua própria instância do IAS, com:

- deploy próprio;
- banco de dados próprio;
- segredos próprios;
- chaves próprias;
- configuração própria;
- usuários próprios;
- papéis próprios;
- capacidades próprias;
- políticas de sessão próprias;
- ciclo de atualização próprio.

As instâncias compartilharão o mesmo produto e a mesma base de código, mas não compartilharão dados nem operação.

---

## 2. Premissa consolidada

O sistema será um servidor reutilizável de identidade e acesso, destinado a ser implantado em uma instância independente e exclusiva para cada aplicação consumidora.

Ele deverá atender aplicações de domínios distintos sem incorporar regras específicas desses domínios.

Sua responsabilidade será fornecer:

- cadastro configurável de contas;
- autenticação;
- gestão de credenciais;
- sessões;
- papéis;
- capacidades;
- restrições genéricas de acesso;
- reautenticação;
- segurança;
- auditoria.

Cada aplicação continuará responsável pelos dados, vínculos, estados e regras específicas de seu negócio.

---

## 3. Problema que o IAS pretende resolver

Aplicações de domínios diferentes frequentemente repetem os mesmos problemas técnicos relacionados à identidade e ao acesso.

Exemplos:

- uma aplicação de agendamento de serviços;
- uma plataforma de cursos online;
- um e-commerce;
- uma aplicação de gestão empresarial;
- uma plataforma de conteúdo privado;
- uma aplicação de saúde;
- uma área administrativa interna;
- uma plataforma de assinaturas.

Apesar das diferenças de domínio, todas precisam responder perguntas semelhantes:

```text
Quem é o usuário?
A conta pode ser criada?
Quem pode criar essa conta?
A conta está habilitada?
A credencial apresentada é válida?
A sessão ainda é válida?
A conta pode autenticar?
Quais papéis ela possui?
Quais capacidades esses papéis concedem?
Existe alguma restrição genérica de acesso?
A ação exige reautenticação?
A sessão deve ser revogada?
A conta deve ser bloqueada?
```

O IAS existe para resolver esse núcleo comum de forma reutilizável, segura e configurável.

---

## 4. Modelo arquitetural escolhido

O modelo adotado é:

> Um repositório reutilizável de identidade, com uma implantação isolada por aplicação.

Exemplo:

```text
Aplicação de Agendamentos
├── frontend
├── servidor principal da aplicação
├── instância própria do IAS
└── banco próprio do IAS

Plataforma de Cursos
├── frontend
├── servidor principal da aplicação
├── instância própria do IAS
└── banco próprio do IAS

E-commerce
├── frontend
├── servidor principal da aplicação
├── instância própria do IAS
└── banco próprio do IAS
```

O IAS não será, inicialmente, uma plataforma central compartilhada por múltiplas aplicações.

Também não será um simples pacote copiado para dentro de cada backend.

Ele será um serviço independente, com fronteira própria, deploy próprio e integração explícita com o servidor principal da aplicação.

---

## 5. Razões para a escolha de uma instância isolada por aplicação

### 5.1 Isolamento de dados

Usuários, credenciais, sessões e eventos de segurança de uma aplicação não devem coexistir com os dados de outra aplicação na mesma instância.

Isso reduz:

- risco de vazamento entre aplicações;
- complexidade de isolamento multi-tenant;
- impacto de erros de configuração;
- superfície de falhas globais;
- dependência entre clientes diferentes.

### 5.2 Independência operacional

Cada aplicação pode:

- atualizar o IAS em seu próprio ritmo;
- manter temporariamente uma versão anterior;
- usar políticas diferentes;
- possuir seu próprio processo de backup;
- possuir sua própria estratégia de deploy;
- ter indisponibilidade sem afetar outras aplicações.

### 5.3 Configuração por aplicação

Cada instância pode definir:

- papéis;
- capacidades;
- cadastro público ou administrativo;
- duração de sessão;
- política de senha;
- exigência de verificação de e-mail;
- exigência de aprovação;
- comportamento de reautenticação;
- limites de tentativas;
- regras de sessão administrativa.

### 5.4 Menor complexidade que uma plataforma central multiaplicação

Uma plataforma central exigiria, desde o início:

- isolamento multi-tenant;
- identificação obrigatória da aplicação em todas as operações;
- segregação rigorosa de chaves;
- controle de escopo por tenant;
- proteção contra vazamento entre clientes;
- migrações compatíveis com todos os clientes;
- maior cuidado com indisponibilidade global.

Esse modelo não faz parte da proposta inicial.

---



## 6. Responsabilidades do IAS

## 6.1 Identidade

O IAS será responsável por:

- criar contas;
- armazenar dados mínimos de identidade;
- normalizar identificadores;
- gerenciar o estado da conta;
- vincular papéis à conta;
- permitir múltiplos papéis quando configurado;
- registrar a origem da criação;
- controlar criação pública, administrativa, por convite ou por aprovação.

## 6.2 Credenciais

O IAS será responsável por:

- definir senha inicial;
- armazenar apenas hashes de senha;
- alterar senha;
- redefinir senha;
- utilizar senha temporária;
- exigir troca obrigatória de senha;
- recuperar acesso;
- invalidar credenciais;
- aplicar políticas configuráveis;
- registrar eventos de segurança relacionados à credencial.

## 6.3 Autenticação

O IAS será responsável por:

- login;
- logout;
- validação de credenciais;
- bloqueio por tentativas;
- tratamento uniforme de falhas;
- login administrativo separado, quando configurado;
- emissão e renovação de tokens;
- autenticação adicional futura;
- integração com mecanismos adicionais de autenticação, quando aprovados.

## 6.4 Sessões

O IAS será responsável por:

- criar sessões;
- persistir o estado da sessão;
- expirar sessões por inatividade;
- expirar sessões por tempo absoluto;
- limitar sessões simultâneas;
- listar sessões;
- revogar a sessão atual;
- revogar outras sessões;
- invalidar sessões por eventos de segurança;
- associar tokens de renovação a sessões persistidas;
- registrar dados técnicos mínimos da sessão.

## 6.5 Autorização estrutural

O IAS será responsável por:

- papéis;
- capacidades;
- associação entre papéis e capacidades;
- capacidades específicas atribuídas diretamente a contas, quando permitido;
- políticas globais;
- restrições genéricas de conta;
- exigência de reautenticação;
- informação estruturada de acesso para o servidor principal da aplicação.

## 6.6 Segurança

O IAS será responsável por:

- proteção contra força bruta;
- rate limiting;
- CSRF quando houver autenticação por cookie;
- validação de origem;
- validação de referer quando aplicável;
- rotação de segredos;
- rotação de chaves de assinatura;
- registro de eventos;
- auditoria de identidade;
- alertas;
- revogação;
- redução de exposição de dados;
- logs sem credenciais ou segredos.

---

## 7. Dados mínimos armazenados pelo IAS

O IAS deverá armazenar somente os dados necessários à identidade e ao acesso.

Exemplo inicial:

```text
id
email
nome
telefone
status
papéis
credenciais
```

A lista exata ainda dependerá da documentação técnica posterior.

Como princípio, o IAS não deve absorver perfis completos do domínio.

Exemplos de dados que devem permanecer na aplicação principal:

```text
Agendamento:
- especialidade do profissional;
- agenda;
- serviços;
- reservas;
- histórico operacional.

Cursos:
- biografia do instrutor;
- cursos publicados;
- aulas;
- progresso;
- matrícula;
- data de acesso ao curso.

E-commerce:
- endereço de entrega;
- carrinho;
- pedidos;
- pagamentos;
- preferências comerciais.
```

---

## 8. Estados de acesso da conta

O estado de acesso não deve ser representado por um único campo excessivamente genérico.

A proposta inicial separa dimensões diferentes:

```text
account_status
verification_status
approval_status
credential_status
```

Exemplo:

```json
{
  "account_status": "enabled",
  "email_verification_status": "verified",
  "approval_status": "approved",
  "must_change_password": false
}
```

Essa separação evita combinações ambíguas.

Exemplo:

- a conta pode estar habilitada;
- o e-mail pode ainda não estar confirmado;
- a aprovação administrativa pode ainda estar pendente;
- a senha pode estar válida;
- a troca obrigatória de senha pode ainda estar pendente.

A autorização de login ou acesso será resultado da combinação dessas dimensões.

---

## 9. Requisitos pré-definidos para permitir acesso

## 9.1 Requisitos genéricos

O IAS poderá validar diretamente:

- conta habilitada;
- e-mail confirmado;
- senha não expirada;
- troca obrigatória de senha concluída;
- convite aceito;
- aprovação administrativa;
- papel ativo;
- autenticação adicional concluída;
- termos aceitos;
- sessão não revogada.

Esses requisitos pertencem ao domínio de identidade e acesso.

## 9.2 Requisitos de domínio

A aplicação principal deverá validar:

- matrícula válida;
- assinatura paga;
- pedido pertencente ao usuário;
- vínculo com estabelecimento;
- profissional ativo;
- compra confirmada;
- reserva dentro das regras;
- acesso liberado a uma aula;
- propriedade de um recurso;
- estado de um pedido;
- disponibilidade de um profissional.

O IAS pode receber sinais externos sobre alguns desses requisitos, mas não deve necessariamente ser sua fonte de verdade.

---

## 10. Limites de responsabilidade

## 10.1 O IAS pode resolver integralmente

- cadastro de conta;
- autenticação;
- sessões;
- credenciais;
- papéis;
- capacidades;
- bloqueios genéricos;
- reautenticação;
- auditoria de acesso;
- políticas gerais de segurança.

## 10.2 O IAS não deve resolver sozinho

- propriedade de recursos;
- vínculo entre usuários;
- estado de uma reserva;
- matrícula em um curso;
- pagamento de uma compra;
- disponibilidade de um profissional;
- acesso adquirido a um produto;
- restrições baseadas no domínio.

## 10.3 Regra de composição da autorização

A decisão de acesso será formada por duas camadas:

```text
Acesso permitido =
  sessão válida
  AND conta habilitada
  AND capacidade presente
  AND política genérica satisfeita
  AND regra de domínio satisfeita
```

O IAS valida:

```text
sessão válida
conta habilitada
capacidade presente
política genérica satisfeita
```

A aplicação principal valida:

```text
regra de domínio satisfeita
```

---

## 11. Cadastro público ou administrativo

A forma de criação de contas deverá ser configurável por aplicação e por papel.

Possíveis políticas:

```text
self_registration
administrator_only
super_administrator_only
invitation_only
approval_required
external_provisioning
disabled
```

Exemplo em uma plataforma de cursos:

```text
student:
  creation_policy: self_registration

instructor:
  creation_policy: administrator_only

administrator:
  creation_policy: super_administrator_only
```

Exemplo em uma aplicação de agendamento:

```text
customer:
  creation_policy: self_registration

professional:
  creation_policy: super_administrator_only

admin:
  creation_policy: super_administrator_only
```

O IAS deverá controlar a origem e a autorização da criação.

---

## 12. Comunicação entre IAS e aplicação principal

A arquitetura adotada como padrão será:

> access token assinado de curta duração, combinado com sessão persistente no IAS, renovação controlada e introspecção opcional para operações críticas.

---

## 13. Componentes da comunicação

## 13.1 Sessão persistente

A sessão representa o vínculo autenticado de longo prazo entre o usuário e o IAS.

Ela poderá possuir:

- identificador;
- conta;
- data de criação;
- último uso;
- expiração por inatividade;
- expiração absoluta;
- estado de revogação;
- motivo de revogação;
- dados técnicos mínimos;
- vínculo com tokens de renovação.

A sessão não deve ser confundida com o access token.

## 13.2 Access token

O access token será:

- assinado pelo IAS;
- válido por período curto;
- validado localmente pela API principal;
- destinado a uma aplicação específica;
- composto apenas por claims mínimos;
- não utilizado como armazenamento de perfil;
- renovado sem exigir nova senha enquanto a sessão permanecer válida.

Exemplo conceitual:

```json
{
  "iss": "ias",
  "aud": "courses-api",
  "sub": "account-id",
  "sid": "session-id",
  "roles": ["student"],
  "exp": 1786021200
}
```

Capacidades podem ser incluídas ou recuperadas por estratégia específica a ser definida posteriormente.

## 13.3 Token de renovação ou cookie de sessão

O mecanismo de renovação será:

- associado à sessão persistida;
- revogável;
- rotacionável;
- enviado apenas ao IAS;
- armazenado preferencialmente em cookie `HttpOnly`;
- protegido com `Secure` em produção;
- sujeito a políticas de origem e CSRF quando aplicável.

O servidor principal da aplicação não deve receber o token de renovação.

## 13.4 Introspecção opcional

A aplicação poderá consultar o IAS em operações críticas para confirmar:

- sessão ainda ativa;
- conta ainda habilitada;
- grant de reautenticação válido;
- papel ainda ativo;
- revogação recente;
- estado atualizado de segurança.

A introspecção não será obrigatória em todas as requisições.

---

## 14. Por que não usar introspecção remota em todas as requisições

A validação remota de sessão apresenta benefícios importantes:

- revogação imediata;
- permissões sempre atualizadas;
- fonte de verdade central;
- menor exposição de informações no token.

Entretanto, como padrão para o IAS, ela traria:

- dependência do IAS em toda requisição autenticada;
- latência adicional;
- aumento de carga;
- ponto único de indisponibilidade para áreas privadas;
- necessidade de cache;
- perda parcial da revogação imediata caso haja cache.

Para aplicações com grande número de requisições autenticadas, como plataformas de cursos, essa dependência seria especialmente relevante.

Por essa razão, a introspecção permanecerá disponível para operações críticas, mas não será o mecanismo obrigatório para toda requisição.

---

## 15. Por que usar access token curto

O access token curto permite:

- validação local;
- menor latência;
- menor carga no IAS;
- maior resiliência;
- melhor escalabilidade;
- menor dependência síncrona;
- janela limitada em caso de revogação.

A validade curta não significa que o usuário será desconectado frequentemente.

A sessão persistente e o mecanismo de renovação permitem que novos tokens sejam emitidos sem solicitar novamente a senha.

---

## 16. Diferença entre acesso ao produto, sessão e token

Estes conceitos são independentes:

```text
Duração do acesso ao produto
≠
duração da sessão
≠
duração do access token
```

Exemplo em uma plataforma de cursos:

```text
Acesso ao curso: 1 ano
Sessão por inatividade: 60 dias
Sessão absoluta: 180 dias
Access token: 10 minutos
```

O aluno pode possuir direito de acesso ao curso por um ano.

Se sua sessão expirar, ele apenas faz login novamente.

A expiração da sessão não remove a matrícula nem reduz o período de acesso ao curso.

---

## 17. Fluxo de login

```text
1. O usuário informa e-mail e senha.
2. O cliente envia as credenciais ao IAS.
3. O IAS valida as credenciais.
4. O IAS verifica os requisitos genéricos de acesso.
5. O IAS cria uma sessão persistente.
6. O IAS define o mecanismo seguro de renovação.
7. O IAS emite um access token curto.
8. O cliente utiliza o access token ao chamar a API principal.
9. A API valida localmente assinatura, emissor, audiência e expiração.
10. A API aplica as regras específicas do domínio.
```

---

## 18. Fluxo de renovação silenciosa

```text
1. O access token expira ou está próximo da expiração.
2. O cliente chama o endpoint de renovação do IAS.
3. O cookie de sessão ou token de renovação é enviado ao IAS.
4. O IAS valida a sessão persistente.
5. O IAS verifica se a conta permanece apta.
6. O IAS rotaciona o mecanismo de renovação, quando aplicável.
7. O IAS emite um novo access token.
8. O cliente repete a requisição original, quando necessário.
```

A renovação deve ocorrer sem solicitar nova senha enquanto a sessão permanecer válida.

---

## 19. Fluxo de logout

```text
1. O usuário solicita logout.
2. O cliente chama o IAS.
3. O IAS revoga a sessão.
4. O IAS invalida o mecanismo de renovação.
5. Novos access tokens deixam de ser emitidos.
6. O cliente remove o estado local relacionado à autenticação.
7. O access token atual pode permanecer tecnicamente válido até sua expiração curta.
```

Para operações críticas, a aplicação poderá exigir introspecção e rejeitar imediatamente uma sessão revogada.

---

## 20. Fluxo de reautenticação

Operações sensíveis poderão exigir reautenticação recente.

Exemplos:

- alteração de senha;
- alteração de e-mail;
- alteração de telefone;
- gestão de contas administrativas;
- mudança de papéis;
- acesso a funções de segurança;
- ações administrativas críticas.

Fluxo:

```text
1. A aplicação informa que a ação exige reautenticação.
2. O usuário fornece novamente sua credencial ao IAS.
3. O IAS valida a credencial.
4. O IAS cria um grant curto e vinculado à sessão.
5. O usuário repete a operação.
6. A API principal valida o grant.
7. A API aplica também suas regras de domínio.
```

O grant de reautenticação deverá:

- possuir escopo;
- possuir validade curta;
- ser vinculado à sessão;
- ser invalidado quando a sessão for revogada;
- não substituir o access token comum.

---

## 21. Políticas de validação por endpoint

O IAS poderá permitir que a aplicação classifique endpoints em três níveis:

```text
local_validation
session_introspection
reauthenticated_session
```

### 21.1 `local_validation`

Usado para operações comuns.

Exemplo:

- listar conteúdo;
- consultar perfil;
- abrir aula;
- consultar horários;
- visualizar produtos;
- atualizar progresso comum.

A API valida o access token localmente.

### 21.2 `session_introspection`

Usado quando a aplicação precisa confirmar o estado atual da sessão.

Exemplo:

- ação administrativa relevante;
- operação com risco elevado;
- conta recentemente bloqueada;
- ação que exige revogação imediata.

### 21.3 `reauthenticated_session`

Usado para operações sensíveis.

Exemplo:

- alterar senha;
- alterar identificador de login;
- alterar papéis;
- gerenciar administradores;
- revisar eventos críticos;
- executar operação irreversível.

---

## 22. Experiência do usuário

## 22.1 Princípio geral

O usuário deverá perceber uma sessão longa e estável.

Ele não deverá perceber a curta duração do access token.

A experiência esperada é:

```text
Entrar uma vez
→ permanecer conectado por período longo
→ receber renovações silenciosas
→ fazer novo login apenas após expiração real,
   revogação ou evento de segurança
```

## 22.2 Fechamento e reabertura do navegador

Para aplicações de consumo, o comportamento recomendado será:

```text
fechar navegador
→ abrir novamente
→ continuar autenticado
```

Isso exige cookie persistente ou mecanismo equivalente.

Para áreas administrativas sensíveis, poderá existir política diferente:

```text
fechar navegador
→ nova autenticação necessária
```

## 22.3 Sessão expirada

Quando a sessão realmente expirar, o usuário deverá receber uma mensagem clara:

```text
Sua sessão expirou. Entre novamente para continuar.
```

A sessão pode expirar por:

- inatividade prolongada;
- limite absoluto;
- logout;
- alteração de senha;
- bloqueio de conta;
- revogação administrativa;
- revogação manual;
- evento de segurança.

## 22.4 Reautenticação

O usuário deverá ser solicitado a confirmar sua identidade apenas em operações sensíveis.

Exemplo:

```text
Para continuar, confirme novamente sua senha.
```

Isso evita exigir novo login completo para toda operação relevante.

---

## 23. Casos de uso indicados

## 23.1 Aplicação de agendamento

Exemplos:

- barbearia;
- salão de beleza;
- clínica;
- atendimento profissional;
- consultoria;
- serviço técnico.

Perfis possíveis:

```text
customer
professional
admin
super_admin
```

Experiência provável:

- cliente realiza login uma vez;
- permanece autenticado por semanas;
- acessa seus agendamentos;
- cria nova reserva;
- cancela quando permitido;
- refaz login somente após longo período sem uso ou revogação.

Política inicial plausível:

```text
Inatividade: 30 dias
Limite absoluto: 90 dias
Access token: 10 minutos
```

## 23.2 E-commerce de acesso esporádico

Exemplo:

- loja de semijoias;
- loja de roupas;
- loja de produtos artesanais;
- loja de nicho.

Perfis possíveis:

```text
customer
support
catalog_manager
admin
```

Experiência provável:

- usuário entra uma vez;
- retorna depois de dias ou semanas;
- continua reconhecido;
- acessa carrinho, perfil e pedidos;
- operações críticas podem exigir reautenticação.

Política inicial plausível:

```text
Inatividade: 30 a 60 dias
Limite absoluto: 90 a 180 dias
Access token: 10 minutos
```

## 23.3 Plataforma de cursos online

Perfis possíveis:

```text
student
instructor
moderator
admin
```

Experiência provável:

- aluno realiza login;
- permanece autenticado por longo período;
- assiste a diversas aulas sem interrupções;
- o access token é renovado silenciosamente;
- a aplicação principal valida matrícula e prazo de acesso;
- a expiração da sessão não elimina o direito adquirido ao curso.

Política inicial plausível:

```text
Inatividade: 60 dias
Limite absoluto: 180 dias
Access token: 10 minutos
```

## 23.4 Áreas administrativas

Perfis possíveis:

```text
admin
super_admin
security_operator
```

Experiência provável:

- sessão mais restrita;
- duração menor;
- reautenticação frequente para ações críticas;
- possível introspecção em operações administrativas;
- possível sessão não persistente após fechar o navegador.

Política inicial plausível:

```text
Inatividade: 8 a 24 horas
Limite absoluto: 7 a 30 dias
Access token: 5 a 10 minutos
```

---

## 24. Por que a duração da sessão continua importante

Embora as aplicações consideradas não sejam bancárias, sessões indefinidas continuam inadequadas.

A duração da sessão ajuda a limitar riscos relacionados a:

- dispositivos perdidos;
- computadores compartilhados;
- cookies roubados;
- sessões esquecidas;
- contas administrativas abandonadas;
- credenciais comprometidas;
- dispositivos antigos ainda autenticados.

A decisão adequada não é eliminar a expiração, mas usar prazos compatíveis com a experiência desejada.

---

## 25. Possível opção “manter-me conectado”

O IAS poderá futuramente permitir:

```text
[ ] Manter-me conectado
```

Sem a opção:

- sessão curta;
- possivelmente encerrada ao fechar o navegador.

Com a opção:

- sessão persistente;
- duração ampliada;
- renovação silenciosa.

Para aplicações simples de consumo, a decisão poderá ser manter sessões persistentes por padrão.

Esse comportamento ainda deverá ser definido formalmente na documentação de produto.

---

## 26. Segurança do token assinado

A API principal deverá validar pelo menos:

- assinatura;
- algoritmo permitido;
- emissor;
- audiência;
- expiração;
- data de emissão;
- identificador da sessão;
- identificador da conta;
- versão do token, quando aplicável;
- chave identificada por `kid`, quando houver rotação.

O token não deverá conter:

- senha;
- telefone;
- endereço;
- dados pessoais completos;
- histórico;
- dados específicos do domínio;
- informações sensíveis desnecessárias.

Tokens assinados não devem ser considerados secretos apenas por sua codificação.

---

## 27. Rotação de chaves

O IAS deverá possuir estratégia para:

- gerar chaves;
- armazenar chave privada com segurança;
- distribuir chaves públicas;
- identificar chaves por `kid`;
- manter chaves anteriores durante período de transição;
- revogar chaves comprometidas;
- atualizar aplicações consumidoras sem interrupção;
- impedir algoritmos não autorizados.

A estratégia completa será definida na documentação técnica posterior.

---

## 28. Comunicação interna entre serviços

O servidor principal da aplicação deverá autenticar suas chamadas internas ao IAS.

Possíveis mecanismos:

- credencial de serviço;
- `client_id` e `client_secret`;
- token de serviço curto;
- mTLS;
- rede privada;
- allowlist de origem.

A primeira versão deverá escolher um padrão único e seguro.

A aplicação principal não poderá acessar endpoints internos do IAS sem autenticação própria de serviço.

---

## 29. Consistência entre identidade e domínio

Como IAS e aplicação principal possuirão bancos diferentes, não haverá foreign key real entre:

```text
IAS.accounts.id
```

e:

```text
Application.domain_profile.account_id
```

O vínculo será lógico.

Exemplo:

```text
IAS:
account_id = 0192...

Aplicação:
student_profile.account_id = 0192...
```

A documentação técnica deverá definir:

- qual serviço cria primeiro;
- como o segundo passo é confirmado;
- como falhas são compensadas;
- como evitar perfis órfãos;
- como evitar contas sem perfil obrigatório;
- como desabilitação é propagada;
- como exclusão e anonimização são coordenadas;
- como idempotência é aplicada;
- como testes integrados simulam falhas parciais.

Esse será um dos principais pontos arquiteturais do projeto.

---

## 30. Provisionamento de uma nova instância

Uma nova aplicação deverá conseguir provisionar sua instância do IAS por processo previsível.

Etapas esperadas:

```text
1. Criar banco de dados.
2. Executar migrations.
3. Configurar segredos.
4. Gerar chaves.
5. Definir políticas da aplicação.
6. Definir papéis.
7. Definir capacidades.
8. Criar primeira conta administrativa.
9. Validar health checks.
10. Executar testes básicos de autenticação.
11. Integrar a API principal.
```

O projeto poderá oferecer futuramente:

- CLI;
- Docker image;
- arquivo de configuração;
- bootstrap transacional;
- SDK;
- middleware;
- exemplos de integração;
- ambiente local completo.

---

## 31. Configuração esperada por aplicação

Exemplo conceitual:

```yaml
application:
  key: online-courses
  name: Online Courses

registration:
  public_registration_enabled: true

roles:
  - student
  - instructor
  - administrator

session:
  inactivity_timeout: 60d
  absolute_timeout: 180d
  maximum_active_sessions: 5

tokens:
  access_token_ttl: 10m

password:
  algorithm: argon2id
  minimum_length: 8

security:
  csrf_enabled: true
  origin_validation: true
```

Essa configuração é apenas ilustrativa.

O formato definitivo ainda não está aprovado.

---

## 32. Princípios do produto

O IAS deverá ser:

- independente do domínio;
- seguro por padrão;
- configurável dentro de limites;
- previsível;
- observável;
- testável;
- versionável;
- simples de implantar;
- simples de integrar;
- isolado por aplicação;
- resistente a customizações destrutivas;
- explícito sobre responsabilidades.

---

## 33. Princípios que não devem ser violados

O IAS não deverá:

- armazenar regras específicas de reservas;
- armazenar regras de matrícula;
- controlar pedidos;
- controlar pagamentos;
- decidir propriedade de recursos;
- tornar-se fonte de verdade do domínio;
- carregar perfis completos no token;
- permitir sessões infinitas sem política;
- depender de validação remota em todas as requisições por padrão;
- expor credenciais ou segredos;
- misturar dados de aplicações diferentes;
- tratar papéis como única forma de autorização;
- permitir que configuração remova proteções mínimas de segurança.

---

## 34. Decisões técnicas consolidadas neste documento

### IAS-DEC-001 — Instância isolada

Cada aplicação consumidora terá sua própria instância do IAS.

### IAS-DEC-002 — Independência de domínio

O IAS não incorporará regras específicas do negócio da aplicação.

### IAS-DEC-003 — Dados mínimos

O IAS armazenará apenas dados necessários à identidade e ao acesso.

### IAS-DEC-004 — Autorização em duas camadas

O IAS validará identidade, sessão, estado genérico e capacidades. A aplicação validará regras contextuais do domínio.

### IAS-DEC-005 — Sessão persistente

O IAS manterá sessões stateful, revogáveis e sujeitas a expiração.

### IAS-DEC-006 — Access token curto

A API principal receberá access tokens assinados e de curta duração.

### IAS-DEC-007 — Validação local

A API principal validará o access token localmente nas operações comuns.

### IAS-DEC-008 — Renovação silenciosa

A sessão persistente permitirá renovar access tokens sem solicitar novamente a senha enquanto a sessão permanecer válida.

### IAS-DEC-009 — Introspecção opcional

Operações críticas poderão consultar o IAS para confirmar o estado atual da sessão.

### IAS-DEC-010 — Reautenticação por escopo

Operações sensíveis poderão exigir reautenticação recente, vinculada à sessão e com validade curta.

### IAS-DEC-011 — Configuração por aplicação

Papéis, capacidades, cadastro e políticas de sessão serão configuráveis por instância.

### IAS-DEC-012 — Direito de acesso separado da sessão

Matrícula, assinatura, compra e demais direitos de domínio permanecerão na aplicação principal.

---

## 35. Pontos ainda não decididos

Este documento não define definitivamente:

- linguagem de implementação;
- framework;
- banco de dados;
- formato exato dos tokens;
- algoritmo de assinatura;
- duração padrão definitiva;
- estratégia completa de refresh token;
- modelo de rotação;
- formato da configuração;
- API completa;
- modelo de eventos;
- SDKs;
- CLI;
- recuperação de senha;
- verificação de e-mail;
- autenticação adicional;
- integração com provedores externos;
- regras de anonimização;
- retenção;
- modelo completo de auditoria;
- estrutura de papéis e capacidades;
- consistência entre criação de conta e perfil;
- política de compatibilidade entre versões.

Esses pontos deverão ser tratados na documentação técnica posterior.

---

## 36. Documentação técnica que deverá ser produzida posteriormente

Este documento deverá servir como base para a elaboração de um conjunto documental completo.

Sugestão de estrutura:

```text
00-decisoes-canônicas.md
01-requisitos-consolidados.md
02-casos-de-uso-e-atores.md
03-entidades-e-relacionamentos.md
04-estados-e-transicoes.md
05-modelo-de-autorizacao.md
06-arquitetura-e-integracoes.md
07-esquema-do-banco.md
08-contratos-da-api.md
09-seguranca-e-ameacas.md
10-sessoes-tokens-e-reauth.md
11-provisionamento-e-configuracao.md
12-observabilidade-auditoria-e-retencao.md
13-testes-e-validacao.md
14-backlog-por-fases.md
15-plano-mestre-de-implementacao.md
README.md
```

---

## 37. Orientação para o próximo assistente

O próximo assistente deverá tratar este documento como a fonte inicial da proposta.

Ele deverá:

1. preservar a premissa consolidada;
2. não transformar o IAS em produto multi-tenant central sem aprovação;
3. não incorporar regras específicas de um domínio;
4. preservar a instância isolada por aplicação;
5. preservar sessão persistente com access token curto;
6. preservar validação local como padrão;
7. preservar introspecção apenas como mecanismo opcional ou crítico;
8. separar direito de acesso ao produto de duração da sessão;
9. separar autorização estrutural de autorização contextual;
10. identificar decisões ainda necessárias;
11. não preencher lacunas silenciosamente;
12. registrar alternativas e impactos;
13. produzir documentação incremental;
14. definir critérios de aceite e testes;
15. diferenciar decisão aprovada, proposta e ponto em aberto.

---

## 38. Declaração final

O Identity and Access Server — IAS será um produto reutilizável, auto-hospedado e implantado isoladamente para cada aplicação.

Seu objetivo será retirar dos novos projetos a necessidade de reconstruir repetidamente o núcleo de:

```text
identidade
autenticação
credenciais
sessões
papéis
capacidades
reautenticação
segurança
auditoria
```

Ao mesmo tempo, ele preservará uma fronteira rigorosa:

```text
IAS
→ identidade e acesso genérico

Aplicação principal
→ domínio e autorização contextual
```

A experiência desejada para o usuário será simples:

```text
fazer login
→ permanecer conectado por longo período
→ navegar normalmente
→ renovar tokens sem perceber
→ confirmar novamente a identidade apenas quando necessário
```

A experiência desejada para o desenvolvedor será:

```text
implantar uma instância
→ configurar políticas
→ definir papéis e capacidades
→ integrar a API
→ utilizar um núcleo de identidade já validado
```

Este documento registra a arquitetura conceitual inicial e deverá orientar a criação de toda a documentação formal do IAS.
