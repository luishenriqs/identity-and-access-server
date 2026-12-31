# Evidências — IAS-BL-F00-002

**Commit de código validado:** `9bbfe50779d6ed8a9045e52371bb964fa6e03830`

**Commit pai:** `36f89d2f3ecd8b66268b566fd95bcab73cb5a6f1`

**Branch:** `chore/ias-bl-f00-002-static-quality`

**Data:** 2026-11-17

**SHA-256 de `scripts/quality.sh`:** `16022079ee57bb11dc9492716805209d9d579084fbcb2c35a86b1c068fa34eea`

**SHA-256 de `go.mod`:** `a8b39cf0f97c98239313698760decd3084c1f7b73179219d68a78b4a7c26b8e9`

## Ambiente

- Go `1.27.3 linux/amd64`, `CGO_ENABLED=1`, `GOTOOLCHAIN=auto`.
- GNU findutils `4.8.0`.
- Staticcheck `2026.2.2 (0.8.2)`, instalado pelo script em diretório temporário após permitir acesso ao GOPROXY; nenhum módulo permanente foi alterado.
- Os logs não contêm credenciais ou dados de usuário.

## Execuções Codex associadas ao commit

| Comando | Resultado observado | Arquivo |
|---|---|---|
| `sh scripts/quality.sh` | Exit `2` na primeira tentativa, por bloqueio de DNS/rede do sandbox ao acessar `proxy.golang.org`; repetido com acesso de rede autorizado, exit `0`. PREFLIGHT, FMT, VET, Staticcheck, BUILD-1, BUILD-2 e SHA256 passaram. Ambos os builds: `ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992`. | `quality-positive.log` (execução bem-sucedida) |
| `sh -n scripts/quality.sh`; `dash -n scripts/quality.sh` | Exit `0` para ambos. | Resultado registrado nesta matriz; sem saída dos comandos. |
| `sh /tmp/ias-f00-002-negative-tests.sh` | Exit `0`; 14 casos passaram com códigos esperados. Inclui falhas de preflight, formatação, vet, Staticcheck, build, hash e limpeza; SEC-05 e SEC-06 estão nos dois casos de falha de limpeza. | `negative-suite.log` |
| `sh /tmp/ias-f00-002-security-tests.sh` | Exit `0`; SEC-01–SEC-04 passaram: diretórios somente leitura removidos; links de arquivo e diretório externos preservados; marcador ausente impediu traversal e retornou `7`. | `security-suite.log` |
| `git diff --cached --check` | Exit `0` antes do commit. | Staging inspecionado antes da criação do commit. |

Os harnesses negativos e de segurança foram executados a partir de scripts temporários em `/tmp`; os scripts auxiliares não integram o repositório. Diretórios temporários próprios de cada execução estão indicados nos logs. Nenhum binário de build foi arquivado.

Na preparação do pacote, somente espaços em branco finais foram removidos das linhas de saída do harness que os continham; mensagens, códigos de saída e resultados foram preservados.

## Revisão independente

O responsável informou que o Antigravity emitiu inicialmente **APROVADO COM RESSALVAS NÃO BLOQUEANTES**, levantou REV-001 a REV-003, e depois da correção de REV-002 emitiu **APROVADO, sem novos achados**, reproduzindo os 14 casos negativos e seis cenários SEC. O relatório integral, a identidade/hash da cópia revisada e logs produzidos pelo revisor não foram localizados nesta sessão. Este registro é evidência das execuções do Codex; não substitui nem afirma reproduzir o parecer Antigravity. A cadeia de revisão permanece pendente até que o relatório seja anexado e associado ao commit revisado.

## Limites

- REV-001 permanece: instalar Staticcheck isoladamente depende de acesso ao GOPROXY.
- REV-002 está corrigido no commit; `find` percorre diretórios sem seguir links simbólicos por padrão.
- REV-003: resíduos de testes sob `/tmp` permanecem fora do repositório para inspeção; não foram removidos nesta consolidação.
- Esta evidência cobre o commit de código acima. O commit que arquivar este diretório ainda precisa passar pela validação final aplicável; `validated`, `done` e PR-GATE não são declarados aqui.
