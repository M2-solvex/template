# Claude Code — {{PROJECT_NAME}}

> **Reemplazar los placeholders `{{...}}` tras crear el repo desde esta plantilla.**

## Qué es este repo

{{PROJECT_DESCRIPTION}}

## Autoridad (4-ojos vs solo)

Rige `M2-solvex/knowledge-base/config` y `command-center/config/authority.yaml`.
Resumen:

- **Solo-decide**: impacto < 500 €, trabajo < 1 día, operación dentro de este repo.
- **4-ojos**: arquitectura cross-repo, launch de producto, firma cliente, MOU, contratación, presupuesto > 500 €.

Ante duda de diseño: ADR en `docs/adr/` y seguir. No esperes al humano.

## Stack

Python 3.12 · FastAPI · Pydantic · SQLite/Postgres · React+Vite (si hay frontend) · `uv` para deps.
Nada exótico sin ADR.

## Comandos

```bash
make up          # docker compose up (postgres+redis+minio)
make down        # stop stack
make check       # lint + typecheck + test
make db-migrate  # aplicar migraciones
```

## Tests

- `tests/unit/` — rápidos, sin IO externo.
- `tests/integration/` — tocan DB/API real del docker-compose.
- CI corre ambos en cada PR.

## Sesiones Claude Code

Al empezar una sesión aquí, el hook SessionStart lee las últimas notas en
`../knowledge-base/sessions/`. Al terminar, el Stop deja una nueva nota.
No modifiques los hooks de `~/.claude/settings.json` desde este repo.

## Convención de commits

Conventional Commits en inglés: `feat:`, `fix:`, `chore:`, `docs:`, etc.
Los commits largos pueden usar mensajes en castellano en el cuerpo.

## Ownership

- **Owner principal**: {{PROJECT_OWNER}}
- **Prioridad**: {{PRIORITY P0/P1/P2}}
- **Deadline duro** (si aplica): {{YYYY-MM-DD o "ninguno"}}

## Registro en Command Center

Tras crear el repo:

1. Añadir entrada en `M2-solvex/command-center/config/projects.yaml`.
2. Commit + PR en command-center.
3. Esperar al primer digest diario: si el proyecto aparece en verde → correcto.
