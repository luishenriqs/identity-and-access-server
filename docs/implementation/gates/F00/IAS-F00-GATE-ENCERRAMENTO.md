# IAS — Encerramento do Gate F00

**Estado** — F00 homologada e encerrada.
**Decisão humana** — Project Owner, 18/11/2026, após auditoria independente consolidada.
**Baseline auditada** — `ad902872589c95248b043b8957965d2dfdbb54bc`, então `origin/main`.

## Critérios de saída

A homologação aplica os cinco predicados cumulativos de `14-backlog-por-fases.md` §5.7, os testes mínimos de §5.5 e o DoD aplicável de §21. O plano mestre `15` §§3.2 e 13.1 exige a decisão formal de saída. Foram consultadas as fontes normativas externas, incluindo `00`, `01`, `13`, `14` e `15`.

| Critério de 14 §5.7 | Evidência da baseline |
|---|---|
| Estrutura Go compilável | Go 1.27.3 e dois builds independentes de `./cmd/ias` com exit 0 e o mesmo SHA-256 `ed0ea3816e375a74868dc4dadbfa76db68034ec330440da50296039a9081f992`. |
| Qualidade estática configurada (QG-01 tooling) | `scripts/quality.sh` versionado. Formatação e `go vet` reexecutados no SHA auditado. A execução completa com Staticcheck e identificação de versão está no log pós-merge da F00-004. |
| Harness operacional com Testcontainers | Harness unitário com `-race` reexecutado pelo revisor. A integração real arquivada confirma PostgreSQL `16-alpine`, smoke `SELECT 1`, isolamento e remoção de containers. |
| Esteira de evidências preparada | A R1 reexecutou `unit` da esteira e a suíte de contraprovas. O pacote `all` pós-merge preserva JSONL, cobertura, race report, manifesto e inventário SHA-256. OpenAPI e carga constam como `not_applicable` para esta fase. |
| Nenhuma regra funcional inventada | A R1 inspecionou o escopo cumulativo. O executável tem ponto de entrada vazio, e os demais arquivos Go são o clock e o suporte de teste PostgreSQL. |

## Tarefas integradas

| Tarefa e registro | PR | Commit de merge |
|---|---|---|
| [IAS-BL-F00-001 — Módulo Go e estrutura mínima](../../tasks/IAS-BL-F00-001.md) | `#1` (histórico) | `12251200710640b7e5fab742ce2199d4d1d0c1f7` |
| [IAS-BL-F00-002 — Qualidade estática](../../tasks/IAS-EX-F00-002-PR-GATE.md) | `#2` (histórico) | `7ba1850ac10c0839d03e846151b583d7065e94bc` |
| [IAS-BL-F00-003 — Harness de testes](../../tasks/IAS-BL-F00-003.md) | `#3` (histórico) | `6ca18990fe64184efef216f227be2487663b8189` |
| [IAS-BL-F00-004 — Esteira de evidências](../../tasks/IAS-BL-F00-004.md) | `#4` e `#5` (históricos) | `625759ec5bfbff71b830acd2fd88a12ce71f8a36` e `ad902872589c95248b043b8957965d2dfdbb54bc` |

Os cinco PRs constam como mesclados. As quatro tarefas estão `done` na baseline. A validação real de integração da F00-004 ocorreu em `625759ec5bfbff71b830acd2fd88a12ce71f8a36`. O delta até a baseline auditada acrescentou documentação e evidências. A conferência Git mostrou identidade de código, dependências e scripts entre os dois SHAs.

## Revisão independente e ressalva

O [parecer R1 do Antigravity/Gemini](IAS-F00-GATE-REVISAO-INDEPENDENTE-R1.md) concluiu que a fase estava apta para homologação, com zero BLOCKER e zero MAJOR. O arquivo foi preservado integralmente. Seu SHA-256 é `71e34e25a4657bdccbea48916267d16519ca16539fa5437762a3beeb7e45f35a`. A auditoria preliminar `IAS-F00-GATE-AUDITORIA-CONSOLIDADA-v0.1.md`, usada como insumo e mantida na origem, tem SHA-256 `0758f99371f3272998168daf8a8bf9d765a6c88b55daea7f2d2349c38aad452b`.

A R1 registra que as fontes normativas externas estavam indisponíveis em seu sandbox. As reexecuções independentes no SHA final incluem formatação, `go vet`, builds reproduzíveis, unitários, esteira `unit` e contraprovas. Por restrições de rede e do socket Docker, a R1 examinou as evidências versionadas do download efêmero do Staticcheck e da integração PostgreSQL ao vivo. Este encerramento documental conferiu os registros e os inventários de integridade, sem nova execução de Go ou Docker.

A ressalva `IAS-F00-GATE-REV-001` foi aceita por Project Owner como MINOR não bloqueante. Ela trata da checkout primária na branch antiga da F00-002, da ref local `main` defasada e das worktrees remanescentes. As alterações locais foram preservadas. A eventual limpeza ou sincronização fica para ato administrativo próprio.

## Evidências e condições operacionais

- [Qualidade estática pós-merge da F00-002](../../../../evidence/F00/IAS-BL-F00-002/7ba1850ac10c0839d03e846151b583d7065e94bc/quality-positive.log) e [evidências do harness F00-003](../../../../evidence/F00/IAS-BL-F00-003/6ca18990fe64184efef216f227be2487663b8189/SHA256SUMS).
- [Inventário B2 original da F00-004](../../../../evidence/F00/IAS-BL-F00-004/ffa08c9a15739e1cf81d3d167a967e89485caf8a/SHA256SUMS) e [inventário pós-merge](../../../../evidence/F00/IAS-BL-F00-004/625759ec5bfbff71b830acd2fd88a12ce71f8a36/SHA256SUMS), com 54 e 24 hashes, respectivamente. Foram conferidos também os inventários internos dos pacotes.
- [Manifesto da execução real `all`](../../../../evidence/F00/IAS-BL-F00-004/625759ec5bfbff71b830acd2fd88a12ce71f8a36/all/manifest.json) e [qualidade pós-merge da F00-004](../../../../evidence/F00/IAS-BL-F00-004/625759ec5bfbff71b830acd2fd88a12ce71f8a36/validation/quality.log).
- A baseline não contém `.github/workflows`, e a consulta do GitHub reportou proteção técnica da `main` desabilitada e sem checks obrigatórios. A integração segue o controle processual de `AGENTS.md` §8. O confronto da R1 com `14` §5.7 e `15` §15 classificou essas condições como não bloqueantes para F00.

## Próxima fase planejada

F01 — Configuração, runtime, persistência-base e primitivas transversais. O primeiro item planejado é `IAS-BL-F01-001` — Parser e schema de configuração estática (`14` §6.3 e `15` §13.2). A F01 permanece planejada e depende de seus próprios gates e autorizações. Nenhuma implementação da F01 foi iniciada neste encerramento.
