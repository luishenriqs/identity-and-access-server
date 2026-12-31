# identity-and-access-server

Identity and Access Server (IAS) — Modular identity, authentication, session management and structural authorization service built with Go.

## Overview

IAS is an independent software engineering project designed to provide identity and access management capabilities, including authentication, session lifecycle management, authorization, auditability, and operational configuration.

The project uses Go and PostgreSQL and follows a phased implementation plan with automated validation, traceable acceptance criteria, and engineering evidence.

## Development status

Early implementation. The initial engineering foundation, static quality checks, test harness, evidence pipeline, and static configuration parser and schema have been completed. Further runtime, persistence, authentication, session, and authorization capabilities remain planned. IAS is not production-ready.

## Documentation

- [Technical specifications and architecture](docs/IAS-Documents/README.md)
- [Implementation roadmap](docs/IAS-Documents/14-backlog-por-fases.md)
- [Implementation status](docs/implementation/STATUS.md)
- [Engineering workflow](AGENTS.md)

## Publication and provenance

The public Git history starts with a snapshot of the IAS implementation and documentation. Earlier commit IDs and pull request numbers in the implementation records refer to the private development archive. The original pull requests, reviews, and commit objects are held there. Historical URLs inside archived evidence may no longer resolve to their original targets. The [implementation records](docs/implementation/STATUS.md) and [evidence files](evidence/) document the work that preceded publication.

Personal names and local account identifiers were anonymized for publication. The historical checksum in [the F01-001 evidence manifest](evidence/F01/IAS-BL-F01-001/f728b65e6021f442cb1f2e129d28e94f57ad7901/SHA256SUMS) for `validation/whitespace-delta-completo.log` identifies the original artifact. The published copy contains anonymized paths, so this checksum differs.

## License

The original IAS source code and project documentation are available under the [BSD Zero Clause License (0BSD)](LICENSE). This permissive license allows use, modification, and distribution for any purpose, including commercial use, without attribution requirements. Third-party components remain subject to their own licenses.
