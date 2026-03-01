# Codex Slim Multi-Agent (tmux)

This is a simplified flow for refactoring in Codex CLI with minimal roles:

- Required: `orchestrator`, `analyst`, `developer`
- Optional: `reviewer` (quality gate every N iterations or before finish)

Use this when you want speed without the heavy 8-role process.

## Files

- `01_orchestrator_slim.md` - controls loop, status, handoffs
- `02_analyst_slim.md` - creates/updates technical spec and micro-backlog
- `03_developer_slim.md` - implements one micro-task, runs tests, reports
- `04_reviewer_optional_slim.md` - optional code review checkpoint
- `status.template.md` - status template for process tracking
- `scripts/start_tmux_slim.sh` - creates tmux session/windows

## Recommended role set

- For refactoring with medium risk:
  - `orchestrator + analyst + developer`
  - reviewer only before final merge

- For high-risk refactoring (core domain, billing, auth):
  - reviewer every 3-5 iterations

## Quick start

1. Prepare workspace in your project repo:

```bash
mkdir -p .agents/{input,artifacts,reports}
cp /path/to/codex_slim/status.template.md .agents/status.md
```

2. Put task and project context:

- `.agents/input/task.md`
- `.agents/input/project_context.md` (optional but recommended)

3. Start tmux layout:

```bash
bash /path/to/codex_slim/scripts/start_tmux_slim.sh /path/to/your/project refactor
```

4. In each tmux window run Codex with role prompt:

```bash
codex
```

Then paste content of the role file + concrete inputs for this run.

## Non-interactive option

You can run a role in one shot:

```bash
cat /path/to/codex_slim/02_analyst_slim.md .agents/input/task.md | codex exec -C /path/to/your/project -s workspace-write -
```

Same pattern applies for developer/reviewer.

## Artifacts convention

Use fixed paths so handoffs are stable:

- Spec: `.agents/artifacts/tz.md`
- Backlog: `.agents/artifacts/backlog.md`
- Questions: `.agents/artifacts/open_questions.md`
- Iteration report: `.agents/reports/iter_<N>.md`
- Optional review: `.agents/reports/review_<N>.md`
- Status: `.agents/status.md`

