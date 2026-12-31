# IAS-BL-F00-002 — Parecer inicial — APROVADO COM RESSALVAS NÃO BLOQUEANTES

**Origem:** transcrição do texto do parecer Antigravity fornecido nesta conversa.

**Limite probatório:** a transcrição preserva o conteúdo textual recebido, mas não comprova identidade do autor, vínculo criptográfico com um SHA de código ou aprovação de PR. O relatório refere-se ao estado de implementação anterior aos commits de integração e deve ser confrontado com o SHA atual.

---

Parecer Técnico de Revisão Adversarial Independente — IAS-BL-F00-002
  Tarefa: IAS-BL-F00-002 — Configurar qualidade estática
  Plano de referência: docs/implementation/tasks/IAS-EX-F00-002-plano-executivo-v0.3-proposta.md (v0.3.0)
  Executor: Codex
  Revisor independente: Antigravity
  Branch inspecionada: chore/ias-bl-f00-002-static-quality (HEAD 36f89d2f3ecd8b66268b566fd95bcab73cb5a6f1)
  Estado operacional verificado: implemented
  │ Nota sobre fontes documentais (AGENTS.md §3): Os arquivos normativos externos (00-decisoes-canônicas.md, 01-requisitos-consolidados.md, 09-seguranca-
  │ e-ameacas.md, 13-testes-e-validacao.md, 14-backlog-por-fases.md e 15-plano-mestre-de-implementacao.md) não estão fisicamente presentes no filesystem
  │ deste ambiente WSL2. A revisão confrontou o código real de scripts/quality.sh, AGENTS.md, docs/implementation/STATUS.md e os requisitos normativos
  │ consolidados e rastreados no plano homologado docs/implementation/tasks/IAS-EX-F00-002-plano-executivo-v0.3-proposta.md (§§1, 3, 4–16).
  ──────
  ## A. Resumo executivo
  A implementação entregue em scripts/quality.sh atende aos requisitos funcionais, operacionais e de segurança do plano executivo homologado IAS-EX-F00-
  002 v0.3.0. O script é estritamente compatível com POSIX sh (dash -n e sh -n aprovados), aplica política fail-fast na ordem contratada (PREFLIGHT → FMT
  → VET → STATICCHECK → BUILD-1 → BUILD-2 → SHA256), preserva os códigos de saída originais das ferramentas nos diagnósticos e respeita integralmente a
  tabela de códigos de retorno (0 e 2–7), sem mascarar o primeiro erro quando a limpeza falha.
  A análise de segurança prioritária sobre chmod -R u+w "$resolved_root" confirmou que a operação é segura no contexto do Linux/GNU coreutils (ambiente
  de referência) e necessária para permitir a remoção do cache de módulos Go ($TMP_ROOT/mod), que é criado com permissões somente leitura (0555/0444) por
  go install. Contudo, em especificação POSIX estrita (chmod -R), links simbólicos encontrados durante a travessia recursiva têm as permissões do alvo
  alteradas caso não sejam suprimidas. Como o diretório temporário é criado com mktemp -d (0700) e populado exclusivamente por processos do próprio
  script, não há vetor explorável na execução atual, mas registrou-se recomendação não bloqueante de defesa em profundidade.
  Foram identificados 3 achados de severidade baixa (não bloqueantes), detalhados na Seção C.
  ──────
  ## B. Matriz de conformidade

    # │ Item de verificação                      │ Evidência examinada / reproduzida           │ Resultado │ Divergências / Observações
  ────┼──────────────────────────────────────────┼─────────────────────────────────────────────┼───────────┼─────────────────────────────────────────────
    1 │ Conformidade integral com o plano        │ Comparação linha a linha entre              │ CONFORME  │ Implementa o pseudocódigo de §7 e §9.1 com
      │ homologado v0.3.0                        │ docs/implementation/tasks/IAS-EX-F00-002-pl │           │ adição justificada de chmod -R u+w para
      │                                          │ ano-executivo-v0.3-proposta.md e            │           │ limpar GOMODCACHE. Ver F00-002-REV-001
      │                                          │ scripts/quality.sh                          │           │ sobre instalação efêmera a cada execução.
    2 │ Respeito ao inventário de arquivos       │ git status --short --branch, git diff,      │ CONFORME  │ Apenas scripts/quality.sh foi criado e
      │ autorizado                               │ hashes SHA-256 de go.mod, cmd/ias/main.go,  │           │ STATUS.md atualizado (além do plano v0.3
      │                                          │ .gitignore, README.md, AGENTS.md            │           │ preexistente). go.mod, cmd/ias/main.go,
      │                                          │                                             │           │ .gitignore e README.md intactos.
    3 │ Compatibilidade real com POSIX sh        │ Inspeção estática de                        │ CONFORME  │ Sem bashisms ([[ ]], local, arrays,
      │                                          │ scripts/quality.sh:1-257 + reprodução de sh │           │ pipefail, trap EXIT). Usa trap cleanup 0.
      │                                          │ -n scripts/quality.sh e dash -n             │           │
      │                                          │ scripts/quality.sh (exit 0)                 │           │
    4 │ Comportamento de preflight               │ scripts/quality.sh:68-165 e testes bad-     │ CONFORME  │ Valida raiz via pwd -P, arquivos regulares
      │                                          │ root, bad-mod, wrong-mod, staticcheck-      │           │ não simbólicos (go.mod, cmd/ias/main.go),
      │                                          │ absent                                      │           │ declaração exata do módulo, ferramentas, Go
      │                                          │                                             │           │ 1.27.3, diretiva go 1.27.3, SHA-256 de
      │                                          │                                             │           │ go.mod e Staticcheck 2026.2.2 (0.8.2).
    5 │ Ordem das etapas e política fail-fast    │ scripts/quality.sh:68-257 e logs negativos  │ CONFORME  │ Sequência estrita PREFLIGHT → FMT → VET →
      │                                          │ em /tmp/ias-f00-002-tests.hnyiXM/           │           │ STATICCHECK → BUILD-1 → BUILD-2 → SHA256 →
      │                                          │                                             │           │ QUALITY: PASS. Falha interrompe
      │                                          │                                             │           │ imediatamente via fail <código>.
    6 │ Contrato dos códigos de saída 0 e 2–7    │ scripts/quality.sh:9-66 e reexecução        │ CONFORME  │ Todos os códigos (0, 2, 3, 4, 5, 6, 7)
      │                                          │ independente de /tmp/ias-f00-002-negative-  │           │ mapeados exatamente conforme §5.3.
      │                                          │ tests.sh                                    │           │
    7 │ Preservação dos códigos originais das    │ scripts/quality.sh:89-246 e reprodução dos  │ CONFORME  │ Captura imediata de $? e emissão de
      │ ferramentas                              │ casos com códigos 17, 23, 19, 29, 127       │           │ exit_code_original=<N>;
      │                                          │                                             │           │ script_exit_code=<M> em stderr. Em
      │                                          │                                             │           │ divergência de gofmt com retorno zero,
      │                                          │                                             │           │ emite exit_code_original=0;
      │                                          │                                             │           │ script_exit_code=3.
    8 │ Execução de gofmt, go vet e staticcheck  │ scripts/quality.sh:167-202, log positivo e  │ CONFORME  │ Comandos exatos executados sem supressão de
      │                                          │ reprodução independente de gofmt -s -l . e  │           │ diagnósticos.
      │                                          │ go vet ./...                                │           │
    9 │ Fixação e isolamento do Staticcheck      │ scripts/quality.sh:145-162 e                │ CONFORME  │ Pinado em
      │ v0.8.2                                   │ scripts/quality.sh:194-201                  │           │ honnef.co/go/tools/cmd/staticcheck@v0.8.2
      │                                          │                                             │           │ com GOTOOLCHAIN=local e diretórios GOBIN,
      │                                          │                                             │           │ GOMODCACHE, GOCACHE, GOPATH e
      │                                          │                                             │           │ XDG_CACHE_HOME isolados sob $TMP_ROOT.
   10 │ Reprodutibilidade dos builds e           │ scripts/quality.sh:204-255 e reprodução     │ CONFORME  │ Dois builds com -trimpath -buildvcs=false e
      │ comparação SHA-256                       │ independente                                │           │ GOFLAGS= produziram exatamente o mesmo hash
      │                                          │                                             │           │ ed0ea3816e375a74868dc4dadbfa76db68034ec3304
      │                                          │                                             │           │ 40da50296039a9081f992 na reprodução
      │                                          │                                             │           │ independente.
   11 │ Segurança dos diretórios temporários     │ scripts/quality.sh:14-57 e                  │ CONFORME  │ Uso de mktemp -d, validação canônica via cd
      │                                          │ scripts/quality.sh:112-133                  │           │ -P ... && pwd -P, verificação de prefixo
      │                                          │                                             │           │ $resolved_parent/ias-f00-002.*, marcador
      │                                          │                                             │           │ .ias-f00-002-owned com umask 077 e
      │                                          │                                             │           │ verificação [ ! -L ... ].
   12 │ Isolamento dos testes negativos          │ Inspeção e reexecução de /tmp/ias-f00-002-  │ CONFORME  │ Opera exclusivamente sobre cópias em
      │                                          │ negative-tests.sh                           │           │ /tmp/ias-f00-002-tests.XXXXXX e limpa
      │                                          │                                             │           │ resíduos deliberados dos testes de falha de
      │                                          │                                             │           │ rm. Ver F00-002-REV-003 sobre diretórios de
      │                                          │                                             │           │ teste deixados em /tmp.
   13 │ Confiabilidade das evidências            │ Confronto entre                             │ CONFORME  │ Os hashes (a8b39cf0... para go.mod e
      │ registradas                              │ docs/implementation/STATUS.md:91-110,       │           │ ed0ea381... para os binários) e logs
      │                                          │ /tmp/ias-f00-002-positive.log e /tmp/ias-   │           │ conferem integralmente com a reprodução
      │                                          │ f00-002-tests.hnyiXM/                       │           │ independente.
   14 │ Preservação da working tree              │ git status --short --branch e git diff      │ CONFORME  │ Nenhum arquivo rastreado fora de STATUS.md
      │                                          │                                             │           │ foi modificado; nenhum artefato de build ou
      │                                          │                                             │           │ cache restou no repositório.
   15 │ Consistência do estado operacional e dos │ docs/implementation/STATUS.md:77-111        │ CONFORME  │ Tarefa marcada como implemented; validated,
      │ gates                                    │                                             │           │ done, PR-GATE e Gate F00 explicitamente
      │                                          │                                             │           │ declarados como pendentes.
  ──────
  ## C. Achados técnicos
  Não foram identificados achados bloqueantes, de severidade crítica, alta ou média. Abaixo estão os 3 achados de severidade baixa (não bloqueantes):

  ### F00-002-REV-001 — Instalação incondicional de staticcheck@v0.8.2 no preflight exige rede a cada execução
  • Severidade: Baixa (Não bloqueante)
  • Arquivo/Linha: scripts/quality.sh:145-162
  • Evidência: Nas linhas 145–152, o script cria um GOMODCACHE="$TMP_ROOT/mod" vazio e executa incondicionalmente go install honnef.
  co/go/tools/cmd/staticcheck@v0.8.2, removendo $TMP_ROOT ao final. Enquanto §5.3 do plano afirma que "Entradas: checkout atual, go disponível, gofmt
  associado à toolchain selecionada e staticcheck disponível/compatível ... O script não baixa nem instala ferramentas", a §7 item 4 do mesmo plano
  instrui o bloco go install honnef.co/go/tools/cmd/staticcheck@v0.8.2 em $TMP.
  • Impacto: O script seguiu fielmente o bloco da §7 item 4 do plano, mas como cria um GOMODCACHE temporário descartado a cada execução e ignora eventual
  staticcheck já presente no PATH ou cache local de módulos, qualquer execução em ambiente sem acesso à internet (como sandboxes restritos sem rede)
  falha no preflight com código 2 (lookup proxy.golang.org ... network is unreachable).
  • Correção recomendada (opcional / evolutiva): Verificar primeiro se staticcheck já está disponível no PATH com a versão exata staticcheck 2026.2.2 (0.
  8.2) antes de recorrer ao go install isolado, ou documentar explicitamente que scripts/quality.sh requer conectividade com GOPROXY quando GOMODCACHE
  efêmero é usado.
  ### F00-002-REV-002 — Uso de chmod -R u+w "$resolved_root" sem restrição de travessia ou remoção prévia de symlinks em POSIX estrito
  • Severidade: Baixa (Não bloqueante — Defesa em profundidade)
  • Arquivo/Linha: scripts/quality.sh:38-39
  • Evidência:
    if chmod -R u+w "$resolved_root" &&
       rm -rf "$resolved_root" && [ ! -e "$resolved_root" ]; then

  • Impacto: No ambiente de referência (Ubuntu 22.04 / GNU coreutils 8.32), chmod -R ignora links simbólicos encontrados durante a travessia recursiva
  (confirmado experimentalmente). Porém, segundo a especificação POSIX de chmod -R, implementações sem flags específicas podem alterar permissões do alvo
  de links simbólicos internos caso algum link simbólico tenha sido criado dentro de $resolved_root. Embora nenhuma etapa atual crie symlinks externos
  dentro de $TMP_ROOT (que tem permissão 0700), em caso de pacote malicioso futuro ou teste que crie symlinks dentro de $TMP_ROOT, chmod -R u+w poderia
  tornar gravável um arquivo do usuário fora de $TMP_ROOT.
  • Correção recomendada (opcional / defesa em profundidade): Restringir a alteração de permissão apenas a diretórios reais (que é o único requisito para
  rm -rf conseguir desvincular entradas em $TMP_ROOT/mod), ou remover symlinks antes do chmod -R:
    find "$resolved_root" -type d -exec chmod u+w {} +
  (Nota: find ... -type d não segue symlinks por padrão em POSIX e garante que apenas diretórios dentro de $resolved_root recebam u+w antes de rm -rf
  "$resolved_root").
  ### F00-002-REV-003 — Resíduos de execuções anteriores do harness de testes negativos em /tmp e checagem redundante de sed
  • Severidade: Baixa (Não bloqueante — Higiene operacional)
  • Arquivo/Linha: /tmp/ias-f00-002-tests.* e scripts/quality.sh:82-101
  • Evidência:
      1. Em /tmp, além do diretório de evidência referenciado no STATUS.md (/tmp/ias-f00-002-tests.hnyiXM), permaneceram 4 diretórios de execuções
      anteriores do harness (/tmp/ias-f00-002-tests.5sq5zo, jBuEe4, jY37xu, llegBC). Nenhum diretório do próprio scripts/quality.sh (/tmp/ias-f00-002.*)
      vazou.
      2. Em scripts/quality.sh:99-101, command -v sed é verificado novamente após já ter sido validado no loop da linha 82.
  • Impacto: Nenhum impacto funcional ou no repositório Git. Apenas acúmulo menor em /tmp de rodadas intermediárias do harness externo e 3 linhas
  redundantes no script.
  • Correção recomendada: Remover os diretórios /tmp/ias-f00-002-tests.* excedentes quando não mais necessários para auditoria e, opcionalmente, remover
  as linhas 99–101 redundantes em revisão futura.
  ──────
  ## D. Segurança (Avaliação Prioritária)
  ### 1. Avaliação específica de chmod -R u+w "$resolved_root" e limpeza (scripts/quality.sh:14-57)

  • Por que foi incluído pelo executor: Quando go install baixa módulos para GOMODCACHE="$TMP_ROOT/mod", o toolchain Go define os diretórios e arquivos
  do cache de módulos como somente leitura (dr-xr-xr-x / 0555). Sem chmod u+w, rm -rf "$resolved_root" falha com Permission denied ao tentar remover os
  subdiretórios de $TMP_ROOT/mod, o que faria o script retornar código 7 em toda execução normal.
  • Validação canônica do diretório: Antes de executar chmod e rm, o script verifica:
      1. [ -n "$TMP_ROOT" ], [ -d "$TMP_ROOT" ] e [ ! -L "$TMP_ROOT" ] (garante que TMP_ROOT existe, é diretório e não é symlink na ponta).
      2. Resolve resolved_root e resolved_parent com CDPATH= cd -P ... 2>/dev/null && pwd -P, eliminando qualquer componente simbólico intermediário.
      3. Valida por pattern matching case "$resolved_root" in "$resolved_parent"/ias-f00-002.*) ;; *) cleanup_status=1 ;; esac, garantindo que o alvo é
      filho direto do diretório pai temporário canônico.
  • Marcador de propriedade: Verifica [ -f "$resolved_root/.ias-f00-002-owned" ] && [ ! -L "$resolved_root/.ias-f00-002-owned" ], criado no preflight com
  (umask 077 && : > "$TMP_ROOT/.ias-f00-002-owned").
  • Links simbólicos e condições de corrida (TOCTOU):
      • TMP_ROOT é criado por mktemp -d com permissões 0700 sob /tmp (que possui sticky bit drwxrwxrwt). No Linux/WSL2, outros usuários não podem
      substituir, renomear ou injetar arquivos/symlinks dentro de TMP_ROOT nem remover TMP_ROOT em /tmp.
      • Testamos experimentalmente o binário chmod (GNU coreutils) 8.32 do ambiente com um link simbólico dentro de um diretório temporário apontando
      para um arquivo externo 0400: chmod -R u+w não alterou as permissões do arquivo alvo externo (-r-------- preservado).
  • Comportamento de rm -rf e confirmação pós-remoção: rm -rf "$resolved_root" && [ ! -e "$resolved_root" ] garante não apenas código de saída zero do rm,
  mas também a inexistência efetiva do caminho após a chamada. Caso rm falhe, cleanup_status=1 é acionado e o diretório é preservado para inspeção.
  • Preservação do primeiro erro e falhas simultâneas:
      • original_status=$? é a primeira instrução de cleanup(), seguida de trap - 0.
      • Se uma etapa principal falhou (FINAL_STATUS entre 2 e 6) e a limpeza também falha (cleanup_status=1), o script emite a mensagem CLEANUP: falha de
      validação ou remoção do temporário... em stderr, mas a condição [ "$cleanup_status" -ne 0 ] && [ "$FINAL_STATUS" -eq 0 ] impede que FINAL_STATUS
      seja sobrescrito por 7, preservando o código da primeira falha.
      • Se um erro inesperado ocorrer antes de fail definir FINAL_STATUS (FINAL_STATUS=0 e original_status != 0), o trap classifica como código 2
      (preflight), nunca 0.
  ### 2. Exposição de informações e ferramentas externas
  • Os logs e saídas contêm apenas versões de ferramentas, variáveis de compilação (GOOS, GOARCH, CGO_ENABLED, GOTOOLCHAIN, GOFLAGS) e hashes SHA-256.
  Nenhum segredo, credencial ou dump de ambiente completo é emitido (conforme IAS-THR-018 e 13 §6.6).
  ──────
  ## E. Testes e Validação Independente
  ### 1. Resultados efetivamente reproduzidos pelo revisor

  1. Validação sintática POSIX (sh e dash) e higiene de diff:
      • Comando: sh -n scripts/quality.sh && dash -n scripts/quality.sh && git diff --check
      • Resultado: PASS (exit 0, sem avisos).
  2. Reprodução independente dos verificadores e build reproduzível no checkout:
      • Comandos executados em diretório temporário isolado (/tmp/ias-rev.xfUTSm):
          • gofmt -s -l . → saída vazia, exit 0 (PASS).
          • go vet ./... → sem diagnósticos, exit 0 (PASS).
          • GOFLAGS= go build -trimpath -buildvcs=false -o b1 ./cmd/ias e b2 ./cmd/ias → exit 0 (PASS).
          • sha256sum b1 b2 → ambos produziram ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992 (PASS, idêntico ao hash registrado pelo
          executor em STATUS.md).
  3. Execução direta de sh scripts/quality.sh dentro do sandbox sem rede:
      • Resultado: O preflight validou raiz, go.mod (sha256=a8b39cf0f97c98239313698760decd3084c1f7b73179219d68a78b4a7c26b8e9), Go 1.27.3 e go env, e ao
      tentar baixar honnef.co/go/tools/cmd/staticcheck@v0.8.2 sem rede, falhou de forma fail-closed com PREFLIGHT: instalação Staticcheck falhou;
      exit_code_original=1; script_exit_code=2, exit 2, e limpou seu diretório /tmp/ias-f00-002.* sem deixar resíduos (PASS para o contrato de falha de
      preflight e limpeza).
  4. Reexecução completa da suíte de testes negativos (/tmp/ias-f00-002-negative-tests.sh):
      • Resultado: 14/14 casos PASS (exit 0), reproduzindo:
          • bad-root → exit 2
          • bad-mod → exit 2
          • wrong-mod → exit 2
          • staticcheck-absent → exit 2 (exit_code_original=127; script_exit_code=2)
          • fmt-divergence → exit 3 (exit_code_original=0; script_exit_code=3)
          • fmt-tool-error → exit 3 (exit_code_original=17; script_exit_code=3)
          • vet-error → exit 4 (exit_code_original=23; script_exit_code=4)
          • staticcheck-error → exit 5 (exit_code_original=19; script_exit_code=5)
          • build-error → exit 6 (exit_code_original=29; script_exit_code=6)
          • hash-divergence → exit 6 (script_exit_code=6)
          • clean-success → exit 0 (QUALITY: PASS)
          • tool-error-clean-success → exit 4 (exit_code_original=23; script_exit_code=4)
          • success-clean-error → exit 7 (resíduo preservado com .ias-f00-002-owned)
          • tool-error-clean-error → exit 4 (primeiro erro 4 preservado sobre falha de limpeza)
      • Limpeza verificada: nenhum /tmp/ias-f00-002.* restou em /tmp, e a working tree do repositório permaneceu inalterada.


  ### 2. Evidências examinadas (geradas pelo executor)

  • /tmp/ias-f00-002-positive.log: log completo da execução real de sh scripts/quality.sh com download do staticcheck v0.8.2, retorno staticcheck 2026.2.
  2 (0.8.2), STATICCHECK: PASS e hashes ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992.
  • /tmp/ias-f00-002-tests.hnyiXM/*.log: 16 arquivos de log das execuções negativas do executor.

  ### 3. Testes não reproduzidos diretamente nesta sessão

  • O download ao vivo de honnef.co/go/tools/cmd/staticcheck@v0.8.2 via rede dentro de sh scripts/quality.sh não foi reexecutado no sandbox sem rede; sua
  evidência foi verificada em /tmp/ias-f00-002-positive.log e o fluxo completo do script após a instalação foi validado via harness isolado e execução
  direta das demais ferramentas.
  ──────
  ## F. Governança

  1. Estado implemented: Corretamente aplicado em docs/implementation/STATUS.md:82 e fundamentado na entrega de scripts/quality.sh e nas evidências
  locais.
  2. Estados validated e done: Corretamente não declarados. A transição para validated depende da aprovação desta revisão independente e deliberação
  humana; done depende de integração via Pull Request após PR-GATE.
  3. Gates TASK-READY e DEV-START: Registrados em docs/implementation/STATUS.md:99-101 com menção expressa à autorização humana e designação do executor
  Codex para IAS-BL-F00-002.
  4. PR-GATE e Gate F00: Corretamente mantidos como pendentes (docs/implementation/STATUS.md:109-110). Nenhum commit, push ou merge foi realizado pelo
  executor sem revisão independente e autorização humana.
  5. Working tree: Permanece limpa quanto aos arquivos de produto preexistentes (go.mod, cmd/ias/main.go, .gitignore, README.md, AGENTS.md). Nenhuma
  modificação foi realizada por esta revisão.
  ──────
  ## G. Veredito

  APROVADO COM RESSALVAS NÃO BLOQUEANTES

  A implementação de IAS-BL-F00-002 em scripts/quality.sh e o registro operacional em docs/implementation/STATUS.md cumprem integralmente o contrato
  técnico, de isolamento e de governança do plano homologado IAS-EX-F00-002 v0.3.0. Os achados F00-002-REV-001, F00-002-REV-002 e F00-002-REV-003 são de
  baixa severidade e ficam a critério do responsável humano (Project Owner) para eventual aplicação antes ou depois da integração, ou registro
  como melhoria futura.
