# Relatório de sincronização documental — IAS

**Data:** 2026-09-25

**Natureza:** relatório da execução e da conferência documental local. Não é aprovação do pacote nem parecer independente substitutivo.

## A. Parecer sobre os achados

| Achado | Opinião | Fundamentação e tratamento |
|---|---|---|
| IAS-REV-GLOBAL-001 | Concordo | A linha CSRF singular de 07 não representava a política humana de corrente/antecessora. Layout proposto e invariantes incorporados em 07; segurança sincronizada em 09; remissões atualizadas em 10. |
| IAS-REV-GLOBAL-002 | Concordo | 10-Q01 já havia encerrado Q46; faltava propagação. Incorporada em 01–09, incluindo explicitamente a operação contratada em 08 §17.2. |
| IAS-REV-GLOBAL-003 | Concordo | A decisão pública Q07 precisava ser autocontida no contrato. Os onze valores constam de 08 §34.2, com nulabilidade e semântica preservadas. |
| IAS-REV-GLOBAL-004 | Concordo | SHA-256 de refresh precisava constar da segurança e da remissão física. Incorporado como proposta especializada em 07/09, sem nova decisão humana independente ou conversão para HMAC. |
| IAS-REV-GLOBAL-005 | Concordo | Fontes de Q02 em 01 e rastreabilidade formal DEC-015/022 de INT-004 em 02 estavam incompletas. Corrigidas sem alterar a hierarquia normativa. |

**Parecer complementar sobre refresh — concordo.** O 08 §§14.2/28.5 afirmava reconhecimento de concorrência legítima, incompatível com a limitação explicitada em 10 §6.2. A correção descreve reapresentação de membro consumido, ainda identificável e sujeito às demais guardas, dentro da janela técnica contada de `consumed_at`. Preserva `409 refresh_conflict`, rota, payload, não emissão/reemissão de artefatos, contenção posterior e limite de uma tentativa de recuperação. A janela não comprova legitimidade.

A busca própria encontrou a mesma promessa no critério de aceite de `IAS-UC-AUTH-002` e referências ambíguas em 03 §16.4, 04 §8 e 06 §12. Foram alinhadas, sem nova política. É correção semântica contratual/comportamental sob o mesmo gate, não mudança de códigos ou operação.

O documento-base estava disponível localmente e foi lido integralmente. Seu confronto, registrado em 10 §14.8, não identificou contradição que exigisse alteração de 00: a base deixa a estratégia completa de refresh em aberto (§35), enquanto IAS-DEC-008/029/032 a especializam. A base não promete reconhecimento de legitimidade por tempo. Conceitos futuros de introspecção/reautenticação permanecem fora da V1 pela delimitação posterior de IAS-DEC-026. A limitação declarada pelo revisor, que não recebeu a base, não é omitida nem atribuída retroativamente como verificação sua.

**Último parecer — ajuste pontual:** concordo com a precisão solicitada em 04 §8. A tabela passou a dizer “não revogar somente por essa reapresentação dentro da janela técnica”; o restante da linha e a política foram preservados. 04 avança para 2.3.2-proposta; 10 para 0.4.2-proposta apenas por rastreabilidade/inventário. O documento-base integral foi incluído no arquivo ZIP de revisão final, com 00–10, rodada 10, este relatório e manifesto SHA-256. A conferência independente da base permanece pendente; sua inclusão não equivale à aprovação.

## B. Arquivos alterados

As versões anteriores abaixo são as encontradas no início desta execução, inclusive alterações locais preexistentes. Todas as versões finais permanecem propostas; aprovações e changelogs históricos foram preservados.

| Arquivo | Versão anterior | Nova versão | Status | Motivo |
|---|---|---|---|---|
| 01-requisitos-consolidados.md | 2.4.0-proposta | 2.5.0-proposta | Proposta; revisão/aprovação pendentes | Q01 e fontes Q01/Q02 |
| 02-casos-de-uso-e-atores.md | 2.2.0-proposta | 2.3.1-proposta | Proposta; revisão/aprovação pendentes | CRED-003, rastreabilidade INT-004 e critério de refresh |
| 03-entidades-e-relacionamentos.md | 2.1.1 | 2.2.1-proposta | Proposta; revisão/aprovação pendentes | Q01, matrizes, histórico e classificação de refresh |
| 04-estados-e-transicoes.md | 2.2.0-proposta | 2.3.2-proposta | Proposta; revisão/aprovação pendentes | Efeitos Q01 e classificação técnica de refresh |
| 05-modelo-de-autorizacao.md | 1.2.0 | 1.3.0-proposta | Proposta; revisão/aprovação pendentes | Q46 encerrada; autoridade preservada |
| 06-arquitetura-e-integracoes.md | 1.2.0-proposta | 1.3.1-proposta | Proposta; revisão/aprovação pendentes | Transação Q01 e classificação de retry |
| 07-esquema-do-banco.md | 0.2.5 | 0.3.0-proposta | Proposta; revisão/aprovação pendentes | Layout CSRF, Q01 transacional e digest proposto |
| 08-contratos-da-api.md | 0.3.0-proposta | 0.4.1-proposta | Proposta; revisão/aprovação pendentes | Q01/Q07 e semântica pública de refresh |
| 09-seguranca-e-ameacas.md | 1.1.0-proposta | 1.2.0-proposta | Proposta; revisão/aprovação pendentes | CSRF, Q01, digest e risco de replay rápido |
| 10-sessoes-tokens-e-reauth.md | 0.3.0-proposta | 0.4.2-proposta | Proposta; revisão/aprovação pendentes | Inventário, gate, pareceres e confronto da base |

Este relatório é um artefato adicional da entrega, sem alterar a hierarquia ou criar política. As versões intermediárias produzidas antes do parecer complementar permanecem registradas nos changelogs pertinentes.

## C. Arquivos preservados

- `00-decisoes-canônicas.md`, v4.3.0: preservado byte a byte; delegações existentes são suficientes, inclusive para TTL.
- `historico/IAS-arquitetura-proposta.md`: fonte histórica subordinada, conferida e não reescrita.
- `historico/rodada-autorizacao-2026-09/rodada-de-decisoes-10.md`, v0.1.0: deliberações e classificações originais preservadas, sem atribuição retroativa de decisões.
- Demais documentos históricos, README, planejamento e quaisquer arquivos fora dos dez documentos e deste relatório: não alterados nesta execução.
- Os pareceres e o arquivo de instruções fornecidos pelo usuário foram apenas lidos.

## D. Q01

Revisados e sincronizados explicitamente **01, 02, 03, 04, 05, 06, 07, 08 e 09**. A transição administrativa da credencial de senha `active → disabled` revoga todas as sessões ativas da conta, normais e administrativas, e famílias correspondentes; impede login/refresh; confirma auditoria no mesmo efeito PostgreSQL; não altera `account_status`. JWT anterior pode continuar aceito localmente até `exp`. Motivos e guardas de `compromised` continuam distintos.

Não restou reserva vigente declarando essa escolha aberta. Ocorrências antigas permanecem identificadas como históricas: 01 §24; 02 changelog/§26; 03 §27.4; 04 §§19–20; 05 changelog/§16.4; 06 §§36–37; 09 §42. Os relatos da entrega anterior REV-10-009/010 e os registros da rodada 10 também preservam o marco de sua época. A incorporação atual não recebe aprovação por herança.

## E. Q07

08 §34.2 contém o enum completo e autocontido: `logout`, `administrative_revocation`, `account_disabled`, `credential_disabled`, `credential_compromised`, `password_changed`, `password_replaced`, `authorization_reduced`, `session_limit_exceeded`, `refresh_reuse_detected`, `security_event`.

`revoked_at` e `revocation_reason` continuam required/nullable, ambos nulos ou preenchidos. Expiração temporal não preenche o par. `security_event` não é fallback genérico. Remissões da listagem, critérios e rastreabilidade foram atualizados.

## F. CSRF

07 §§3.1/8.3 documentam uma linha de `session_csrf_states` por sessão com `session_id`, `proof_digest`, `previous_proof_digest`, `created_at`, `rotated_at` e `previous_valid_until`.

Corrente obrigatória; antecessora imediata e prazo conjuntamente nulos/presentes; digests SHA-256 integrais de 32 bytes; quando houver antecessora, `rotated_at IS NOT NULL` e `rotated_at < previous_valid_until <= rotated_at + 30 segundos`. Terceira emissão descarta a mais antiga. Logout, revogação e expiração invalidam ambas. A ordem global de locks foi preservada literalmente.

09 preserva CSPRNG >=256 bits, vínculo à sessão, **comparação em tempo constante apropriada**, Origin obrigatório e a distinção de CSRF frente a autenticação e proteção contra XSS. Nenhuma migration foi criada como artefato de implementação ou executada; nenhum DDL foi executado.

## G. Digest de refresh

07 §6.3, 09 §18 e 10 §5 estão coerentes: `SHA-256(bytes_do_refresh_token)`, bytes exatos decodificados deterministicamente, digest integral de **32 bytes** em `refresh_tokens.digest` (`bytea NOT NULL`). Somente digest persistido; `UNIQUE(digest)`, lookup e constraints existentes preservados.

Segredo de refresh CSPRNG >=256 bits permite essa construção proposta; senha humana continua **Argon2id**. A escolha permanece especialização técnica sujeita à aprovação integral coordenada, sem decisão humana independente ou alteração das outras finalidades HMAC.

## H. TTL de serviço

Preservados: padrão **5 minutos**, mínimo **1**, máximo **10**; `expires_in` informa o TTL emitido em segundos, **60..600**, padrão **300**. Clock skew separado. As seções relevantes e a linha do schema ServiceTokenResponse foram comparadas com o estado anterior à execução e permaneceram intactas.

## I. Decisões humanas

**Nenhuma nova decisão humana foi necessária.** Não houve bloqueio por versão posterior ou contradição material com 00. Q05, Q09, `absolute_timeout > idle_timeout` e SHA-256 de refresh continuam especializações propostas, com sua autoridade preservada. Aprovação humana coordenada das versões exatas ainda é necessária, após nova revisão independente; não foi presumida.

## J. Validação

Foram realizadas leitura integral das fontes exigidas, buscas cruzadas, confronto dos dois pareceres, revisão de `git diff` por arquivo e comparação incremental com cópias anteriores às edições. Conferidos metadados, versões exatas no inventário de 10, changelogs anteriores, IDs formais, rotas/métodos, enum, TTL, invariantes CSRF e distinções de autoridade/histórico.

Comparações documentais confirmaram preservação literal da ordem global de locks, constraints de refresh, blocos SQL ilustrativos existentes, política de 10 §6.2, política de senha e anexo histórico integral do 09. A verificação de diff considerou os dois espaços finais intencionais usados como quebras de linha Markdown. Nenhum resultado é evidência de execução do sistema.

**Não foram executados:** testes de aplicação, migrations, build, banco, runtime ou deploy. Não foram feitos commit, push, merge ou tag. Alterações locais preexistentes foram preservadas.

Solicita-se **nova revisão técnica independente do ChatGPT**, incluindo o documento-base e as versões exatas de 01–10, antes de qualquer aprovação humana coordenada.

**Pacote documental preparado para nova revisão técnica global.**

**Não aprovado automaticamente.**

**Não autorizado para implementação.**
