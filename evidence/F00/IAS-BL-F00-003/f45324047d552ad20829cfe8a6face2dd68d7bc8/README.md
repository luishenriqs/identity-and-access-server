# Evidências de integração — IAS-BL-F00-003

Commit de implementação: f45324047d552ad20829cfe8a6face2dd68d7bc8.
Baseline: 849a974767a711f5583f107018052d3f802ac472.

As suítes unitária e PostgreSQL foram reexecutadas com Go 1.27.3,
Docker Engine 29.1.3, CGO e GOFLAGS=-count=1. O digest da imagem consta
em postgres-digest.txt. quality.log registra o Staticcheck 2026.2.2 e os
builds reproduzíveis. result.txt registra os códigos de saída, incluindo
2 esperado para Docker indisponível e 1 esperado para a fixture externa.
build-deps.txt registra o grafo de produção sem a tag de integração.
modules.log e manifest-check.log registram a verificação dos módulos e
dos oito arquivos homologados.

candidate.sha256, runner-negatives.log e postgres-error.json são registros
do saneamento R1. Os hashes do manifesto coincidiram com o commit acima.
Os diretórios originais /tmp/ias003-preflight.riSnDo e
/tmp/ias-f00-003-r1.nthdzi foram preservados.

A autoridade humana comunicou a homologação do candidato e da revisão R2
do Antigravity, com parecer **APROVAR** e zero achados abertos. A fonte
deste registro é a autorização expressa desta sessão. O parecer integral
não foi fornecido e este registro não representa review nativo do GitHub.

Para rollback após integração, aplicar um PR de reversão do merge de
implementação, sujeito a revisão e autorização próprias. A tarefa não
introduz schema ou migrations.
