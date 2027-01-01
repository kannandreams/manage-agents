# Changelog

## Unreleased

### Added

- The skills install as one plugin, `ma`, in Claude Code and Codex. The
  Claude Code entry is in `.claude-plugin/marketplace.json`; Codex reads
  `.codex-plugin/plugin.json` and `.agents/plugins/marketplace.json`. Both
  point at `skills/`. `check_plugin_manifests.sh` fails when a skill domain
  is missing from the Claude Code entry.
- `no-comments` skill in a new `code-quality` domain: a comment audit run as
  a separate pass from a brief, followed by fixes to the code the deleted
  comments excused. Adapted from the pstack skill of the same name, with no
  runtime-specific tool names.
- `explanation-voice` skill for prose that teaches an idea to a first-time
  reader: a concrete situation first, connected sentences, terms explained at
  first use, and the reader's likely question answered where it arises.
- Four skill groups, each with an entry skill that routes to focused skills
  sharing a name prefix. `design-principles` holds durable decision rules.
  `project-goals` leads `goals-done-when`, `goals-first-run-walkthrough`, and
  `goals-claims-check`. `empirical-research` leads `research-design-rfc`,
  `research-feasibility-trial`, `research-benchmark-comparison`,
  `research-stand-in-testing`, `research-reference-model`, and
  `research-generality-test`. `ship-checks` leads `ship-agent-containment`,
  `ship-public-repo-readiness`, `ship-release-publishing`, and
  `ship-dependency-pinning`.
- ctx-filter 0.2.0: a `/ctx-filter` savings pane comparing each filtered run's
  full output with what Claude read, in lines and estimated tokens, with the
  first lines of each and a session total in the status line. Includes a demo
  test suite in `mods/ctx-filter/dev/demo/` and engine tests for the pane.
- ctx-filter skipped any command containing the text `ctx-filter`, so a test
  run under a path such as `mods/ctx-filter/` was never filtered. It now skips
  only commands it has already wrapped.
- ctx-filter's repeat rule showed the first and last 200 lines when a failure
  repeated, which hid a failure in the middle of the output. It now shows the
  error lines with 25 lines before and 15 after, up to 400 lines.
- `postmortem` skill, which `incident-response` hands off to, and a step for it
  in `incident_response_workflow`.
- `architecture-decision-record` skill and `templates/adr_template.md`.
- `agents` domain: `agent-handoff`, `llm-eval-design`, and `mcp-tool-design`.
- A `cases.md` of replay cases beside every skill: three prompts that should
  load it and one that belongs to its nearest neighbour.
  `check_skill_schema.sh` now requires one.
- `skill-authoring` skill and `templates/skill_template.md` for writing skills
  that trigger on their `description` and encode non-obvious rules.
- `commit-conventions` skill, promoted from the commit type notes in
  `TODO.md`. It matches the types `hooks/commit-msg` enforces.
- GitHub Actions workflow running `tools/quality/check_all.sh` and the
  ctx-filter tests on every pull request, and a `just check-mods` recipe.
- `just-command-orchestration` skill for centralizing project command wrappers
  and execution orchestration in a `Justfile`.
- `cloudflare-pages-web-analytics-status` skill for interpreting Cloudflare
  Pages and Web Analytics status output, including guidance on when MCP is
  useful versus unnecessary.
- `Justfile`, local Git hook samples, hook installation docs, and lightweight
  quality checks for skill schema, capability index drift, Markdown, and shell
  scripts.
- `reference-voice` skill for writing documentation, release notes and UI copy
  in reference voice, with the six tells of essay voice and three checks to run
  before committing prose.
- `pull-request-lifecycle` skill for taking a change from working tree to
  merged pull request, covering explicit file staging, author attribution, and
  waiting on the checks a pull request itself introduces.

### Changed

- `reference-voice` (1.2.0) now hands concept pages, guides, and design
  explanations to `explanation-voice`. Its rules are unchanged.
- **Breaking:** the repository is now `manage-agents` (was `agent-forge`), and
  so is the mod marketplace name. GitHub redirects the old URL. Skill paths are
  unchanged.
- **Breaking:** Markdown files use `kebab-case` and no longer repeat their
  folder's name. Workflows: `backlog-creation`, `code-review`,
  `incident-response`, `milestone-execution`, `release`. Templates: `adr`,
  `architecture`, `milestone`, `skill`. Examples: `backlog-input`, `milestone`,
  `release`. Docs: `capabilities-index`, `consuming`. Older entries below keep
  the names the files had at the time.
- `tools/README.md` indexes the tool folders and holds the acceptance bar for
  new scripts. The capabilities index now lists every workflow, template, and
  tool.
- **Breaking:** `code-review` is now `change-review` and `security-review` is
  now `appsec-review`. Claude Code ships built-in commands with the old names,
  and an installed skill and a built-in with one name shadow each other.
  Consumers holding a copy remove the old name and add the new one.
- Every skill `description` now states what the skill does and when to use it.
  Agents choose a skill from `name` and `description` alone, so phrasings kept
  only in `triggers` did not load it. Minor versions bumped.
- `change-review`, `test-strategy`, and `incident-response` rewritten (2.0.0)
  with a severity scale and finding format, a risk-to-layer table, and SEV
  levels with a status update format and a rollback-first rule.
- `allowed-tools` now matches each workflow: `debugging` can edit, and
  `release-management`, `change-review`, `appsec-review`, `issue-breakdown`,
  and `ci-cd-pipeline` can run commands.
- Repository prose has no em dashes, as `reference-voice` requires, and
  `check_markdown_quality.sh` now fails on one.
- `check_skill_schema.sh` now fails when a skill's `name` differs from its
  directory, or an unquoted `description` contains `: `, which is invalid YAML.
- `release_workflow` now stops for an explicit go-ahead before releasing, as
  `release-management` requires, and lists its expected result.
- `examples/README.md` lists every example.

- `release-management` now separates authorization to merge from authorization
  to release, and requires an explicit go-ahead before tagging or publishing.
- `uv-project-setup` now rules out bare `pip` for every Python step, locally and
  in CI, and points at `uv run --with` for one-off scripts.
- The README now states the repository's capability-library purpose directly,
  links every skill, and documents the direct-reference consumption paths.

### Removed

- The `agents/` and `tools/automation/` folders, which held only a README.
  The handoff format lives in the `agent-handoff` skill.
- The repository-specific Node/npm `agent-forge` CLI, its package metadata,
  fixtures, documentation, and Node-only quality check. Projects mount the
  library or copy a skill folder.
- Tuff installation and update guidance in `README.md` and
  `docs/consuming.md`.

### Fixed

- `tools/project/scaffold.sh` put pytest in an optional extra that `uv sync`
  does not install, so the printed `uv run pytest` step failed. It now uses a
  `dev` dependency group and writes the chosen license into `pyproject.toml`.
- `tools/release/changelog.sh` dropped `test`, `ci`, `perf`, `style`, and
  `build` commits, classified commits by body lines, omitted the root commit
  when no tag existed, and titled unreleased changes with the previous tag.
- `tools/quality/check_shell.sh` failed whenever `shellcheck` was installed,
  which blocked the pre-commit hook.
- The task-pane README named a `/tasks` command; the command is `/task-pane`.

## 1.0.0 (2026-06-30)

### Added

- 15 production-grade skills across 9 domains (architecture, ci-cd, debugging,
  github, incident, python, release, security, testing) with YAML frontmatter,
  triggers, and `allowed-tools`.
- 3 lifecycle skills: `ci-cd-pipeline`, `security-review`, `debugging`.
- `npx skills add` compatibility: all skills structured as
  `skills/<domain>/<name>/SKILL.md` directories.
- `version` and `triggers` frontmatter fields on all skills.
- `## When to invoke this skill` section with anti-trigger guidance on all
  skills.
- `allowed-tools` declarations on all skills.
- 4 underdefined skills completed with Example Workflow and Acceptance
  Criteria: `service-design`, `issue-breakdown`, `packaging-standards`,
  `uv-project-setup`.
- 2 new workflows: `architecture-design`, `python-bootstrap`.
- 2 new tools: `tools/release/changelog.sh`, `tools/project/scaffold.sh`.
- 2 new examples: `full-cycle.md`, `python-bootstrap.md`.
- 5 existing workflows: `backlog_creation_workflow`, `code_review_workflow`,
  `milestone_execution`, `release_workflow`, `incident_response_workflow`.
- 2 templates: `architecture_template`, `milestone_template`.
- 3 tools: `backlog_to_project.sh`, `changelog.sh`, `scaffold.sh`.

### Changed

- Restructured skills from flat `skills/<domain>/<name>.md` to
  `skills/<domain>/<name>/SKILL.md` with YAML frontmatter.
- Updated all docs, examples, and cross-references to new `SKILL.md` paths.
- Folded `## Purpose` into `## When to invoke this skill` on all skills.

### Removed

- 12 old flat skill `.md` files (replaced by directory-structured `SKILL.md`).
