# IAS-BL-F00-002 — Parecer regressivo — APROVADO

**Origem:** transcrição do texto do parecer Antigravity fornecido nesta conversa.

**Limite probatório:** a transcrição preserva o conteúdo textual recebido, mas não comprova identidade do autor, vínculo criptográfico com um SHA de código ou aprovação de PR. O relatório refere-se ao estado de implementação anterior aos commits de integração e deve ser confrontado com o SHA atual.

---

Parecer Técnico de Revisão Adversarial Regressiva — F00-002-REV-002
  Tarefa: IAS-BL-F00-002 — Configurar qualidade estática
  Plano homologado: docs/implementation/tasks/IAS-EX-F00-002-plano-executivo-v0.3-proposta.md (v0.3.0)
  Executor: Codex
  Revisor independente: Antigravity
  Branch: chore/ias-bl-f00-002-static-quality (HEAD 36f89d2f3ecd8b66268b566fd95bcab73cb5a6f1)
  Estado operacional verificado: implemented
  │ Registro de disponibilidade documental (AGENTS.md §3):
  │
  │ • Fontes disponíveis e inspecionadas: AGENTS.md, scripts/quality.sh, docs/implementation/STATUS.md,
  │ docs/implementation/tasks/IAS-EX-F00-002-plano-executivo-v0.3-proposta.md, parecer adversarial anterior (nesta sessão) e evidências em /tmp/ias-f00-
  │ 002-tests.ICGlkQ/ e /tmp/ias-f00-002-sec.uiDToC/.
  │ • Fontes não presentes fisicamente no filesystem do ambiente: 00-decisoes-canônicas.md, 09-seguranca-e-ameacas.md, 13-testes-e-validacao.md, 14-
  │ backlog-por-fases.md e 15-plano-mestre-de-implementacao.md. Seus requisitos aplicáveis encontram-se rastreados no plano homologado v0.3.0 (§§1, 3, 9,
  │ 10, 12).
  ──────
  ## A. Resumo executivo
  A correção aplicada pelo Codex para o achado F00-002-REV-002 substituiu chmod -R u+w "$resolved_root" por find "$resolved_root" -type d -exec chmod u+w
  {} + na linha 38 de scripts/quality.sh:38 e incluiu find na verificação de ferramentas obrigatórias do preflight (scripts/quality.sh:82).
  Adicionalmente, o executor limpou os diretórios excedentes de /tmp apontados em F00-002-REV-003.
  A alteração elimina integralmente o risco de travessia de links simbólicos em ambientes POSIX estritos sem introduzir regressões funcionais,
  operacionais ou de segurança. Todos os 14 testes negativos de contrato e os testes específicos de segurança (SEC-01 a SEC-06) foram examinados e
  reproduzidos com sucesso.
  ──────
  ## B. Matriz de conformidade
    # │ Requisito de verificação                                 │ Evidência inspecionada / reproduzida                                      │ Resultado
  ────┼──────────────────────────────────────────────────────────┼───────────────────────────────────────────────────────────────────────────┼───────────
    1 │ find não segue links simbólicos                          │ scripts/quality.sh:38: find "$resolved_root" -type d -exec chmod u+w {} + │ CONFORME
      │                                                          │ (sem -L ou -follow; padrão POSIX é -P). Reproduzido em sec-01-02-03.      │
    2 │ Somente diretórios reais recebem alteração de permissões │ Flag -type d avalia apenas diretórios reais (S_IFDIR), excluindo arquivos │ CONFORME
      │                                                          │ regulares e links simbólicos (S_IFLNK). Confirmado em /tmp/ias-f00-002-   │
      │                                                          │ sec.uiDToC/sec-01-02-03-chmod.log e reprodução independente.              │
    3 │ Arquivos e diretórios externos permanecem protegidos     │ Teste sec-01-02-03 com symlinks internos apontando para arquivo externo   │ CONFORME
      │                                                          │ (0400) e diretório externo (0500 contendo keep.txt 0400): permissões e    │
      │                                                          │ conteúdos externos permaneceram intactos após a limpeza.                  │
    4 │ Validação canônica da raiz continua correta              │ scripts/quality.sh:25-34: checa [ -d "$TMP_ROOT" ], [ ! -L "$TMP_ROOT" ], │ CONFORME
      │                                                          │ resolve resolved_root e resolved_parent via CDPATH= cd -P ... && pwd -P e │
      │                                                          │ valida case "$resolved_root" in "$resolved_parent"/ias-f00-002.*).        │
    5 │ Marcador de propriedade é verificado antes da limpeza    │ scripts/quality.sh:35-37: exige [ -f "$resolved_root/.ias-f00-002-owned"  │ CONFORME
      │                                                          │ ] && [ ! -L "$resolved_root/.ias-f00-002-owned" ] antes de invocar find   │
      │                                                          │ ou rm. Confirmado em sec-04 (quando o marcador é removido, nem find nem   │
      │                                                          │ chmod u+w são executados e retorna 7).                                    │
    6 │ Comportamento do rm -rf permanece adequado               │ scripts/quality.sh:39: rm -rf "$resolved_root" && [ ! -e "$resolved_root" │ CONFORME
      │                                                          │ ] remove a árvore temporária (incluindo os diretórios de GOMODCACHE que   │
      │                                                          │ eram 0555 e agora receberam u+w) e confirma inexistência pós-remoção.     │
    7 │ Compatibilidade com POSIX sh mantida                     │ find ... -type d -exec ... {} + é especificação POSIX.1-2008 padrão; find │ CONFORME
      │                                                          │ adicionado à lista de preflight na linha 82. sh -n scripts/quality.sh e   │
      │                                                          │ dash -n scripts/quality.sh retornaram 0.                                  │
    8 │ Códigos de saída 0 e 2–7 preservados                     │ Reexecução independente dos 14 casos em /tmp/ias-f00-002-negative-        │ CONFORME
      │                                                          │ tests.sh e dos casos sec-01-02-03 (0) e sec-04 (7).                       │
    9 │ Falhas simultâneas não mascaram o primeiro erro          │ scripts/quality.sh:53-55: FINAL_STATUS=7 só ocorre se [ "$cleanup_status" │ CONFORME
      │                                                          │ -ne 0 ] && [ "$FINAL_STATUS" -eq 0 ]. Confirmado pelo caso tool-error-    │
      │                                                          │ clean-error (VET falha com 23 → código 4 mantido mesmo com falha de       │
      │                                                          │ limpeza).                                                                 │
   10 │ Ausência de alterações fora do escopo autorizado         │ git status --short --branch e hashes SHA-256 confirmam que apenas         │ CONFORME
      │                                                          │ scripts/quality.sh e docs/implementation/STATUS.md foram atualizados.     │
      │                                                          │ go.mod, cmd/ias/main.go, .gitignore, README.md e AGENTS.md permanecem     │
      │                                                          │ intocados.                                                                │
  ──────
  ## C. Segurança
  1. Prevenção de travessia de links simbólicos:
      • Por padrão POSIX, find sem -L ou -H opera em modo físico: nunca segue links simbólicos, nem mesmo se o próprio ponto de partida ou um
      subdiretório for um link simbólico.
      • Além disso, o predicado -type d só seleciona entradas cujo lstat() indica diretório real (S_IFDIR). Links simbólicos para diretórios têm tipo l
      (S_IFLNK), portanto nunca são passados ao -exec chmod u+w {} +.
  2. Escopo mínimo de alteração de permissões:
      • Em GOMODCACHE, apenas os diretórios 0555 impedem rm -rf de desvincular entradas (pois unlink() requer permissão de escrita no diretório pai, não
      no arquivo filho). Ao aplicar chmod u+w exclusivamente sobre -type d, arquivos regulares e links simbólicos jamais têm suas permissões tocadas
      antes de serem desvinculados por rm -rf.
  3. Avaliação de TOCTOU e condições de corrida:
      • Vulnerabilidades exploráveis por terceiros Locais: Nenhuma. O diretório $TMP_ROOT é criado por mktemp -d com modo 0700 dentro de /tmp (que possui
      sticky bit 1777). Nenhum outro usuário não privilegiado do sistema tem permissão de leitura, escrita ou travessia dentro de $TMP_ROOT, nem pode
      substituir $TMP_ROOT em /tmp.
      • Risco teórico residual: Entre a conclusão do processo principal do script e a execução de find ... -exec chmod u+w {} +, todas as ferramentas
      filhas (go, gofmt, staticcheck) já encerraram sua execução de forma síncrona. Portanto, não há processos concorrentes legítimos modificando a
      árvore de $resolved_root durante o cleanup(). O risco de corrida interna entre find e chmod é puramente teórico e inexplorável no modelo de
      execução do script.
  ──────
  ## D. Testes independentes

  ### 1. Reproduzidos diretamente pelo revisor nesta sessão

  • Verificações estáticas e de formatação:
      • sh -n scripts/quality.sh → PASS (exit 0).
      • dash -n scripts/quality.sh → PASS (exit 0).
      • git diff --check → PASS (exit 0).
  • Suíte de 14 testes negativos (/tmp/ias-f00-002-negative-tests.sh):
      • Reexecutada integralmente contra o novo scripts/quality.sh: 14/14 PASS (bad-root, bad-mod, wrong-mod, staticcheck-absent, fmt-divergence, fmt-
      tool-error, vet-error, staticcheck-error, build-error, hash-divergence, clean-success, tool-error-clean-success, success-clean-error, tool-error-
      clean-error).
  • Suíte de testes de segurança (/tmp/ias-f00-002-security-tests.sh — SEC-01 a SEC-06):
      • Reexecutada integralmente contra o novo scripts/quality.sh:
          • SEC-01 / SEC-02 / SEC-03 (sec-01-02-03): árvore 0555 aninhada dentro de GOMODCACHE contendo symlink para arquivo externo (0400) e symlink
          para diretório externo (0500 com arquivo 0400). Resultado: PASS (exit 0, diretórios 0555 internos receberam u+w e foram removidos, alvos
          externos mantiveram modos 400/500/400 intactos, nenhum alvo externo figurou em chmod.log).
          • SEC-04 (sec-04): remoção simulada do marcador .ias-f00-002-owned antes do cleanup. Resultado: PASS (exit 7, find e chmod u+w não foram
          executados, diretório preservado para inspeção).
          • SEC-05 e SEC-06: cobertos e reproduzidos pelos casos success-clean-error (exit 7 quando a remoção falha após sucesso principal) e tool-error-
          clean-error (preservação do primeiro código de erro 4 quando a ferramenta e a limpeza falham simultaneamente).
      • Nota de limpeza da reprodução: Os diretórios temporários criados pela reprodução do revisor (/tmp/ias-f00-002-tests.8YG0dL e /tmp/ias-f00-002-
      sec.Vx5khN) foram integralmente removidos após a verificação.


  ### 2. Examinados a partir das evidências registradas pelo executor

  • Logs em /tmp/ias-f00-002-tests.ICGlkQ/ e /tmp/ias-f00-002-sec.uiDToC/: inspecionados e integralmente consistentes com os resultados reproduzidos.
  • Log do fluxo positivo com rede em /tmp/ias-f00-002-positive.log (gerado na execução local com acesso ao GOPROXY): não reexecutado com rede nesta
  sessão devido ao isolamento de rede do sandbox padrão, mas o caminho de código alterado (cleanup()) foi integralmente exercitado e validado nos testes
  reproduzidos acima.
  ──────
  ## E. Novos achados

  Nenhum novo achado. O achado F00-002-REV-002 e a higiene de diretórios temporários de F00-002-REV-003 foram devidamente endereçados.
  ──────
  ## F. Governança

  • Estado operacional: Mantido corretamente como implemented em docs/implementation/STATUS.md:82.
  • Rastreabilidade: A correção F00-002-REV-002 e as evidências (/tmp/ias-f00-002-tests.ICGlkQ/ e /tmp/ias-f00-002-sec.uiDToC/) foram registradas com
  precisão em docs/implementation/STATUS.md:108-110.
  • Gates: validated, done, PR-GATE e Gate F00 permanecem pendentes de deliberação e aprovação humana, em estrita conformidade com AGENTS.md §§7, 11, 12
  e 14.
  ──────
  ## G. Veredito final

  APROVADO
