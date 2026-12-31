# IAS-BL-F01-001 — Validação do commit de implementação

Commit validado: `f728b65e6021f442cb1f2e129d28e94f57ad7901`.
Baseline: `b352fa28ea775580ce280b47cb4816faa15e2b96`.
Ambiente: Ubuntu 22.04.5 LTS, WSL2, Go 1.27.3 linux/amd64.

| Comando | Resultado |
|---|---|
| `gofmt -s -l .` | PASS, exit 0 com saída vazia |
| `go vet ./...` | PASS, exit 0 |
| `go test -race -count=1 ./...` | PASS, exit 0, sem corrida detectada |
| `sh scripts/quality.sh` | Primeira tentativa exit 2 por DNS/socket do sandbox. Reexecução com rede PASS, exit 0, Staticcheck 2026.2.2 (0.8.2) |
| `sh scripts/evidence.sh unit <destino-temporário>` | PASS, exit 0, worktree limpa. 17 testes de topo em config, cobertura 98,2% em config e 98,4% total |
| PostgreSQL e Docker | NOT_EXECUTED. Validação do parser estático em memória |

Os dois builds registraram SHA-256
`ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992`.
`unit/manifest.json` associa a execução ao commit validado. O campo
`task_id` registra a tarefa produtora da esteira, `IAS-BL-F00-004`.
Para verificação, execute `sha256sum -c SHA256SUMS` neste diretório e
repita em `unit/`. Os inventários em `validation/` verificam os cinco
arquivos Go e seis documentos de governança a partir da raiz do repo.
Os pareceres foram arquivados byte a byte, inclusive sua formatação
Markdown original. O diagnóstico de whitespace desses documentos consta
no pacote de validação. A validação de whitespace passou em código e registros operacionais.
