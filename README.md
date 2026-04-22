# Plantilla M2-solvex

Plantilla base para nuevos repos (SaaS propios o proyectos cliente) de
M2-solvex. Marcada como `is_template: true` en GitHub — usa el botón
**Use this template** o `gh repo create ... --template M2-solvex/template`.

## Cómo arrancar un proyecto nuevo

```bash
gh repo create M2-solvex/<slug> --template M2-solvex/template --private
gh repo clone M2-solvex/<slug> ~/m2solvex/<slug>
cd ~/m2solvex/<slug>
./scripts/bootstrap_dev.sh
```

Tras el bootstrap:

1. Sustituye los placeholders `{{...}}` en `CLAUDE.md` y `docs/CODE_ROADMAP.md`.
2. Renombra el paquete Python: `mv src/PROJECT_NAME_SNAKE src/<tu_pkg>` y
   actualiza `pyproject.toml`.
3. Registra el proyecto en `M2-solvex/command-center/config/projects.yaml`.
4. Lee el playbook `knowledge-base/playbooks/launch-new-project.md`.

## Qué incluye

- `CLAUDE.md` + `AGENTS.md` base con reglas de autoridad.
- `Makefile` con `install`, `up`, `down`, `check`, `db-migrate`.
- `docker-compose.yml` con Postgres, Redis y MinIO.
- `pyproject.toml` (Python 3.12 + FastAPI + Pydantic + uv).
- `.github/workflows/ci.yml` (ruff + mypy + pytest).
- `.github/workflows/claude-review.yml` (review automática de PRs vía `anthropics/claude-code-action@beta`).
- `scripts/bootstrap_dev.sh` idempotente.

## Reglas que hereda todo proyecto nuevo

- **Autoridad**: ver `knowledge-base/strategy/` y `command-center/config/authority.yaml`.
- **Idioma**: código e inline docs en inglés; digest/playbooks en castellano.
- **Sin secretos en git**: `.env.example` es la única fuente de variables.
- **PRs pequeñas**: un cambio por PR. Feature flags por defecto apagados.
