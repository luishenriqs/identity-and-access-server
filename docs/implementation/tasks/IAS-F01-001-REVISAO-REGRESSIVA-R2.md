# IAS — Revisão Técnica Independente Regressiva Fechada R2 do Plano Executivo `IAS-EX-F01-001`

**Tarefa Normativa:** `IAS-BL-F01-001 — Parser e schema de configuração estática`  
**Plano Executivo Revisado (Saneado):** `IAS-EX-F01-001-v0.2.0-proposta.md` (`v0.2.0-proposta`, data `2026-11-19`)  
**Caminho Exato Inspecionado (v0.2.0):** `/mnt/c/Users/developer/Downloads/IAS-EX-F01-001-v0.2.0-proposta.md` (`18.136` bytes, `126` linhas)  
**SHA-256 do Plano v0.2.0:** `b69be4d12b523c1e297f7f757d24812765f6bdfca887bfb816508f2e602848f6`  
**Plano Executivo Anterior (v0.1.0):** `/mnt/c/Users/developer/Downloads/IAS-EX-F01-001-v0.1.0-proposta.md` (`14.842` bytes, `115` linhas)  
**SHA-256 do Plano v0.1.0:** `a18eecde29351ef24d5266076e35c9891b1020a388f91f5c732aed7776938bc4`  
**Parecer Independente R1 Base:** `/mnt/c/Users/developer/Downloads/IAS-F01-001-REVISAO-INDEPENDENTE-R1.md` (`34.202` bytes)  
**SHA-256 do Parecer R1:** `2ec027541093bb5df6831b6953ff3aa3bf0dcb8665508af8117cebfdc29102ac`  
**Ordem / Prompt de Revisão R2 Inspecionado:** `/mnt/c/Users/developer/Downloads/IAS-F01-001-PROMPT-REVISAO-REGRESSIVA-R2.md` (`4.229` bytes, `44` linhas)  
**SHA-256 do Prompt R2:** `f7938843e671bdaf4ff1b05f5a1c12206dce48c1fed36e6e6407ac1fc7afd1c7`  
**Revisor Técnico Independente:** Antigravity / Gemini  
**Data da Revisão:** `2026-11-19`  
**Modo de Operação:** Regressão documental fechada, estritamente somente leitura sobre o repositório, fontes normativas e insumos em `/mnt/c/Users/developer/Downloads/`.  
**Classificação do Artefato:** Parecer técnico independente regressivo R2 (cópia temporária de intercâmbio em `/mnt/c/Users/developer/Downloads/IAS-F01-001-REVISAO-REGRESSIVA-R2.md`; destino persistente previsto após governança: `docs/implementation/tasks/IAS-F01-001-REVISAO-REGRESSIVA-R2.md`).

---

## 1. Revalidação da Baseline Git, Hashes e Escopo do Diff (`v0.1.0` $\rightarrow$ `v0.2.0`)

### 1.1 Conferência Criptográfica dos Insumos em `/mnt/c/Users/developer/Downloads/`

Todos os quatro arquivos de entrada foram localizados e seus digests SHA-256 coincidem bit a bit com os valores especificados na Ordem R2:

| Artefato | Caminho | Tamanho (bytes) | SHA-256 Verificado | Status |
|---|---|---:|---|---|
| Plano base (`v0.1.0`) | `/mnt/c/Users/developer/Downloads/IAS-EX-F01-001-v0.1.0-proposta.md` | `14.842` | `a18eecde29351ef24d5266076e35c9891b1020a388f91f5c732aed7776938bc4` | Intacto (inalterado) |
| Parecer R1 | `/mnt/c/Users/developer/Downloads/IAS-F01-001-REVISAO-INDEPENDENTE-R1.md` | `34.202` | `2ec027541093bb5df6831b6953ff3aa3bf0dcb8665508af8117cebfdc29102ac` | Intacto (inalterado) |
| Plano saneado (`v0.2.0`) | `/mnt/c/Users/developer/Downloads/IAS-EX-F01-001-v0.2.0-proposta.md` | `18.136` | `b69be4d12b523c1e297f7f757d24812765f6bdfca887bfb816508f2e602848f6` | Inspecionado integralmente |
| Ordem ativa R2 | `/mnt/c/Users/developer/Downloads/IAS-F01-001-PROMPT-REVISAO-REGRESSIVA-R2.md` | `4.229` | `f7938843e671bdaf4ff1b05f5a1c12206dce48c1fed36e6e6407ac1fc7afd1c7` | Inspecionado integralmente |

### 1.2 Revalidação do Estado do Repositório Git (`/home/developer/projects/identity-and-access-server`)

Comandos executados sem tocar em refs ou worktrees (`git status -sb`, `git rev-parse HEAD origin/main main`, `git worktree list`):

- **`origin/main`:** `b352fa28ea775580ce280b47cb4816faa15e2b96` (idêntico à baseline auditada na R1; Gate F00 homologado em `docs/implementation/STATUS.md` e `docs/implementation/gates/F00/IAS-F00-GATE-ENCERRAMENTO.md`).
- **Checkout primária:** `chore/ias-bl-f00-002-static-quality`, `HEAD` `228307f2b142d89fc5790debe5eeb626da49af0a`, com as mesmas 4 deleções locais e os mesmos 3 arquivos untracked da F00.
- **Ref local `main`:** `849a974767a711f5583f107018052d3f802ac472`.
- **Worktrees:** 7 registros em `/tmp/ias-f00-*` marcados `prunable`, integralmente preservados.

### 1.3 Resumo do Diff Unificado (`diff -u v0.1.0 v0.2.0`)

O diff entre `v0.1.0-proposta` (115 linhas) e `v0.2.0-proposta` (126 linhas) é cirúrgico e restrito exclusivamente ao endereçamento dos quatro achados da R1 (`IAS-F01-001-REV-001` a `004`) e metadados de revisão:

1. **Cabeçalho e Histórico (linhas 3–15):** Atualização da versão para `0.2.0-proposta`, destino persistente `docs/implementation/tasks/IAS-EX-F01-001-v0.2.0-proposta.md` e subseção `Histórico da revisão` registrando o escopo exato do saneamento (`REV-001` a `REV-004`).
2. **Seção 2, Invariante 6 (linha 37):** Explicitação dos quatro estados de presença/proveniência por folha (`none`/`omitted`, `default`, `file`, `override`), aplicação de `default` somente às 13 folhas com default explícito, manutenção de folhas sem default omitidas como `none`/`omitted` até eventual override autorizado, exigência estrutural imediata de `schema_version == "1"`, aceitação estrutural de objetos intermediários conhecidos ausentes ou `{}` sem sintetizar valores de folhas obrigatórias, e distinção entre aprovação estrutural (`F01-001`) e configuração operacionalmente válida (`F01-002`).
3. **Seção 4, Documentação/evidências operacionais (linha 63):** Inclusão explícita da atualização de `docs/implementation/STATUS.md` no marco operacional aplicável.
4. **Seção 5, Abordagem técnica (linhas 68–69):**
   - Item 1: modelo tipado para as 31 propriedades com presença/proveniência por folha (`none`/`omitted`, `default`, `file`, `override`), inclusive quando o objeto intermediário está ausente ou `{}`.
   - Item 2: adoção de `int64` para propriedades `integer`, rejeição de overflow via `strconv.ParseInt` (base 10, 64 bits), e gramática decimal inteira `^-?(0|[1-9][0-9]*)$` sem ponto ou expoente.
5. **Seção 6, Testes e critérios de aceite (linhas 83, 90, 93, 95):**
   - `P05`: verificação de proveniência `none/default/file/override` e objetos conhecidos ausentes ou `{}` preservando folhas sem default como `none`.
   - `N07` e `N10`: inclusão de literal fora da gramática inteira e overflow de `int64`.
   - `REG01`: inclusão explícita de **`sh scripts/evidence.sh unit`**.
6. **Seção 7.1, Estratégia de rollback (linhas 109–113):** Adição da subseção formal de rollback pré-merge, pós-merge (`git revert` em PR próprio) e ausência de impacto SQL/banco.
7. **Seções 8 e 9 (linhas 115–126):** Atualização do estado para aguardar revisão regressiva R2 e padronização do nome único do parecer `docs/implementation/tasks/IAS-F01-001-REVISAO-INDEPENDENTE-R1.md`.

---

## 2. Matriz de Fechamento dos Achados da R1 (`IAS-F01-001-REV-001` a `004`)

| ID do Achado R1 | Severidade Original | Status na R2 | Trecho Correspondente na `v0.2.0-proposta` | Contraprova e Verificação de Conformidade Normativa |
|---|---|---|---|---|
| **`IAS-F01-001-REV-001`** | **MINOR** | **RESOLVIDO** | **§2 item 6 (linha 37):** *"Toda propriedade folha do catálogo possui presença e proveniência lógicas explícitas: `none`/`omitted` (ausente sem default e sem override), `default`, `file` ou `override`. Aplicar `default` somente às 13 folhas com default explícito quando omitidas no arquivo; não converter `null` em ausência. Folhas sem default omitidas permanecem em `none`/`omitted` até eventual override permitido; a obrigatoriedade por modo e a verificação semântica de `instance.name` e `instance.configuration_revision` pertencem à F01-002. `schema_version` é exceção estrutural: presença e valor exato `"1"` são exigidos na F01-001 antes de defaults e overrides. Objetos intermediários conhecidos ausentes ou expressos como `{}` são aceitos estruturalmente, sem sintetizar valores de folhas obrigatórias e sem transformar ausência em valor vazio; objetos desconhecidos continuam rejeitados. Assim, um JSON contendo apenas `schema_version` pode passar pela etapa estrutural F01-001, mas não constitui configuração operacional válida até F01-002."*<br>**§5 item 1 (linha 68)** e **§6 `P05` (linha 83)**. | **Contraprova Normativa (`11 §3.2`, `§3.7`, `§3.7.2`, `§3.7.4`):**<br>1. `11 §3.2` e `§3.7.2` exigem que o parser verifique sintaxe, `schema_version` (`"1"`), propriedades desconhecidas e tipos presentes **antes** de defaults e overrides, deixando *"validar obrigatoriedade, faixas e combinações da configuração efetiva"* para a etapa após overrides (`11 §3.7.2`, linha 294).<br>2. Se `{"schema_version": "1"}` ou `{"schema_version": "1", "instance": {}, "proxy": {}}` for submetido ao parser estrutural (`F01-001`):<br>- `schema_version` está presente e vale `"1"` (`SourceFile`);<br>- as 13 folhas com default (ex.: `proxy.trusted_cidrs = []`, `proxy.header = "none"`, `tokens.human_ttl_seconds = 600`, etc.) recebem `SourceDefault`;<br>- as 17 folhas sem default (incluindo `instance.name` e `instance.configuration_revision`) **não** recebem string vazia sintetizada como se tivessem vindo do arquivo: permanecem marcadas com `SourceNone`/`omitted` (ou `SourceOverride` se supridas por uma das 20 variáveis `IAS_CFG__*`).<br>3. **Garantia de segurança:** Como `F01-001` não declara prontidão operacional nem inicia `serve`/`migrate`, e preserva explicitamente `SourceNone` para todas as folhas obrigatórias não supridas, nenhuma configuração operacionalmente incompleta pode passar por `F01-002` como válida. O comportamento é 100% compatível com `11 §3.7` (*"Objetos opcionais ausentes recebem somente os defaults documentados. Objetos obrigatórios não são sintetizados"*). |
| **`IAS-F01-001-REV-002`** | **MINOR** | **RESOLVIDO** | **§5 item 2 (linha 69):** *"Para propriedades do tipo `integer`, adotar `int64` como representação Go estável e rejeitar overflow via conversão estrita (`strconv.ParseInt`, base 10, 64 bits). Exigir token JSON numérico na gramática decimal inteira `^-?(0|[1-9][0-9]*)$`, sem ponto ou expoente; `01` e `+1` são JSON inválido, e `-0` pode ser representado como zero sem criar exigência semântica nova. Faixas, valores mínimos e combinações são responsabilidade de F01-002."*<br>**§6 `N07` (linha 90)** e **`N10` (linha 93)**. | **Contraprova Normativa (`11 §3.7.1`):**<br>1. Qualquer token numérico com ponto (`600.0`) ou expoente (`6e2`, `1E3`) falha na regex `^-?(0|[1-9][0-9]*)$`.<br>2. Qualquer inteiro decimal que exceda os limites de 64 bits com sinal (`< -9223372036854775808` ou `> 9223372036854775807`, ex.: `99999999999999999999999999999`) falha deterministicamente em `strconv.ParseInt(s, 10, 64)` (`strconv.ErrRange`), tanto no arquivo JSON (`N07`) quanto nos overrides `IAS_CFG__*` (`N10`).<br>3. Números inteiros válidos em `int64` mas fora da faixa de negócio (ex.: `0` ou `-5` para `max_connections`) são decodificados como `int64` em `F01-001` e rejeitados pelas regras de domínio/faixa em `F01-002`, preservando a fronteira entre as tarefas sem antecipar `F01-002`. |
| **`IAS-F01-001-REV-003`** | **MINOR** | **RESOLVIDO** | **§4 (linha 63):** *"registro do item em `docs/implementation/tasks/IAS-BL-F01-001.md`, atualização de `docs/implementation/STATUS.md` no marco operacional aplicável e arquivos de evidência em `evidence/F01/IAS-BL-F01-001/<SHA>/`..."*<br>**§6 `REG01` (linha 95):** *"`go test -race ./...`, formatação, vet, `sh scripts/quality.sh` e **`sh scripts/evidence.sh unit`**; scripts originais não modificados; evidências geradas sob `evidence/F01/IAS-BL-F01-001/<SHA>/` com inventário verificável"*<br>**§7.1 (linhas 109–113):** Subseção completa de *Estratégia de rollback*. | **Contraprova Normativa e Operacional (`14 §20–21`, `15 §§4.2, 9.1, 12`, `AGENTS.md §§6, 9, 11`):**<br>1. `docs/implementation/STATUS.md` está agora devidamente autorizado no inventário documental.<br>2. A esteira homologada na F00-004 (`sh scripts/evidence.sh unit`) está explicitamente vinculada a `REG01`.<br>3. A estratégia de rollback cobre os cenários pré-merge (isolamento de worktree/branch sem tocar na checkout primária) e pós-merge (`git revert` em PR dedicado, sem `reset --hard` ou force push), constatando a ausência de impacto em banco/migrations. |
| **`IAS-F01-001-REV-004`** | **EDITORIAL** | **RESOLVIDO** | **§9 (linha 126):** *"Destino de artefatos: plano persistente `docs/implementation/tasks/IAS-EX-F01-001-v0.2.0-proposta.md`; parecer de revisão persistente proposto `docs/implementation/tasks/IAS-F01-001-REVISAO-INDEPENDENTE-R1.md`; qualquer rascunho temporário pode residir em `C:\Users\developer\Downloads` (`/mnt/c/Users/developer/Downloads/`)."* | Nome do parecer R1 uniformizado para `IAS-F01-001-REVISAO-INDEPENDENTE-R1.md`, distinguindo com clareza a cópia temporária em Downloads e o destino persistente no repositório. |

---

## 3. Verificação de Ausência de Regressões e Preservação de Fronteiras

A inspeção integral de `IAS-EX-F01-001-v0.2.0-proposta.md` confirma que o saneamento **não introduziu nenhuma regressão**:

1. **Change Budget Inalterado (§4):** Mantido o limite estrito de até **5 arquivos `.go`** exclusivamente dentro de `internal/config/`, zero novas dependências externas (`go.mod` e `go.sum` intocados), e nenhuma modificação em `cmd/ias/main.go`, `internal/clock/*`, `internal/testutil/*` ou `scripts/*`.
2. **Catálogo Normativo Intacto (§2 item 1):** Mantidas as **31 propriedades folha**, **11 imutáveis**, **20 passíveis de override** via `IAS_CFG__*` e **13 defaults explícitos** conforme a tabela literal de `11 §3.7.1`.
3. **Fronteira com `F01-002` e `F01-003` Preservada (§3):**
   - Nenhuma validação de faixa semântica, formato de URI/IP/CIDR, regra cruzada (`tls` vs `trusted_proxy`, `absolute > idle`), obrigatoriedade por modo operacional ou renderização de diagnóstico (`F01-002`) foi antecipada.
   - Nenhuma leitura de variável apontada por `env:NOME`, abertura de arquivo apontado por `file:CAMINHO_ABSOLUTO` ou validação criptográfica Base64 de chaves HMAC (`F01-003`) foi antecipada.
4. **Proteção de Segredos e Isolamento Git (§2 itens 7–8, §4, §6 `SEC01`, §7, §7.1):**
   - Mantida a proibição de ecoar DSN, valores de campos ou conteúdo de variáveis em mensagens de erro (`SEC01`).
   - Mantida a exigência de trabalhar em branch/worktree isolada a partir do SHA remoto revalidado de `origin/main` (`b352fa28ea775580ce280b47cb4816faa15e2b96`), preservando integralmente a checkout primária e as worktrees antigas da F00.

---

## 4. Novos Achados na R2

- **Novos achados (`BLOCKER`, `MAJOR`, `MINOR` ou `EDITORIAL`):** **Nenhum (`0`).**

---

## 5. Parecer Conclusivo da Revisão Regressiva Fechada R2

- **Achados R1 (`IAS-F01-001-REV-001` a `IAS-F01-001-REV-004`):** **4 de 4 RESOLVIDOS**.
- **Achados `BLOCKER` em aberto:** **0**.
- **Achados `MAJOR` em aberto:** **0**.
- **Achados `MINOR` ou `EDITORIAL` em aberto:** **0**.

### Conclusão Formal: **SUFICIENTE PARA RECOMENDAÇÃO DE HOMOLOGAÇÃO HUMANA**

O plano executivo `IAS-EX-F01-001-v0.2.0-proposta.md` (SHA-256 `b69be4d12b523c1e297f7f757d24812765f6bdfca887bfb816508f2e602848f6`) encerrou integralmente todas as ressalvas da R1 sem introduzir regressões, desvios normativos ou expansão de escopo. O plano encontra-se tecnicamente apto e completo para ser submetido à deliberação e homologação humana (`TASK-READY` / designação de executor / `DEV-START`) por **Project Owner**.
