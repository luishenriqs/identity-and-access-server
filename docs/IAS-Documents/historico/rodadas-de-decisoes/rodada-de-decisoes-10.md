# IAS — Rodada de decisões para o documento 10

**Arquivo:** `rodada-de-decisoes-10.md`  
**Versão:** `0.1.0`  
**Data:** 2026-09-24  
**Estado:** decisões humanas registradas; consolidação preparatória para revisão e elaboração documental de `10-sessoes-tokens-e-reauth.md`  
**Alcance:** documentação, sem autorização de implementação, migrations, deploy ou declaração de validação executável.

## 1. Propósito e autoridade

Consolidar decisões explicitamente aprovadas nesta rodada e detalhamentos derivados dos documentos vigentes, distinguindo sua origem. O documento 09, versão 1.0.0 aprovada em 2026-09-24, libera a **elaboração documental** do 10. O documento 10 ainda não foi elaborado nem aprovado.

Fontes consultadas: `IAS-arquitetura-proposta.md` (base histórica); `00-decisoes-canônicas.md` v4.3.0; `01-requisitos-consolidados.md` v2.3.0; `02-casos-de-uso-e-atores.md` v2.1.1; `03-entidades-e-relacionamentos.md` v2.1.1; `04-estados-e-transicoes.md` v2.1.1; `05-modelo-de-autorizacao.md` v1.2.0; `06-arquitetura-e-integracoes.md` v1.1.1; `07-esquema-do-banco.md` v0.2.5; `08-contratos-da-api.md` v0.2.1; `09-seguranca-e-ameacas.md` v1.0.0. A precedência permanece `00 → 01 → documento especializado pertinente → documentos de planejamento → base histórica`. Esta rodada **não altera automaticamente** 00–09.

**Legenda:** H = escolha humana explícita nesta conversa; D = derivação proposta a partir de fontes aprovadas, sujeita a confirmação de coerência na revisão de 10; E = regra já estabelecida nos documentos anteriores. Não atribuir aprovação humana às linhas D.

## 2. Decisões humanas aprovadas

### 10-Q01 — Desabilitação de credencial [H]

Quando a credencial da conta passa de `active` para `disabled`, revogar imediatamente todas as sessões ativas dessa conta e suas famílias de refresh no mesmo efeito seguro. Impedir novo login e renovação. Tokens de acesso já emitidos podem permanecer tecnicamente aceitos pela validação local da aplicação consumidora até seu `exp`: introspecção não integra a V1. Auditoria é obrigatória. Esta regra fecha a reserva de 04 §3, §6 e §8 e de 09 §37; o catálogo externo usa `credential_disabled` em Q07. Não equiparar essa transição à desabilitação da própria conta.

### 10-Q02 — Faixas temporais configuráveis [H]

Configuração por instância só nos intervalos fechados abaixo. Defaults preexistentes são preservados; valores acima do teto não são permitidos. Unidade expressa em tempo real; políticas de validação e provisionamento serão especificadas no 10/11.

| Parâmetro | Padrão | Mínimo | Máximo |
|---|---:|---:|---:|
| Access token humano | 10 min | 5 min | 15 min |
| Sessão normal: inatividade | 30 dias | 1 dia | 30 dias |
| Sessão normal: limite absoluto | 90 dias | 7 dias | 90 dias |
| Sessão administrativa: inatividade | 12 h | 30 min | 12 h |
| Sessão administrativa: limite absoluto | 7 dias | 1 h | 7 dias |
| Token de serviço | 5 min | 1 min | 10 min |

A duração administrativa absoluta configurada deve ser maior que a duração administrativa de inatividade configurada quando necessária para criar sessão válida; o mesmo vale à normal. A verificação da consistência entre parâmetros ocorre na configuração, antes do uso. Limites de sessão simultânea e clock skew aprovados não são alterados aqui.

### 10-Q07 — Catálogo público de `revocation_reason` [H]

Enum fechado para a representação contratual de sessão revogada:

```text
logout
administrative_revocation
account_disabled
credential_disabled
credential_compromised
password_changed
password_replaced
authorization_reduced
session_limit_exceeded
refresh_reuse_detected
security_event
```

`revocation_reason = null` enquanto `revoked_at = null`; ambos preenchidos em revogação. Expiração temporal derivada não inventa uma revogação. O 10 definirá a tabela de mapeamento das transições existentes para esses valores, distinguindo `password_changed` da mudança própria preservadora da sessão autora e `password_replaced` da substituição administrativa. Não inventar outros valores, sinônimos ou categorias no contrato 08 sem revisão correspondente. O motivo persistido da família deve corresponder à causa da revogação da sessão quando ambas são revogadas no mesmo evento; a aplicação exata do enum à tabela de família deve ser compatibilizada com 07/10.

### 10-Q12 — Retenção da cadeia de refresh [H]

Preservar membros e digests consumidos necessários à detecção de reutilização enquanto sessão/família puder produzir efeitos. Após revogação ou expiração definitiva da sessão/família, manter esses registros por **30 dias**; depois ficam elegíveis para purga controlada. Retenção operacional da cadeia não se confunde com retenção de auditoria. A purga não pode reabrir sessão/família, apagar evidência exigida por outro prazo ou violar vínculos de sucessão/FKs; detalhar protocolo de limpeza e interação com 12 antes da implementação. A expiração temporal é suficiente para iniciar a contagem sem fabricar `revoked_at`.

### 10-Q14–Q16 — Ciclo de vida e concorrência da prova CSRF [H]

- Login cria a prova inicial vinculada à nova sessão.
- Refresh bem-sucedido gera nova prova; a anterior permanece válida por **até 30 segundos**, exclusivamente como sobreposição técnica.
- Alteração autenticada da própria senha gera nova prova; a antiga obedece à mesma sobreposição.
- `POST /v1/auth/csrf`, com cookie e `Origin` válidos conforme 08, emite nova prova vinculada à sessão e substitui a atual com a mesma sobreposição. Não exige prova prévia, não emite access token nem rotaciona refresh.
- Logout, revogação e expiração da sessão tornam todas as provas inutilizáveis imediatamente, inclusive durante sobreposição.
- A sobreposição não autoriza múltiplas provas permanentes, não amplia a janela de concorrência de refresh de cinco segundos e não substitui validação de `Origin`, sessão e cookie.

**Regra de segurança para abas concorrentes:** nenhuma emissão deve recriar ou prolongar indefinidamente uma prova já substituída; cada substituição deve encerrar o período da antecessora até 30 segundos depois, e sessões encerradas não aceitam provas. O 10 deve especificar atomicidade/ordenação de emissões e como o cliente coordena e distribui a prova corrente entre abas; pedidos concorrentes já em voo podem usar uma prova anterior somente no período permitido. Uma terceira emissão antes de terminar a sobreposição anterior não pode acumular três provas válidas; preservar, no máximo, a corrente e sua antecessora imediata.

**Incompatibilidade física identificada:** 07 §8.3 prevê `session_csrf_states(session_id PRIMARY KEY, proof_digest, created_at, rotated_at)` com **um único digest por sessão**. A sobreposição escolhida exige validar temporariamente dois digests. O 09 §16.5 já exige confronto formal com 07 nessa hipótese. Assim, esta rodada registra a política de produto aprovada, **não aprova por inferência um novo schema**. Antes da implementação, o 10 deve propor representação persistida compartilhada entre réplicas, alteração explícita de 07 e migration correspondente, com revisão de invariantes, índices, limpeza e concorrência. Permanecem SHA-256 sem truncamento, entropia CSPRNG de pelo menos 256 bits e vínculo à sessão definidos em 09 §16.4. A decisão de política não autoriza implementar o esquema atual como se suportasse sobreposição.

## 3. Regras anteriores e derivações para o 10

| ID | Classe | Resultado para especificação do 10 | Fundamento/limite |
|---|---|---|---|
| 10-Q03 | D | Na admissão e em refresh válido, `idle_expires_at = min(instante efetivo + idle_timeout_da_categoria, absolute_expires_at)`; `last_used_at` acompanha a renovação; nunca estender `absolute_expires_at`. | 04 §6; 07 §6.1 e §9. Reavaliar prazos sob lock próximo ao commit. |
| 10-Q04 | D | `expires_at` do novo membro não deve ultrapassar o limite absoluto da sessão; especificar como `min(idle_expires_at vigente após o efeito, absolute_expires_at)`, estritamente posterior à emissão. | 07 §6.3 e §9. Se a expiração própria de membro prejudicar recuperação de sessão ativa, revisar essa derivação no 10 antes de fixá-la. |
| 10-Q05 | D | Se ambos os prazos vencerem, ambos impedem uso; para uma **única causa exibida** de expiração, preferir limite absoluto quando `agora >= absolute_expires_at`, senão inatividade. Não escrever `revocation_reason` apenas pela expiração. | 04 §6 reserva a precedência de apresentação ao 10; esta escolha editorial não muda aptidão. |
| 10-Q06 | E | Para selecionar a sessão mais antiga: `created_at ASC, id ASC`; ao exceder simultaneamente subteto administrativo e teto geral, selecionar no conjunto administrativo. | 07 §6.1 e 04 §6. |
| 10-Q08 | E/D | Predecessor consumido apresentado dentro da janela técnica: `409 refresh_conflict`, sem novo sucessor, segredo ou revogação apenas pela concorrência; fora da janela, reuse confirmado contém sessão e família e audita. | 04 §8; 08 §14.2; 09 §16. |
| 10-Q09 | D | Usar instante de consumo confirmado como início da janela; diferença `<= 5 segundos` classifica conflito; `> 5 segundos` segue contenção por reuse. O 10 deve fixar relógio compartilhado/instante sob lock e tratar limites de transação, sem ampliar cinco segundos. | 04 §8. |
| 10-Q10 | E | Commit de refresh com resposta perdida: não reconstruir nem reenviar segredo vencedor; no máximo uma recuperação controlada prevista em 08; se cookie predecessor já consumido, `refresh_conflict` e, sem artefato utilizável, novo login. | 07 §9; 08 §14.2 e §28.5. |
| 10-Q11 | E | Mudança própria de senha confirmada mantém sessão autora somente com novo membro; outras sessões revogadas. Resposta perdida não desfaz a senha nem reemite segredo; sem sucessor disponível, novo login com a nova senha. | 04 §6/§8; 07 §9; 08 contratos de senha. |
| 10-Q13 | D, condicionado | Para refresh CSPRNG de ≥256 bits, **propor** `SHA-256(bytes do token opaco)` integral, digest de 32 bytes persistido em `refresh_tokens.digest`; decodificação do formato de transporte determinística, lookup por digest e comparação adequada. Não aplicar algoritmo de senha humana a segredo aleatório de alta entropia. | 07 §6.3 exige tamanho/algoritmo definidos em 09, mas o 09 consultado especifica expressamente SHA-256 da **prova CSRF**, não fixa com igual clareza o digest de refresh. Portanto esta linha é detalhamento técnico **a validar explicitamente em 10**, sem atribuir aprovação prévia a 09 ou alterar 07 silenciosamente. |
| 10-Q17 | E/D | `POST /v1/auth/csrf` entrega apenas nova prova para a sessão e contexto explicitamente selecionados, validando cookie e `Origin`, sem exigir prova prévia, sem access token ou novo refresh; aplica Q14–Q16 e sua limitação física. | 08 §14.5; 09 §16.4–16.5. |
| 10-Q18 | E | Reautenticação por escopo e introspecção são futuras, fora da V1: descrever fronteira sem conceder grant, endpoint, estado ou fluxo implementável na V1. | 00/01 e especializações 06–09. |

As linhas D são inferências transparentes para elaboração e revisão do 10; **não são decisões humanas novas**. Onde uma inferência exigir mudança física ou contratual, prevalece o gate da seção 4.

## 4. Pontos de compatibilização e gate

1. **CSRF/07:** a sobreposição aprovada exige representação física revisada. O 10 deve explicitar a solução e identificar a revisão necessária em 07; nenhum código/migration é autorizado nesta rodada.
2. **Catálogo/08:** o enum aprovado de `revocation_reason` especializa o campo `string|null` existente; a versão contratual consolidada de 08 deve receber referência/enum antes de implementação pública, sem renomear o campo.
3. **Digest de refresh:** Q13 é proposta técnica condicionada a revisão do 10, sobretudo diante da referência de 07 a algoritmo aprovado em 09. Se a revisão considerar isso uma escolha normativa de segurança, obter aprovação humana expressa antes de fixar o algoritmo ou revisar documentos de maior autoridade.
4. **Retenção/12:** operacionalizar purga dos digests após 30 dias do encerramento, sem antecipar regras de auditoria, anonimização ou descarte de outras tabelas reservadas a 12.
5. **Valores de configuração/11:** validar intervalos e coerência na configuração/provisionamento; padrão aprovado não significa aceitar parâmetros inválidos em runtime.
6. **Validação posterior/13:** testar concorrência entre abas e réplicas, refresh e CSRF, perda de resposta, fronteira exata de cinco e trinta segundos, revogação concorrente, rollback, retenção e transações; nenhuma dessas provas foi executada nesta rodada.

**Gate de continuidade:** as cinco escolhas humanas desta rodada estão registradas e permitem elaborar a **proposta documental do 10**, com as dependências acima visíveis. A aprovação do 10 e eventual sincronização de 07/08/09 dependem de revisão posterior. Não extrapolar esta autorização para implementação.
