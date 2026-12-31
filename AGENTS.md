# AGENTS.md — Identity and Access Server (IAS)

## 1. Finalidade

Este arquivo estabelece as instruções operacionais para agentes
de IA que trabalham no repositório de implementação do
Identity and Access Server (IAS).

Aplica-se a qualquer agente utilizado no projeto, incluindo
Codex, Antigravity e outros executores ou revisores técnicos.

Nenhum agente possui autoridade para alterar decisões de produto,
arquitetura, segurança ou governança sem aprovação humana.

Estas instruções não substituem a documentação normativa do IAS.

## 2. Fonte de verdade operacional

Antes de iniciar qualquer tarefa, consultar obrigatoriamente:

docs/implementation/STATUS.md

Esse arquivo identifica:

- A fase atual do projeto.
- As tarefas concluídas.
- As tarefas pendentes.
- A última integração confirmada.
- Os impedimentos conhecidos.
- A próxima atividade prevista.

Para consultar o histórico individual de uma tarefa, utilizar:

docs/implementation/tasks/

Os registros operacionais devem ser confrontados com o estado
real do Git e com as evidências disponíveis.

Não presumir que o histórico de uma conversa representa
o estado atual do repositório.

## 3. Documentação normativa

A documentação normativa oficial e canônica do IAS está em
`docs/IAS-Documents/`, neste repositório, separada dos registros
operacionais de implementação.

A hierarquia de precedência é:

1. 00 — Decisões canônicas.
2. 01 — Requisitos consolidados.
3. 02–12 — Documentos especializados.
4. 13 — Testes e validação.
5. 14 — Backlog por fases.
6. 15 — Plano mestre de implementação.
7. README.
8. Documento-base de arquitetura.

Antes de implementar, consultar os documentos aplicáveis
ao escopo da tarefa.

Consultar os documentos normativos no diretório
`docs/IAS-Documents/`.

Quando um documento necessário não estiver disponível,
solicitar acesso ou interromper a atividade afetada.

Não substituir decisões documentadas por preferências técnicas.

## 4. Premissas arquiteturais

O IAS é independente das aplicações consumidoras.

Cada aplicação consumidora possui uma instância exclusiva
do IAS, com seus próprios usuários, credenciais, sessões,
papéis, capacidades, chaves, segredos e configuração.

O IAS não é inicialmente uma plataforma central multi-tenant.

A responsabilidade do IAS compreende:

- Identidade.
- Credenciais.
- Autenticação.
- Sessões.
- Papéis e capacidades estruturais.
- Reautenticação.
- Segurança genérica.
- Auditoria genérica.

Regras de domínio permanecem na aplicação consumidora.

Não implementar autorização contextual de domínio
dentro do IAS sem decisão normativa expressa.

Preservar a arquitetura aprovada de sessões persistentes,
access tokens curtos, validação local, renovação silenciosa
e reautenticação por escopo.

## 5. Ambiente de desenvolvimento

Ambiente de referência:

- Windows.
- WSL2.
- Ubuntu 22.04.
- Visual Studio Code.
- Docker Desktop com integração WSL2.
- Go.

O módulo oficial é:

github.com/luishenriqs/identity-and-access-server

A versão homologada para a implementação inicial é Go 1.27.3.

Antes de executar comandos dependentes de Go, confirmar
a versão efetivamente selecionada.

O desenvolvimento deve ocorrer no sistema de arquivos
Linux do WSL2.

Não modificar toolchains, configurações globais,
dependências ou componentes do ambiente sem autorização
quando a mudança estiver fora do escopo aprovado.

## 6. Controle de escopo

Cada tarefa deve possuir:

- Identificador do backlog.
- Cartão de execução aprovado.
- Objetivo definido.
- Arquivos autorizados.
- Dependências identificadas.
- Critérios de aceite.
- Plano de validação.
- Condições de interrupção.
- Estratégia de rollback.

Executar exclusivamente o escopo aprovado.

Não antecipar funcionalidades de fases posteriores.

Não criar dependências, diretórios, abstrações,
interfaces ou funcionalidades sem necessidade
demonstrada pela tarefa.

Não modificar arquivos não autorizados.

Diante de divergência documental, lacuna normativa,
risco de segurança ou expansão de escopo,
interromper a atividade afetada e solicitar decisão humana.

## 7. Gates de execução

Respeitar os gates definidos no plano mestre.

### TASK-READY

Nenhuma tarefa de implementação pode começar sem:

- Cartão de execução aprovado.
- Fontes normativas necessárias disponíveis.
- Dependências e riscos relevantes resolvidos.
- Autorização humana expressa.
- Executor designado.

### PR-GATE

Antes de integrar alterações de implementação:

- Confirmar o escopo.
- Executar as validações aplicáveis.
- Preservar evidências associadas ao commit.
- Realizar revisão técnica independente.
- Resolver achados bloqueantes.
- Confirmar rollback.
- Obter autorização humana de integração.

Não considerar a ausência de verificações automatizadas
como aprovação dos critérios de qualidade.

## 8. Git e GitHub

O projeto utiliza GitHub Free. O repositório de origem do histórico anterior à publicação é mantido como arquivo privado.

A proteção técnica obrigatória da branch main
não está habilitada.

O controle de integração é processual.

Para implementação de código e alterações técnicas,
utilizar, como regra:

1. Branch específica.
2. Commits rastreáveis.
3. Pull Request.
4. Evidências de validação.
5. Revisão independente.
6. Aprovação humana.
7. Merge.

Preservar as convenções de rastreabilidade
estabelecidas no documento 15.

Alterações exclusivamente documentais,
administrativas e de baixo risco podem ser realizadas
diretamente na main mediante autorização humana
explícita para a alteração em questão.

Essa exceção não autoriza alterações funcionais,
configurações de execução ou mudanças de segurança.

Não executar push, merge, remoção de branches,
reversões destrutivas ou operações equivalentes
sem autorização aplicável.

## 9. Validação e evidências

Toda declaração de validação deve corresponder
a comandos efetivamente executados.

Registrar, conforme aplicável:

- Comando executado.
- Ambiente.
- Versão da ferramenta.
- Resultado.
- Código de saída.
- Commit correspondente.
- Limitações e verificações pendentes.

Não declarar PASS com base apenas em inspeção visual.

Não declarar testes executados quando apenas
a compilação foi realizada.

Não modificar o conteúdo da implementação depois
da validação sem reavaliar as evidências afetadas.

Preservar a estratégia de evidências do documento 15
e os requisitos de qualidade do documento 13.

Não incluir segredos, credenciais ou dados sensíveis
em logs e artefatos.

## 10. Restrições operacionais

Não realizar alterações silenciosas.

Não alterar nomes, contratos, estados, rotas,
códigos de erro, claims, eventos ou regras
sem autorização correspondente.

Não instalar dependências desnecessárias.

Não modificar configurações globais para contornar
restrições locais sem autorização.

Não executar operações destrutivas sem autorização
e conferência prévia do alvo exato.

Quando uma restrição de permissões impedir
a continuidade, registrar o impedimento e interromper
a operação afetada.

Não interpretar falhas de ferramentas como
autorização para ampliar permissões.

## 11. Registro operacional

O registro de progresso está localizado em:

docs/implementation/STATUS.md

Os históricos individuais estão em:

docs/implementation/tasks/

Durante a execução, manter rastreabilidade entre:

- Tarefa.
- Cartão de execução.
- Branch.
- Commit.
- Pull Request.
- Evidências.
- Revisão independente.
- Aprovação humana.
- Estado operacional.

Após a integração de uma tarefa:

1. Atualizar seu registro individual.
2. Atualizar STATUS.md.
3. Registrar o commit e o Pull Request.
4. Referenciar evidências verificáveis.
5. Registrar pendências e riscos remanescentes.
6. Identificar a próxima tarefa prevista.

Não marcar uma tarefa como concluída antes
dos critérios de aceite e aprovações aplicáveis.

O registro operacional não altera requisitos
nem substitui decisões canônicas.

## 12. Estados de execução

Utilizar somente os estados previstos no backlog:

- planned
- in_progress
- blocked
- implemented
- validated
- done

Cada transição deve estar fundamentada
em fatos e evidências verificáveis.

Uma tarefa integrada não implica automaticamente
que a fase correspondente esteja concluída.

## 13. Handoff entre agentes

Antes de assumir uma atividade iniciada por outro agente:

1. Consultar STATUS.md.
2. Consultar o registro individual da tarefa.
3. Verificar a branch atual.
4. Verificar o estado do repositório.
5. Identificar o commit de referência.
6. Conferir alterações locais existentes.
7. Consultar as evidências disponíveis.
8. Confirmar o escopo ainda autorizado.

Não sobrescrever trabalho existente.

Não presumir que uma tarefa esteja autorizada
apenas porque aparece como próxima no STATUS.md.

Ao encerrar sua atuação, informar:

- O que foi executado.
- Os arquivos afetados.
- Os testes realizados.
- Os resultados obtidos.
- Os impedimentos encontrados.
- O estado final do repositório.
- As atividades pendentes.
- As decisões humanas necessárias.

## 14. Autoridade humana

Project Owner é o responsável
pelas aprovações humanas do projeto.

Os agentes podem propor, analisar, implementar,
testar e revisar dentro do escopo autorizado.

Os agentes não podem aprovar por conta própria:

- Mudanças normativas.
- Alterações arquiteturais.
- Expansões de escopo.
- Exceções de segurança.
- Gates de implementação.
- Integrações que dependam de aprovação humana.
- Liberação de versões.

Quando uma decisão humana for necessária,
interromper a atividade correspondente
e apresentar as informações para deliberação.