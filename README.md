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

Historical development records retain technical findings and references; personal names and local account identifiers were anonymized for publication.

## License

The original IAS source code and project documentation are available under the [BSD Zero Clause License (0BSD)](LICENSE). This permissive license allows use, modification, and distribution for any purpose, including commercial use, without attribution requirements. Third-party components remain subject to their own licenses.
