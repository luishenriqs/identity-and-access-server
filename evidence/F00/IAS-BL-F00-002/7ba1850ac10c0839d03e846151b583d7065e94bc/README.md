# Validação pós-merge — IAS-BL-F00-002

**Commit testado:** `7ba1850ac10c0839d03e846151b583d7065e94bc` (merge do PR #2)
**Data:** 2026-11-17
**Worktree:** `/tmp/ias-f00-002-postmerge-7ba`, destacado diretamente no commit testado
**Branch remota:** `origin/main`; `git merge-base --is-ancestor 7ba1850... origin/main` passou.

## Ambiente e hashes

- Go `1.27.3 linux/amd64`; `GOOS=linux`, `GOARCH=amd64`, `CGO_ENABLED=1`, `GOTOOLCHAIN=auto`, `GOFLAGS` vazio.
- GNU findutils `4.8.0`.
- Staticcheck `2026.2.2 (0.8.2)`, instalado em diretório temporário isolado com acesso ao GOPROXY.
- SHA-256 `scripts/quality.sh`: `16022079ee57bb11dc9492716805209d9d579084fbcb2c35a86b1c068fa34eea`.
- SHA-256 `go.mod`: `a8b39cf0f97c98239313698760decd3084c1f7b73179219d68a78b4a7c26b8e9`.
- BUILD-1 e BUILD-2 produziram `ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992`.

## Comandos e resultados

| Comando | Resultado |
|---|---|
| `go version`; `go env GOOS GOARCH CGO_ENABLED GOTOOLCHAIN GOFLAGS` | Go `1.27.3`; ambiente conforme acima. |
| `sh scripts/quality.sh` | Exit `0`: PREFLIGHT, FMT, VET, Staticcheck, BUILD-1, BUILD-2 e SHA256 passaram. Log: `quality-positive.log`. |
| `sh -n scripts/quality.sh` | Exit `0`. |
| `dash -n scripts/quality.sh` | Exit `0`. |
| `git diff --check` | Exit `0`; checkout do merge limpo antes da geração deste pacote. |
| `sh /tmp/ias-f00-002-postmerge-negative-tests.sh` | Exit `0`; 14/14 casos passaram com os códigos esperados. Inclui SEC-05 e SEC-06 nas combinações de falha de limpeza. Log: `negative-suite.log`. |
| `sh /tmp/ias-f00-002-postmerge-security-tests.sh` | Exit `0`; SEC-01–SEC-04 passaram, incluindo árvore somente leitura e symlinks externos. Log: `security-suite.log`. |

Os dois harnesses temporários foram cópias dos procedimentos disponíveis em `/tmp`, com apenas a raiz de origem alterada para este worktree. Os arquivos de teste e as fixtures permaneceram em diretórios temporários externos ao repositório. SEC-01–SEC-03 são exercitados juntos pelo cenário `sec-01-02-03`; SEC-04 é o cenário de marcador ausente.

Para passar `git diff --check`, espaços no fim das linhas foram removidos do README e do log negativo arquivados; o texto dos diagnósticos, casos e códigos de saída foi preservado.

## Escopo e limites

A validação ocorreu no commit de merge informado, não apenas no commit candidato. Nenhum código ou módulo foi alterado. Testes de produto, PostgreSQL, migrations e `-race` não se aplicam ao item instrumental F00-002 conforme o plano v0.3. As evidências não constituem aprovação de fase F00; F00-003 e F00-004 permanecem pendentes.
