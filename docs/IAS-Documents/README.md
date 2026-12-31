# IAS — Identity and Access Server

Este diretório reúne a documentação normativa e técnica do projeto IAS (Identity and Access Server), organizada em uma sequência de documentos que cobre decisões canônicas, requisitos, atores, entidades, autorização, arquitetura, contratos, segurança e operação.

## Objetivo

Documentar a base de decisão do produto e da arquitetura da V1 do IAS, preservando a precedência documental e a rastreabilidade entre requisitos, decisões e implementação futura.

## Estrutura do repositório

### Documentos principais

1. [00-decisoes-canônicas.md](00-decisoes-canônicas.md) — decisões canônicas, hierarquia documental e estado vigente.
2. [01-requisitos-consolidados.md](01-requisitos-consolidados.md) — requisitos consolidados e decisões de produto.
3. [02-casos-de-uso-e-atores.md](02-casos-de-uso-e-atores.md) — casos de uso e atores da V1.
4. [03-entidades-e-relacionamentos.md](03-entidades-e-relacionamentos.md) — entidades, relacionamentos e domínio de dados.
5. [04-estados-e-transicoes.md](04-estados-e-transicoes.md) — estados e transições de contas, sessões e autorização.
6. [05-modelo-de-autorizacao.md](05-modelo-de-autorizacao.md) — modelo de autorização e capacidades.
7. [06-arquitetura-e-integracoes.md](06-arquitetura-e-integracoes.md) — arquitetura lógica, integrações e fronteiras de confiança.
8. [07-esquema-do-banco.md](07-esquema-do-banco.md) — esquema físico do banco e persistência.
9. [08-contratos-da-api.md](08-contratos-da-api.md) — contratos HTTP, payloads, erros e idempotência.
10. [09-seguranca-e-ameacas.md](09-seguranca-e-ameacas.md) — ameaças, controles, hardening e limites.
11. [10-sessoes-tokens-e-reauth.md](10-sessoes-tokens-e-reauth.md) — sessões, tokens, renovação e reautenticação.
12. [11-provisionamento-e-configuracao.md](11-provisionamento-e-configuracao.md) — provisionamento, bootstrap e configuração operacional.
13. [12-observabilidade-auditoria-e-retencao.md](12-observabilidade-auditoria-e-retencao.md) — auditoria, observabilidade e retenção.
14. [13-testes-e-validacao.md](13-testes-e-validacao.md) — estratégia de testes, planos de validação e critérios de evidência.
15. [14-backlog-por-fases.md](14-backlog-por-fases.md) — decomposição do backlog em fases, critérios de aceite e governança de transição.

### Histórico

- [historico/IAS-arquitetura-proposta.md](historico/IAS-arquitetura-proposta.md) — base histórica da proposta arquitetural.
- [historico/rodadas-de-decisoes](historico/rodadas-de-decisoes) — registro das rodadas de decisão, revisões e sincronizações documentais.

## Ordem recomendada de leitura

Para uma leitura em profundidade, siga esta ordem:

1. 00
2. 01
3. 02
4. 03
5. 04
6. 05
7. 06
8. 07
9. 08
10. 09
11. 10
12. 11
13. 12
14. 13
15. 14

## Observações de governança

- O documento [00-decisoes-canônicas.md](00-decisoes-canônicas.md) é a fonte de precedência.
- Os documentos especializados devem detalhar as decisões sem contradizê-las.
- O conteúdo do histórico serve para rastreabilidade, mas não substitui o estado vigente.
- A documentação presente é formal e normativa; ela não autoriza implementação, deploy ou validação executável por si só.

## Status do projeto

A documentação atual está em estado de baseline formal, com foco no escopo da V1 do IAS. O conjunto foi organizado para servir como linha de base para implementação, revisão técnica ou governança posterior.
