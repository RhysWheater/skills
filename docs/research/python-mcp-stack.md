# Python typed MCP stack (research for #11)

Researched 2026-12-10. Versions are from PyPI JSON metadata (`https://pypi.org/pypi/<pkg>/json`) on that date.

## Question

Best current Python stack for a strictly typed, local MCP server over SQLite.

## Recommendation

| Concern | Pick | Version | Source |
|---|---|---|---|
| MCP SDK | official `mcp` (use `mcp.server.MCPServer`) | 2.3.0, Production/Stable, Python >=3.10 | https://pypi.org/project/mcp/ |
| Project/env | `uv` | 0.13.13 | https://pypi.org/project/uv/ |
| Type checker | `pyright` strict (CI gate); `ty` optional as fast editor check | pyright 1.1.414; ty 1.3.0 | https://pypi.org/project/pyright/, https://pypi.org/project/ty/ |
| Lint/format | `ruff` | 0.17.6 | https://pypi.org/project/ruff/ |
| SQLite access | stdlib `sqlite3` behind a small typed repository module | stdlib | https://docs.python.org/3/library/sqlite3.html |
| Migrations | ordered `.sql` files + `PRAGMA user_version` | stdlib | https://www.sqlite.org/pragma.html#pragma_user_version |

Target Python 3.12+ (all picks support it; `fastmcp` and SQLAlchemy 2.1 need >=3.11).

## Findings

### MCP SDK

1. Official SDK `mcp` 2.3.0 is marked Production/Stable on PyPI.
2. Its README shows the v2 high-level server API: `from mcp.server import MCPServer; mcp = MCPServer("Demo")`. The v1 name `FastMCP` (`mcp.server.fastmcp`) is not the headline API any more. Source: PyPI project description of `mcp`.
3. Transports: stdio, Streamable HTTP, SSE. For a local server, stdio is enough. Source: same README.
4. Separate third-party `fastmcp` package (4.2.8) exists. It adds extras (proxying, auth, deploy) not needed for a local server. Prefer the official SDK to keep one fewer dependency. Docs: https://py.sdk.modelcontextprotocol.io/

### Type checker

1. pyright 1.1.414 (PyPI wrapper of Microsoft's checker). `typeCheckingMode = "strict"` in `[tool.pyright]`. Docs: https://microsoft.github.io/pyright/#/configuration
2. mypy 2.4.1 with `strict = true` is the alternative. Equivalent rigor; pyright is faster and matches the Pylance editor experience.
3. ty 1.3.0 (Astral) is marked Production/Stable. It is very fast but its strictness/rule coverage is younger than pyright's. Docs: https://docs.astral.sh/ty/
4. basedpyright 1.40.2 is a community fork with stricter defaults; consider if pyright strict is not strict enough.
5. Verdict: pyright strict as the gate. Run ty alongside only if it adds value.

### Lint/format

1. ruff 0.17.6 replaces flake8, isort, black. Docs: https://docs.astral.sh/ruff/
2. Enable broad rule sets (e.g. `select = ["ALL"]`, then ignore noisy ones), including `ANN` for annotation coverage.

### SQLite access layer

1. stdlib `sqlite3`: zero dependencies, full control. Rows are untyped tuples, so wrap queries in typed functions returning dataclasses / `TypedDict`. Docs: https://docs.python.org/3/library/sqlite3.html
2. sqlite-utils 4.2.2: convenient for ad-hoc data and CLI work. Dynamic API (dict rows); little typing benefit.
3. SQLAlchemy 2.1.10: typed ORM (`Mapped[...]`, `mapped_column`) works well with pyright. Docs: https://docs.sqlalchemy.org/en/21/orm/quickstart.html. Heavy for a small local server; worth it only if the schema is large or needs portability.
4. Verdict: raw `sqlite3` + thin typed repository module for a small schema. Switch to SQLAlchemy 2.1 if the domain grows.

### Migrations

1. Alembic 1.20.1 pairs with SQLAlchemy. Docs: https://alembic.sqlalchemy.org/. SQLite needs "batch mode" for ALTER operations: https://alembic.sqlalchemy.org/en/latest/batch.html
2. yoyo-migrations 9.0.0: plain-SQL migrations, no ORM.
3. `PRAGMA user_version`: SQLite stores an integer in the DB header for app use. Apply numbered `.sql` files above the current value in one transaction each, then bump it. Source: https://www.sqlite.org/pragma.html#pragma_user_version
4. Verdict: `user_version` + numbered SQL files with raw sqlite3; Alembic if SQLAlchemy is adopted.

## Open points

1. Not verified: whether the `mcp` SDK ships `py.typed` and passes pyright strict without stubs. Check in a prototype.
2. Not verified: ty's strict-mode feature parity with pyright at 1.3.0.
