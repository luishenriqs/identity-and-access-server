# IAS-BL-F01-001 — Validação pós-merge

O [PR #7](https://github.com/luishenriqs/identity-and-access-server/pull/7)
foi integrado em `6953791ed075ba1657e425e7c457beb8207af663` por merge commit.
A árvore integrada coincidiu com o head conferido no GitHub
(`027ec1fe08eb94f20ff62a10d5a4060747bd5c3a`).
O [pacote do commit de implementação](../f728b65e6021f442cb1f2e129d28e94f57ad7901/README.md)
continua preservado e seus hashes foram novamente verificados.

Go 1.27.3 linux/amd64, Ubuntu 22.04.5 em WSL2. Verificações novas no SHA integrado:

| Comando | Resultado |
|---|---|
| `go test -race -count=1 ./...` | PASS, exit 0 |
| `sh scripts/quality.sh` | PASS, exit 0. Formatação, vet, Staticcheck 2026.2.2 e dois builds de SHA-256 idêntico |
| `sh scripts/evidence.sh unit <destino-temporário>` | PASS, exit 0, worktree limpa. Cobertura de 98,2% em config e zero corridas |
| Integração PostgreSQL | NOT_EXECUTED, fora do escopo |

`github-pr7.json` registra a conferência dos blobs, os checks e o merge verificado.
`unit/manifest.json` identifica o SHA integrado. Verifique `SHA256SUMS` neste
diretório e em `unit/`.
