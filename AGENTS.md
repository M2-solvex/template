# Agents

## claude-review (PR review bot)

Instalado vía `.github/workflows/claude-review.yml`.
Usa `anthropics/claude-code-action@beta`. Revisa PRs automáticamente cuando
se les pone el label `needs-review`.

## CI

`.github/workflows/ci.yml`. Python + ruff + mypy + pytest.
Debe estar verde para mergear.

## Session handoff

Los hooks viven en `~/.claude/settings.json` del fundador, no en este repo.
Los instala `M2-solvex/command-center/scripts/install_session_hooks.sh`.
