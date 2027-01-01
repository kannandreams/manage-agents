# Tools

Tools execute actions. Each folder holds scripts for one domain and a README
with usage.

- [github](github/README.md): create GitHub Project items from a backlog file.
- [project](project/README.md): scaffold a new Python project.
- [release](release/README.md): draft a changelog from git history.
- `quality/`: the checks behind `just check` and the Git hooks. See
  [hooks](../docs/hooks.md).

## Acceptance Bar

Add a script only when it has:

- a clear caller and execution context
- deterministic inputs and outputs
- a dry-run mode when it changes external state
- failure messages that explain what to fix next

Put a script in the folder for its domain. Add a folder when a script fits
none of them; do not add an empty folder ahead of the script.

Keep reusable process in `skills/` or `workflows/`; keep only execution logic
here.
