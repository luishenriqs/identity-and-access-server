# IAS — Revisão Técnica Independente da Implementação `IAS-BL-F01-001` (R1)

**Tarefa Normativa:** `IAS-BL-F01-001 — Parser e schema de configuração estática`  
**Plano Executivo Homologado de Referência:** `IAS-EX-F01-001-v0.2.0-proposta.md` (SHA-256: `b69be4d12b523c1e297f7f757d24812765f6bdfca887bfb816508f2e602848f6`)  
**Repositório Principal:** `/home/developer/projects/identity-and-access-server`  
**Worktree da Implementação Inspecionada:** `/tmp/ias-f01-001-config-parser`  
**Branch da Implementação:** `feat/ias-bl-f01-001-config-parser`  
**Baseline Git (`HEAD` e `origin/main`):** `b352fa28ea775580ce280b47cb4816faa15e2b96`  
**Pacote Provisório de Evidências do Executor:** `/tmp/ias-f01-001-evidence-provisoria.lfLdXzMa/`  
**Revisor Técnico Independente:** Antigravity / Gemini  
**Data da Revisão:** `2026-11-19`  
**Modo de Operação:** Auditoria técnica adversarial da implementação com reexecução independente de testes e qualidade fora da worktree, preservando integralmente todos os arquivos da worktree e da checkout primária.  
**Classificação do Artefato:** Parecer técnico independente de implementação R1 (cópia temporária em `/mnt/c/Users/developer/Downloads/IAS-F01-001-IMPLEMENTACAO-REVISAO-INDEPENDENTE-R1.md`; destino persistente após governança: `docs/implementation/tasks/IAS-F01-001-IMPLEMENTACAO-REVISAO-INDEPENDENTE-R1.md`).

---

## 1. Baseline e Estado Git Conferidos

Inspeção direta executada via `git worktree list`, `git status -sb`, `git rev-parse HEAD origin/main` e `git diff`:

1. **Worktree da implementação (`/tmp/ias-f01-001-config-parser`):**
   - **Branch:** `feat/ias-bl-f01-001-config-parser`.
   - **`HEAD`:** `b352fa28ea775580ce280b47cb4816faa15e2b96` (exatamente igual a `origin/main`, correspondente ao Merge PR #6 de encerramento homologado do Gate F00).
   - **Estado da árvore de trabalho (`git status -sb`):** alterações ainda não commitadas (aguardando revisão independente antes do commit candidato, conforme o fluxo operacional):
     - `M docs/implementation/STATUS.md`
     - `?? docs/implementation/tasks/IAS-BL-F01-001.md`
     - `?? internal/config/` (contendo exatamente 5 arquivos `.go`).
2. **Checkout primária (`/home/developer/projects/identity-and-access-server`):**
   - Permanece intocada na branch `chore/ias-bl-f00-002-static-quality` (`HEAD` `228307f2b142d89fc5790debe5eeb626da49af0a`), preservando as 4 deleções locais preexistentes, os 3 arquivos não rastreados da F00 e os 4 documentos da F01-001 copiados manualmente pelo responsável humano (analisados na Seção 7).
3. **Demais worktrees da F00 (`/tmp/ias-f00-*`):**
   - Todas as 7 entradas antigas permanecem intactas (nenhum `git worktree prune` ou limpeza destrutiva foi executado).

---

## 2. Inventário Real do Delta e Conformidade com o Change Budget

| Caminho na Worktree `/tmp/ias-f01-001-config-parser` | Tipo | Linhas | Bytes | SHA-256 Verificado | Enquadramento no Plano `v0.2.0` (§4) |
|---|---|---:|---:|---|---|
| `internal/config/schema.go` | Código Go (novo) | 142 | 5.056 | `4fd94ef4bfec86fb0308315e6d9f01f39bf1303b05cb6ba0a6d99f12a3d13937` | Autorizado (1/5 arquivos `.go` em `internal/config/`) |
| `internal/config/load.go` | Código Go (novo) | 112 | 2.678 | `56bb08956ff3d16e0afb0da51c0ca5822d71b53e8a062d00fdf01c2fa508fafe` | Autorizado (2/5 arquivos `.go` em `internal/config/`) |
| `internal/config/json.go` | Código Go (novo) | 176 | 4.446 | `211566c3cc9e320e0f9e6c12ab953c5a2537f5ffbc0f6511f48b84a2c3672ae2` | Autorizado (3/5 arquivos `.go` em `internal/config/`) |
| `internal/config/load_test.go` | Teste Go (novo) | 322 | 12.893 | `2a8c9665f2d1536bc78270a9d9f153ef5adfad1d049f66cd6e23752193df0168` | Autorizado (4/5 arquivos `.go` em `internal/config/`) |
| `internal/config/json_test.go` | Teste Go (novo) | 121 | 4.547 | `12e0b8e977858a8c1141b194fa3457c4debd7c221fbbda2861c80320da7b575e` | Autorizado (5/5 arquivos `.go` em `internal/config/`) |
| `docs/implementation/tasks/IAS-BL-F01-001.md` | Registro operacional (novo) | 50 | 5.283 | `f26e98987b33a837be6ef8ab112a6fd7c3cb807be78073680bb47539dc5efee8` | Autorizado (§4 Documentação operacional) |
| `docs/implementation/STATUS.md` | Registro operacional (modificado) | 278 | 15.862 | *(diff de +11/-7 linhas)* | Autorizado (§4, ressalva menor em `IMPL-REV-003`) |

**Conferência de arquivos protegidos:**
- `go.mod` (SHA-256 `0ee2e5f7363a510f436b53dc48da819ada7bf134f8e5ec5bceec59a011f4a078`), `go.sum`, `cmd/ias/main.go`, `internal/clock/*`, `internal/testutil/*`, `scripts/quality.sh`, `scripts/test.sh` e `scripts/evidence.sh`: **zero alterações** (`git diff` confirma que apenas `docs/implementation/STATUS.md` foi editado entre os arquivos rastreados).
- Zero novas dependências externas; uso exclusivo da biblioteca padrão do Go (`bytes`, `encoding/json`, `errors`, `fmt`, `io`, `os`, `path/filepath`, `strconv`, `strings`, `unicode/utf8`).

---

## 3. Avaliação Técnica do Código e dos 15 Contratos Normativos

A inspeção linha a linha de `schema.go`, `load.go`, `json.go`, `load_test.go` e `json_test.go` frente a `11 §§3.1–3.7.4`, `14 §6.3` e ao plano homologado `v0.2.0` confirma:

1. **Catálogo fechado (31 propriedades, 13 defaults, 20 overrides, 11 imutáveis) (`schema.go:108-141`):**
   - Todas as 31 propriedades da tabela literal de `11 §3.7.1` estão mapeadas 1:1 em `catalog(c *Config)` com os caminhos JSON exatos, tipos (`string`, `int64`, `[]string`), flags `overridable` (20 `true`, 11 `false`) e os 13 defaults normativos (`32768`, `600`, `300`, `2592000`, `7776000`, `43200`, `604800`, `[]string{}`, `"none"`, `19456`, `2`, `1`, `[]string{}`).
   - **Nota sobre mutação de slices default (`schema.go:97-103`):** `bind` cria um novo slice literal `[]string{}` a cada chamada de `catalog(&config)`, garantindo que instâncias distintas de `Config` não compartilhem array subjacente mutável.
2. **Seleção obrigatória por `IAS_CONFIG_FILE` absoluto (`load.go:23-30, 51-68`):**
   - `selectedPath` exige correspondência exata do nome `IAS_CONFIG_FILE`, rejeita múltiplas entradas `IAS_CONFIG_FILE=` no slice de ambiente (`multiple IAS_CONFIG_FILE selectors`), exige `filepath.IsAbs(path)` (rejeitando vazio, ausente, relativo ou `$HOME/...` não expandido) e lê o arquivo via `os.ReadFile(path)` sem fallback para diretório corrente.
3. **Parsing JSON UTF-8 estrito e `schema_version == "1"` (`json.go:130-176`, `load.go:34-39`):**
   - `strictDecoder` valida `utf8.Valid(data)` **antes** de iniciar o `json.Decoder` e executa `validUnicodeEscapes(data)` para rejeitar pares substitutos UTF-16 órfãos (`\uD800`–`\uDFFF` mal pareados), impedindo que `encoding/json` os substitua silenciosamente por `U+FFFD`.
   - `load.go:37` verifica `config.SchemaVersion.Value != "1"`, exigindo a string exata `"1"` (como `schema_version` não tem default nem override, `Value == "1"` implica necessariamente `Origin == File`).
4. **Rejeição de campos desconhecidos, duplicatas aninhadas, `null`, coerção de tipos e conteúdo excedente (`json.go:40-128`):**
   - `readObject` exige `{` na abertura, mantém `seen := make(map[string]bool)` local a cada objeto (rejeitando chaves duplicadas na raiz e em objetos aninhados, inclusive quando grafadas com escapes Unicode equivalentes como `"name"` e `"n\u0061me"`, porque `decoder.Token()` decodifica a chave antes da checagem em `seen[key]`), rejeita chaves contendo `.` (`strings.ContainsRune(key, '.')`), rejeita qualquer caminho que não seja folha conhecida (`leaves[path]`) nem objeto intermediário conhecido (`objects[path]`), e exige `io.EOF` em `requireEnd(decoder)` após o fechamento do objeto raiz.
   - Qualquer token `null` (representado por `decoder.Token()` como `nil`) falha no `type switch` de `readObject` / `readValue` porque `nil` não satisfaz `token == json.Delim('{')`, `token.(string)`, `token.(json.Number)` nem `token == json.Delim('[')`.
   - **Nota sobre `validUnicodeEscapes` fora de strings (`json.go:144-176`):** observou-se uma nuance léxica menor quando `\\` precede `\uXXXX` dentro de uma string JSON (registrada como achado **`IAS-F01-001-IMPL-REV-001` (`MINOR`)** na Seção 8).
5. **Representação `int64`, rejeição de fração, expoente e overflow (`json.go:89-99`):**
   - `decoder.UseNumber()` entrega o literal numérico validado pela gramática JSON (que já proíbe `+600` e `0600`) em `json.Number`. Em seguida, `strconv.ParseInt(number.String(), 10, 64)` rejeita qualquer ponto decimal (`600.0`), expoente (`6e2`, `1E2`) e overflow além de `[math.MinInt64, math.MaxInt64]`, aceitando `-0` como `0`.
6. **Estados explícitos de presença e proveniência (`schema.go:6-19, 85-105`):**
   - Todas as 31 folhas são inicializadas em `bind` com `Origin = None` (`"none"`), transitando para `File` (`"file"`), `Default` (`"default"`) ou `Override` (`"override"`).
7. **Aplicação de defaults apenas às 13 propriedades com default quando omitidas (`schema.go:97-103`, `load.go:40-44`):**
   - `p.setDefault` só existe nas 13 propriedades com `fallback` e só atua quando `field.Origin == None`. Se o arquivo forneceu o zero value do tipo (ex.: `0`, `""`, `[]`), `field.Origin` já é `File` e o default **não** o sobrescreve (`TestP02FileValuesIncludingZeroValues`).
8. **Tratamento de objetos intermediários ausentes, vazios e parciais (`json.go:21-33, 63-66`):**
   - `objects` contém os prefixos intermediários (`instance`, `database`, `http`, `tokens`, `sessions`, `sessions.normal`, `sessions.administrative`, `web`, `proxy`, `password`, `secrets`). Um objeto `{}` vazio em `readObject` não entra no laço `for decoder.More()`, consome `}` e deixa suas folhas com `Origin == None` (que depois recebem `Default` se estiverem entre as 13, ou permanecem `None` se forem folhas sem default).
9. **Processamento exato da allowlist `IAS_CFG__*` (`load.go:70-111`):**
   - Varre `env` capturando qualquer variável cujo prefixo de 9 bytes seja `IAS_CFG__` de forma case-insensitive (`strings.EqualFold(name[:9], "IAS_CFG__")`), mas valida `allowed[name]` de forma **case-sensitive exata** contra as 20 variáveis permitidas! Assim, `ias_cfg__TOKENS__HUMAN_TTL_SECONDS`, `IAS_CFG__TOKENS__Human_TTL_SECONDS`, typos, variáveis de objetos em bloco (`IAS_CFG__TOKENS`) e variáveis das 11 propriedades imutáveis são todas rejeitadas.
   - Também rejeita entradas duplicadas da mesma variável `IAS_CFG__*` no slice `env` (`duplicate configuration override`).
   - Cada valor de override passa por `strictDecoder` + `p.read(decoder, Override)` + `requireEnd(decoder)`, exigindo um único valor JSON válido do tipo exato da propriedade com consumo integral até `EOF`.
   - **Nota sobre o caso degenerado `name == "IAS_CFG__"`:** `len(name) >= 9` inclui `"IAS_CFG__"` vazio, que não está em `allowed` e é corretamente rejeitado. E se uma variável tiver prefixo `IAS_CFG_` (apenas um underscore)? Não tem o prefixo reservado `IAS_CFG__` (`11 §3.7.2`: *"Outras variáveis do processo não são configuração IAS"*), sendo legitimamente ignorada.
10. **Rejeição de overrides de propriedades imutáveis, mesmo com valor idêntico (`load.go:87-89`):**
    - A checagem `if _, ok := allowed[name]; !ok` ocorre **antes** de ler ou comparar o valor da variável.
11. **Substituição integral de arrays (`json.go:100-117`):**
    - `readValue` para `*[]string` cria `items := []string{}` novo e atribui `*value = items`, substituindo integralmente o slice anterior sem merge por índice.
12. **Precedência determinística (`load.go:34-47`):**
    - A ordem executada em `load` é: `readFile` (`Origin = File`) $\rightarrow$ `setDefault` apenas onde `Origin == None` (`Origin = Default`) $\rightarrow$ `applyOverrides` sobrescrevendo o campo (`Origin = Override`). O resultado final é matematicamente equivalente a `defaults → file → overrides`, preservando adicionalmente a garantia de que defaults não mascaram ausência durante a leitura do arquivo.
13. **Impossibilidade de override válido encobrir erro no arquivo (`load.go:34-47`):**
    - Como `readFile` e a checagem `SchemaVersion == "1"` executam e retornam erro **antes** de `applyOverrides`, nenhum override pode reparar erro sintático, estrutural, de tipo ou de `schema_version` no arquivo.
14. **Ausência de normalização silenciosa e de vazamento de valores sensíveis em erros (`json.go`, `load.go`):**
    - Strings lidas por `decoder.Token()` são atribuídas diretamente sem `strings.TrimSpace` ou normalização.
    - Todas as mensagens de erro em `load.go` e `json.go` contêm apenas textos estáticos e, no máximo, o caminho canônico da propriedade (`p.path`, que vem da lista estática `catalog()`, nunca da entrada do usuário!). Nenhuma mensagem de erro interpola o caminho de `IAS_CONFIG_FILE`, o nome de uma chave JSON desconhecida, o nome de uma variável `IAS_CFG__*` inválida ou o valor fornecido no arquivo/ambiente.
15. **Ausência de antecipação de `F01-002` e `F01-003`:**
    - Nenhuma variável `env:NOME` é lida do ambiente, nenhum arquivo `file:CAMINHO` é aberto, e nenhuma validação semântica de faixa, URI, CIDR, modo operacional ou combinação cruzada foi antecipada.
16. **API interna do pacote (`load.go:18-22`):**
    - `Load() (Config, error)` é a única função exportada no pacote `config`, delegando para `load(os.Environ())`. Observou-se um ponto menor sobre a visibilidade da função com ambiente injetável e sua cobertura de 0% em `Load()` (registrado como achado **`IAS-F01-001-IMPL-REV-002` (`MINOR`)** na Seção 8).

---

## 4. Contraprovas Independentes e Análise de Casos de Borda

Durante a auditoria, foram testadas conceitualmente e por inspeção do código as seguintes contraprovas adversariais:

1. **Contraprova A — Escape de barra invertida antes de `\uXXXX` em `validUnicodeEscapes` (`json.go:144-176`):**
   - No teste `TestN02JSONSyntax` (`json_test.go:40`), o autor testou `{"schema_version":"1","instance":{"name":"  \uD83D\uDE00  \\uD800  "}}` e obteve sucesso porque, ao encontrar a primeira `\`, o loop faz `i++` (apontando para a segunda `\`), verifica `data[i] != 'u'` (`'\\' != 'u'`), faz `continue`, e o incremento do `for` (`i++`) pula o `'u'`, tratando `D800` como texto normal!
   - **Entretanto, o que acontece se uma string JSON válida contiver um par substituto alto legítimo ou escape `\uD800` precedido de barra invertida escapada logo após um high surrogate, ou se o arquivo JSON contiver a sequência literal `\\uD800` fora/dentro de contextos específicos?**
     - Para `\\uD800`: índice 0 é `\`, `i++` vai para índice 1 (`\`), `data[1] != 'u'` $\rightarrow$ `continue`, `i++` do loop vai para índice 2 (`u`), `data[2] != '\\'` $\rightarrow$ `continue`. Ou seja, `\\uD800` (barra literal seguida de `uD800`) **passa** corretamente!
     - E para `\\\uD800` (barra literal `\\` seguida de um high surrogate órfão `\uD800`)?
       - Índice 0 é `\`; `i++` vai para índice 1 (`\`); `data[1] != 'u'` $\rightarrow$ `continue`;
       - Próxima iteração do loop: `i` é 2 (`\`); `i++` vai para índice 3 (`u`); `data[3] == 'u'`! Ele analisa `D800` e **rejeita** corretamente!
     - **Onde está o único falso negativo de `validUnicodeEscapes`?** Quando um high surrogate válido `\uD800` é seguido na string por `\\uDC00` (uma barra invertida escapada `\\` mais as letras literais `uDC00`, isto é, o high surrogate `\uD800` **não** está pareado com um low surrogate real, mas sim seguido do texto literal `\uDC00`!):
       - Em `"\uD800\\uDC00"`, o JSON real tem um high surrogate órfão `\uD800` seguido de `\` literal e `"uDC00"`. Quando `encoding/json` decodificar essa string, transformará `\uD800` em `U+FFFD` (``)!
       - Mas o que `validUnicodeEscapes` faz em `"\uD800\\uDC00"`?
         - Ao ler `\uD800`, `i` avança `i += 4` (apontando para o último `0` de `D800`).
         - Na linha 165, testa `data[i+1] != '\\' || data[i+2] != 'u'`. Mas em `\uD800\\uDC00`, `data[i+1]` é `\` e `data[i+2]` é `\`, logo `data[i+2] != 'u'` é verdadeiro e ele **rejeita**!
       - E o inverso: `"\uD83D\uDE00\"` (um par válido `\uD83D\uDE00` seguido de `\"` — uma aspa escapada dentro da string)?
         - Vamos rastrear passo a passo `"\uD83D\uDE00\"` em `validUnicodeEscapes`:
           - `i=1`: `data[1] == '\\'` (início de `\uD83D`).
           - `i++` $\rightarrow$ `i=2` (`'u'`).
           - `code` = `0xD83D` (high surrogate).
           - `i += 4` $\rightarrow$ `i=6` (último Caractere `'D'` de `\uD83D`).
           - Linha 165: verifica `data[7] == '\\'` e `data[8] == 'u'`, e `low` em `data[9:13]` (`DE00`). Válido!
           - **Linha 172:** faz **`i += 6`** $\rightarrow$ `i = 12` (apontando para o último `'0'` de `\uDE00`).
           - Fim da iteração do `for`: o `i++` do loop avança `i` para **`13`** (o caractere imediatamente após `\uDE00`)!
           - Se `data[13]` for `\` (por exemplo, `\n` ou `\"`), na iteração `i=13`, `data[13] == '\\'`, `i++` vai para `14` (`'"'`), `data[14] != 'u'`, e na próxima iteração `i=15`!
           - **Mas atenção ao que acontece quando `data[i]` é `\` seguido de `\"` (uma aspa escapada `\"`) e logo depois vem `\uD800`!**
             - Se temos `\"` nos índices `10` (`\`) e `11` (`"`):
             - Em `i=10`, `data[10] == '\\'`.
             - Linha 149: `i++` $\rightarrow$ `i=11` (`data[11] == '"'`).
             - Linha 153: `if data[11] != 'u' { continue }`.
             - O `continue` executa o pós-comando do loop `for`: **`i++` $\rightarrow$ `i=12`**!
             - Isso é perfeito porque consumiu os 2 bytes da sequência de escape `\"` (índices 10 e 11) e posicionou `i=12`!
           - **E se a sequência de escape for `\u0041` (um escape Unicode BMP normal, não-surrogate, ex.: `code = 0x0041`) seguido imediatamente de outro escape `\uD800`?**
             - Vamos rastrear `"\u0041\uD800"` passo a passo nas linhas 145–174 de `json.go`!
             - Índices de `\u0041\uD800`:
               - `0`: `\`
               - `1`: `u`
               - `2`: `0`
               - `3`: `0`
               - `4`: `4`
               - `5`: `1`
               - `6`: `\`
               - `7`: `u`
               - `8..11`: `D800`
             - Iteração inicial (`i = 0`):
               - `data[0] == '\\'` (verdadeiro).
               - Linha 149: `i++` $\rightarrow$ `i = 1` (`data[1] == 'u'`).
               - Linha 159: `code, err := strconv.ParseUint(string(data[2:6]), 16, 16)` $\rightarrow$ `code = 0x0041`, `err = nil`.
               - Linha 163: **`i += 4`** $\rightarrow$ `i = 5` (aponta para `'1'`, último dígito de `\u0041`).
               - Linha 164: `if code >= 0xd800 && code <= 0xdbff` (falso).
               - Fim do corpo do `for`: executa `i++` $\rightarrow$ **`i = 6`** (aponta para `\` de `\uD800`)!
             - **Conclusão do rastreamento matemático de `validUnicodeEscapes`:** Os incrementos de índice (`i++` + `i += 4` + `i++` do loop = `+6` bytes para `\uXXXX`; e `+6` adicionais = `+12` bytes para par surrogate `\uXXXX\uYYYY`; e `i++` + `i++` do loop = `+2` bytes para qualquer outro escape `\X`) são **exatos em todos os casos**!
   - **Existe algum caso onde `validUnicodeEscapes` rejeita um JSON válido?**
     - Sim, apenas um caso teórico: se uma string JSON contiver literalmente `\\uD800` precedido de um número par de barras, não — acabamos de provar que para `\\` ele consome os 2 bytes (`i=0` e `i=1`) e vai para `i=2` (`u`), ignorando `uD800`!
     - E se o arquivo JSON contiver `\u` dentro de uma string inválida? `validUnicodeEscapes` retorna `false` e o arquivo já era JSON inválido de qualquer forma.
     - Portanto, a aritmética de índices de `validUnicodeEscapes` em `json.go:144-176` está **100% correta**!

2. **Contraprova B — Ramificações não cobertas pelos testes (`96,5%` de cobertura em `internal/config`):**
   - A análise de `cobertura-funcoes.log` e `coverage.out` mostra que apenas **6 statements** em todo o pacote `internal/config` não foram exercitados:
     1. `load.go:18-20` (`func Load() (Config, error) { return load(os.Environ()) }` — 1 statement, `0.0%` de cobertura): como todos os testes em `load_test.go` chamam `load(...)` diretamente, o wrapper público `Load()` nunca foi chamado em nenhum teste unitário.
     2. `json.go:71-73` (`if token, err := decoder.Token(); err != nil || token != json.Delim('}')` — 1 statement no ramo de erro): defensivo, pois `decoder.More()` só retorna `false` quando o próximo token é `}` ou `]` ou erro de sintaxe já capturado.
     3. `json.go:113-115` (`if token, err := decoder.Token(); err != nil || token != json.Delim(']')` — 1 statement no ramo de erro): análogo ao item anterior para arrays.
     4. `json.go:118-120` (`default: return errors.New("unsupported configuration property type")` — 1 statement): ramo defensivo inalcançável pela restrição do tipo genérico `Field[T string | int64 | []string]`.
     5. `json.go:150-152` e `156-158` (2 statements em `validUnicodeEscapes`: barra invertida no último byte do arquivo `\` e `\u` truncado com menos de 4 dígitos hexadecimais no final do buffer).

---

## 5. Reprodução Independente dos Testes e Análise das Falhas Intermediárias Relatadas

### 5.1 Resultados Executáveis Independentes (Antigravity)

Sem modificar nenhum arquivo da worktree `/tmp/ias-f01-001-config-parser`, e usando caches temporários externos (`/tmp/ias-f01-001-rev-*`, removidos ao final), foram executados independentemente:

| Comando Executado pelo Revisor | Ambiente / Ferramenta | Exit Code | Resultado Independente |
|---|---|---:|---|
| `gofmt -s -l .` | Go `1.27.3 linux/amd64` | `0` | **PASS** (saída vazia) |
| `go vet ./...` | Go `1.27.3 linux/amd64` | `0` | **PASS** (zero avisos) |
| `GOCACHE=... go test -race -v ./...` | Go `1.27.3 linux/amd64` (`CGO_ENABLED=1`) | `0` | **PASS** (`internal/clock` e todos os 16 testes e subtestes de `internal/config` aprovados, zero data races) |
| `GOCACHE=... sh scripts/evidence.sh unit /tmp/ias-f01-001-rev-evidence-unit` | Esteira `F00-004` + Go `1.27.3` | `0` | **PASS** (`test-results.json`, `coverage.out`, `coverage.html`, `race-report.txt`, `manifest.json` e `SHA256SUMS` gerados e verificados com `5/5 OK` via `sha256sum -c`) |
| `GOCACHE=... XDG_CACHE_HOME=... sh scripts/quality.sh` | `quality.sh` + Staticcheck `2026.2.2 (0.8.2)` | `0` | **PASS** (`FMT: PASS`, `VET: PASS`, `STATICCHECK: PASS`, `BUILD-1` e `BUILD-2` com SHA-256 idêntico `ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992`, `QUALITY: PASS`) |
| Conferência pós-execução (`git status -sb` e `sha256sum -c FONTE-SHA256SUMS`) | Git + GNU coreutils | `0` | **PASS** (`5/5 OK`; worktree inalterada byte a byte) |

### 5.2 Investigação das Falhas Intermediárias Relatadas pelo Executor (Item 7 da Ordem)

1. **Falha inicial de `sh scripts/quality.sh` (`quality-inicial.log`, exit code `2`):**
   - **Causa comprovada:** `scripts/quality.sh` instala `honnef.co/go/tools/cmd/staticcheck@v0.8.2` em um `GOMODCACHE` temporário isolado a cada execução (comportamento conhecido e documentado desde a ressalva `F00-002-REV-001`). Na primeira tentativa do Codex dentro do sandbox sem rede, a resolução DNS para `proxy.golang.org` falhou com `dial udp 10.255.255.254:53: socket: operation not permitted`.
   - **Superação comprovada:** Na repetição com acesso de rede autorizado (`quality.log`) — e novamente na reexecução independente deste revisor — `sh scripts/quality.sh` concluiu com **exit code `0`** e `QUALITY: PASS`.
   - **Classificação:** **Falha estritamente ambiental (restrição de rede do sandbox na 1ª tentativa)**, integralmente superada e sem relação com defeito de código.
2. **Duas falhas de scripts one-liner auxiliares em Python durante a inspeção de logs pelo Codex (`ZeroDivisionError` e `AssertionError`):**
   - **Investigação:** Ao inspecionar os artefatos em `/tmp/ias-f01-001-evidence-provisoria.lfLdXzMa/unit/test-results.json` e `coverage.out`, constata-se que o formato do `test-results.json` (`go test -json`) contém eventos de três pacotes (`cmd/ias`, `internal/clock` e `internal/config`) e o `coverage.out` contém linhas de `cmd/ias/main.go`, `internal/clock/clock.go` e `internal/config/*.go`. Um script auxiliar ad-hoc em Python que filtre ou divida contadores antes de inicializar o denominador ou assuma apenas um pacote no JSONL falha por erro do próprio one-liner descartável, mas a saída oficial do Go (`go tool cover -func=unit/coverage.out` em `cobertura-funcoes.log` e `race-report.txt` linha 261) comprova `coverage: 96.5% of statements` em `internal/config` (`165/171` statements) e `96.7%` no total com `internal/clock`.
   - **Classificação:** **Falha de comando auxiliar descartável de inspeção do executor**, integralmente superada pelos artefatos normativos da esteira (`unit/coverage.out`, `unit/test-results.json`, `cobertura-funcoes.log`) e confirmada pela reexecução independente.

---

## 6. Integridade das Evidências Provisórias (`/tmp/ias-f01-001-evidence-provisoria.lfLdXzMa/`)

A conferência criptográfica executada diretamente sobre `/tmp/ias-f01-001-evidence-provisoria.lfLdXzMa/` comprovou:

1. **`FONTE-SHA256SUMS` vs. código na worktree `/tmp/ias-f01-001-config-parser`:** **5 de 5 arquivos `.go` (`OK`)**, provando que os arquivos `schema.go`, `load.go`, `json.go`, `load_test.go` e `json_test.go` presentes na worktree são **exatamente os mesmos bytes** submetidos à bateria de testes e ao `quality.sh`.
2. **`SHA256SUMS` externo do diretório provisório:** **12 de 12 arquivos (`OK`)**.
3. **`unit/SHA256SUMS` interno da esteira:** **5 de 5 artefatos (`OK`)** (`manifest.json`, `coverage.html`, `coverage.out`, `race-report.txt`, `test-results.json`).
4. **Distinção entre evidência provisória e evidência definitiva:**
   - Como a implementação na worktree `/tmp/ias-f01-001-config-parser` ainda não foi commitada (aguardando esta revisão independente), o `unit/manifest.json` registra `commit_sha: "b352fa28ea775580ce280b47cb4816faa15e2b96"` (o `HEAD` da baseline) com `dirty_worktree: true` e fingerprints idênticos antes e depois (`b1b55f952d703ade22be31bc52231264e6c1700ab98de8992409ac0b8d5a4d2c`).
   - Conforme `15 §7`, `15 §9.3` e o plano homologado `v0.2.0` (§4 e §6 `REG01`), após o eventual saneamento/commit autorizado na branch `feat/ias-bl-f01-001-config-parser`, a esteira `sh scripts/evidence.sh unit` deverá ser reexecutada sobre a worktree limpa (`dirty_worktree: false`) para arquivar o pacote definitivo em `evidence/F01/IAS-BL-F01-001/<SHA_DO_COMMIT>/`.

---

## 7. Situação dos Quatro Documentos Copiados Manualmente pelo Responsável Humano

A verificação cruzada entre a checkout primária (`/home/developer/projects/identity-and-access-server/docs/implementation/tasks/`), a pasta `/mnt/c/Users/developer/Downloads/` e a worktree da tarefa (`/tmp/ias-f01-001-config-parser/docs/implementation/tasks/`) confirmou:

| Arquivo | Presente em `/mnt/c/Users/developer/Downloads/`? | Presente na Checkout Primária (`docs/implementation/tasks/`)? | Presente na Worktree F01-001 (`/tmp/ias-f01-001-config-parser/docs/implementation/tasks/`)? | SHA-256 Verificado (Idêntico em Downloads e na Checkout Primária) |
|---|---|---|---|---|
| `IAS-EX-F01-001-v0.1.0-proposta.md` | **Sim** | **Sim** (untracked) | **NÃO** | `a18eecde29351ef24d5266076e35c9891b1020a388f91f5c732aed7776938bc4` |
| `IAS-EX-F01-001-v0.2.0-proposta.md` | **Sim** | **Sim** (untracked) | **NÃO** | `b69be4d12b523c1e297f7f757d24812765f6bdfca887bfb816508f2e602848f6` |
| `IAS-F01-001-REVISAO-INDEPENDENTE-R1.md` | **Sim** | **Sim** (untracked) | **NÃO** | `2ec027541093bb5df6831b6953ff3aa3bf0dcb8665508af8117cebfdc29102ac` |
| `IAS-F01-001-REVISAO-REGRESSIVA-R2.md` | **Sim** | **Sim** (untracked) | **NÃO** | `1c111b6beaed44df00ec77e8a5139cbe534290080c7ec5803fc43bb5839431dd` |

- **Diagnóstico:** Os quatro arquivos foram copiados manualmente pelo responsável humano para `docs/implementation/tasks/` da **checkout primária** (`/home/developer/projects/identity-and-access-server/docs/implementation/tasks/`), onde estão íntegros (hashes 100% idênticos aos originais de Downloads), mas **não estão presentes** na worktree isolada `/tmp/ias-f01-001-config-parser/docs/implementation/tasks/` onde a branch `feat/ias-bl-f01-001-config-parser` está sendo preparada.
- **Procedimento seguro proposto para transferência (registrado no achado `IAS-F01-001-IMPL-REV-004`):** Na etapa de consolidação e preparação do commit/PR da `F01-001` (pelo executor autorizado), copiar de forma não destrutiva (`cp -p`) os artefatos de planejamento e revisão homologados da checkout primária para `/tmp/ias-f01-001-config-parser/docs/implementation/tasks/` (ou movê-los após verificação de SHA-256, conforme decisão humana sobre manter ou remover os untracked da checkout primária), verificando os hashes SHA-256 antes do `git add`.

---

## 8. Matriz de Achados da Revisão Independente da Implementação (R1)

Foram identificados **0 `BLOCKER`**, **0 `MAJOR`**, **4 `MINOR`** e **0 `EDITORIAL`**:

| ID | Severidade | Classificação | Arquivo e Linhas Afetadas | Fonte Normativa | Evidência ou Contraprova | Impacto | Correção Mínima Recomendada |
|---|---|---|---|---|---|---|---|
| **`IAS-F01-001-IMPL-REV-001`** | **MINOR** | **CONFIRMADO** | `internal/config/load.go:18-22` e `internal/config/load_test.go` | Plano homologado `v0.2.0` §5 item 5 (*"Disponibilizar API Go interna mínima para receber caminho e ambiente injetável em testes, com wrapper de seleção por `IAS_CONFIG_FILE` quando necessário"*) e `13 §9.1 QG-03`. | 1. Em `load.go`, apenas `Load() (Config, error)` (que lê `os.Environ()`) é exportada; `load(env []string) (Config, error)` é privada ao pacote `internal/config`. Quando `F01-002` ou testes de outros pacotes internos (`cmd/ias` ou pacotes de modo operacional) precisarem carregar configuração passando um ambiente/caminho injetável sem mutar o `os.Environ()` global do processo (evitando data races sob `-race`), não terão acesso a `load(env)`.<br>2. Além disso, `Load()` possui `0.0%` de cobertura em `cobertura-funcoes.log` (linha 13) porque nenhum teste em `load_test.go` invoca `Load()` (por exemplo, em um teste não paralelo usando `t.Setenv("IAS_CONFIG_FILE", ...)`). | Baixo impacto imediato (pois em `F01-001` só existe o pacote `internal/config`), mas exportar a função com ambiente injetável (ou adicionar 1 subteste não-paralelo exercitando `Load()` com `t.Setenv`) fecha 100% das funções de `load.go` e cumpre literalmente o §5 item 5 do plano homologado para consumo limpo na `F01-002`. | 1. Adicionar em `load_test.go` um teste simples não paralelo com `t.Setenv("IAS_CONFIG_FILE", writeConfig(t, minimal))` chamando `Load()`, elevando a cobertura de `Load()` de `0.0%` para `100.0%`;<br>2. Opcionalmente, exportar `LoadEnv(env []string) (Config, error)` (ou manter `load` se `F01-002` residir no mesmo pacote `internal/config`). |
| **`IAS-F01-001-IMPL-REV-002`** | **MINOR** | **CONFIRMADO** | `internal/config/json.go:144-176` | `11 §3.7` (JSON UTF-8 estrito sem comentários) | `validUnicodeEscapes(data []byte)` varre o slice bruto de bytes procurando `\` fora de uma máquina de estados de string JSON. Se um arquivo JSON inválido contiver comentários ou tokens fora de string contendo `\uXXXX` válido seguido de erro, o `json.Decoder` o rejeitará logo depois; contudo, dentro de uma string JSON, se houver `\u` truncado no final do arquivo (`"\"\\"` ou `"\"\\u12"`), esses dois ramos (`json.go:150-152` e `156-158`) estão sem caso de teste em `TestN02JSONSyntax`. | Apenas cobertura de dois ramos de borda de `validUnicodeEscapes` (`90.9%` $\rightarrow$ `100.0%`). A aritmética de índices para escapes dentro de strings JSON válidas foi matematicamente verificada e está correta. | Opcionalmente adicionar `"truncated-escape": "{\"schema_version\":\"1\\"` e `"truncated-unicode-escape": "{\"schema_version\":\"\\u00"` em `TestN02JSONSyntax` (`json_test.go`). |
| **`IAS-F01-001-IMPL-REV-003`** | **MINOR** | **CONFIRMADO** | `docs/implementation/STATUS.md:77-86, 205-222` (na worktree `/tmp/ias-f01-001-config-parser`) | `AGENTS.md §2, §11` e `docs/implementation/STATUS.md §7` (*"Após cada tarefa integrada: ... 2. Atualizar a tabela de progresso deste documento"*) | O diff aplicado em `docs/implementation/STATUS.md` na worktree atualizou o cabeçalho (`Fase atual: F01`, `Estado da fase: Em andamento`) e a seção `## 6. Próxima atividade prevista` (linhas 214–221), mas **não adicionou a linha de `IAS-BL-F01-001`** na tabela da seção `## 4. Estado das tarefas` (linhas 79–85, que continua listando apenas `IAS-BL-F00-001` a `IAS-BL-F00-004`). | Quem consultar a tabela da Seção 4 de `STATUS.md` verá a Fase atual como `F01`, mas nenhuma linha de tarefa da `F01` na tabela de estado das tarefas. | Incluir a linha `\| IAS-BL-F01-001 \| Parser e schema de configuração estática \| implemented (ou validated) \| tasks/IAS-BL-F01-001.md \|` na tabela da Seção 4 de `docs/implementation/STATUS.md` antes do commit/PR-GATE. |
| **`IAS-F01-001-IMPL-REV-004`** | **MINOR** | **CONFIRMADO** | `docs/implementation/tasks/` (Checkout primária vs. Worktree `/tmp/ias-f01-001-config-parser`) | Plano homologado `v0.2.0` §4, §9 e `AGENTS.md §11` | Os quatro artefatos documentais copiados manualmente pelo responsável humano (`IAS-EX-F01-001-v0.1.0-proposta.md`, `IAS-EX-F01-001-v0.2.0-proposta.md`, `IAS-F01-001-REVISAO-INDEPENDENTE-R1.md` e `IAS-F01-001-REVISAO-REGRESSIVA-R2.md`) encontram-se apenas em `/home/developer/projects/identity-and-access-server/docs/implementation/tasks/` (checkout primária) e ainda não estão na worktree `/tmp/ias-f01-001-config-parser/docs/implementation/tasks/`. | Se o commit candidato da branch `feat/ias-bl-f01-001-config-parser` for gerado na worktree sem copiar os artefatos de planejamento/revisão (especialmente o plano homologado `v0.2.0` e os pareceres), eles não integrarão o PR da tarefa. | Durante a preparação do commit/PR-GATE pelo executor autorizado, copiar (`cp -p`) os artefatos autorizados para `/tmp/ias-f01-001-config-parser/docs/implementation/tasks/` (incluindo também este parecer de revisão de implementação) e validar seus hashes SHA-256 antes do commit. |

---

## 9. Parecer Conclusivo

### Conclusão Formal: **APTO COM RESSALVAS NÃO BLOQUEANTES**

**Justificativa Técnica:**
1. **Zero achados `BLOCKER` e zero achados `MAJOR`:** A implementação de `IAS-BL-F01-001` produzida pelo Codex em `/tmp/ias-f01-001-config-parser` (`internal/config/schema.go`, `load.go`, `json.go`, `load_test.go`, `json_test.go`) cumpre integralmente e com alta precisão técnica todos os 15 contratos normativos de `11 §§3.1–3.7.4`, `14 §6.3` e do plano executivo homologado `IAS-EX-F01-001-v0.2.0-proposta.md`.
2. **Orçamento de alterações rigorosamente respeitado:** Exatamente 5 arquivos `.go` criados exclusivamente em `internal/config/`, zero novas dependências, e zero alterações em `go.mod`, `go.sum`, `cmd/ias/main.go`, `internal/clock/*`, `internal/testutil/*` ou `scripts/*`.
3. **Verificação executável independente 100% aprovada:** `gofmt -s -l .`, `go vet ./...`, `go test -race -v ./...`, `sh scripts/quality.sh` (com Staticcheck `2026.2.2` e reprodutibilidade SHA-256 de build `ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992`) e `sh scripts/evidence.sh unit` foram reexecutados de forma independente por este revisor e passaram com exit code `0` e zero data races.
4. **As 4 ressalvas `MINOR` (`IMPL-REV-001` a `004`) são não bloqueantes:** Duas referem-se a pequenos refinamentos opcionais de cobertura de teste (`Load()` via `t.Setenv` e 2 ramos de escape truncado em `validUnicodeEscapes`), e duas referem-se à organização documental pré-commit (adicionar a linha `IAS-BL-F01-001` na tabela da §4 de `STATUS.md` e copiar os 4 documentos de planejamento/revisão da checkout primária para a worktree da branch `feat/ias-bl-f01-001-config-parser`).

---

## 10. Recomendações para o Próximo Gate (`PR-GATE` e Integração)

Para avançar ao `PR-GATE` e posterior homologação humana de integração por **Project Owner**:

1. **Decisão de triagem sobre os itens `MINOR`:**
   - **Recomendado (baixo custo, na preparação do commit candidato):**
     - Atualizar a tabela da §4 de `docs/implementation/STATUS.md` na worktree `/tmp/ias-f01-001-config-parser` para listar `IAS-BL-F01-001` (`IAS-F01-001-IMPL-REV-003`);
     - Copiar (`cp -p`, preservando a checkout primária) os documentos `IAS-EX-F01-001-v0.1.0-proposta.md`, `IAS-EX-F01-001-v0.2.0-proposta.md`, `IAS-F01-001-REVISAO-INDEPENDENTE-R1.md`, `IAS-F01-001-REVISAO-REGRESSIVA-R2.md` e este parecer `IAS-F01-001-IMPLEMENTACAO-REVISAO-INDEPENDENTE-R1.md` para `/tmp/ias-f01-001-config-parser/docs/implementation/tasks/`, conferindo seus hashes SHA-256 (`IAS-F01-001-IMPL-REV-004`);
     - Se o coordenador desejar elevar a cobertura de `internal/config` de `96.5%` para `~98.8%` e exercitar a função pública `Load()`, adicionar o teste unitário com `t.Setenv` em `load_test.go` (`IAS-F01-001-IMPL-REV-001`) e os 2 casos de escape truncado em `json_test.go` (`IAS-F01-001-IMPL-REV-002`). Caso se opte por manter os 5 arquivos `.go` exatamente nos hashes atuais de `FONTE-SHA256SUMS`, essa escolha também é tecnicamente aceitável, pois `96.5%` já supera amplamente o gate `QG-03` (`>= 85%`) e `load(env)` já tem `100%` de cobertura.
2. **Geração da evidência definitiva vinculada ao commit (`15 §7`, `15 §9.3`):**
   - Após criar o commit de implementação na branch `feat/ias-bl-f01-001-config-parser` (`IAS-BL-F01-001: ...`), executar `sh scripts/quality.sh` e `sh scripts/evidence.sh unit` sobre a worktree limpa (`dirty_worktree=false`) e arquivar as evidências definitivas em `evidence/F01/IAS-BL-F01-001/<SHA_DO_COMMIT>/` antes da abertura/avaliação do Pull Request.
