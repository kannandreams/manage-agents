# manage-agents

`manage-agents` keeps reusable skills and other agent capabilities in one
repository. Projects reference the files directly or copy the skills they
need.

The repository contains shared guidance and execution helpers. Project-specific
decisions, paths, and state stay in the project that uses them.

## Skills

Each skill is a standalone capability with its own inputs, outputs, rules, and
acceptance criteria. A `cases.md` beside each skill holds prompts to replay to
check that it loads at the right time and changes what the agent does.

### Agents

- [agent-handoff](skills/agents/agent-handoff/SKILL.md): brief a subagent,
  another agent, or a later session so it can continue without the original
  context.
- [llm-eval-design](skills/agents/llm-eval-design/SKILL.md): design an
  evaluation that shows whether a prompt, model, or skill change helped.
- [mcp-tool-design](skills/agents/mcp-tool-design/SKILL.md): design MCP or
  agent tools that a model chooses and calls correctly.

### Architecture

- [architecture-decision-record](skills/architecture/architecture-decision-record/SKILL.md):
  record one costly-to-reverse decision with its options and consequences.
- [artifact-driven-integration](skills/architecture/artifact-driven-integration/SKILL.md):
  integrate through stable artifacts instead of internal runtime behavior.
- [cli-first-tool-design](skills/architecture/cli-first-tool-design/SKILL.md):
  prove a tool's core workflow through a command-line interface.
- [service-design](skills/architecture/service-design/SKILL.md): define service
  responsibilities, boundaries, interfaces, data flow, and operations.

### CI/CD

- [ci-cd-pipeline](skills/ci-cd/ci-cd-pipeline/SKILL.md): design a pipeline that
  builds, tests, and deploys software.

### Cloudflare

- [cloudflare-pages-web-analytics-status](skills/cloudflare/cloudflare-pages-web-analytics-status/SKILL.md):
  interpret Pages and Web Analytics deployment status.

### Code Quality

- [no-comments](skills/code-quality/no-comments/SKILL.md): audit the comments
  in a diff, delete the ones that narrate or excuse the code, and fix what
  they were covering for.

### Debugging

- [debugging](skills/debugging/debugging/SKILL.md): diagnose issues in
  development, staging, and production.

### GitHub

- [backlog-creation](skills/github/backlog-creation/SKILL.md): turn a goal or
  feature idea into an actionable backlog.
- [change-review](skills/github/change-review/SKILL.md): review a change for
  correctness, clarity, maintainability, and risk.
- [commit-conventions](skills/github/commit-conventions/SKILL.md): write a
  Conventional Commit message whose type matches the change.
- [issue-breakdown](skills/github/issue-breakdown/SKILL.md): split an issue into
  tasks with dependencies and implementation notes.
- [project-milestone](skills/github/project-milestone/SKILL.md): structure a
  milestone into executable work items.
- [pull-request-lifecycle](skills/github/pull-request-lifecycle/SKILL.md): take
  a working-tree change through pull request and merge.

### Goals

- [project-goals](skills/goals/project-goals/SKILL.md): define how a project
  and its subsystems measure success. The entry point for the `goals-` skills.
- [goals-claims-check](skills/goals/goals-claims-check/SKILL.md): check that
  public copy and demos match what the product does today.
- [goals-done-when](skills/goals/goals-done-when/SKILL.md): give every step of
  a plan a checkable finish line, ordered without dates.
- [goals-first-run-walkthrough](skills/goals/goals-first-run-walkthrough/SKILL.md):
  script and measure what a new user meets on a clean machine.

### Incident Management

- [incident-response](skills/incident/incident-response/SKILL.md): handle a
  production incident from detection through follow-up.
- [postmortem](skills/incident/postmortem/SKILL.md): write a blameless review
  of a resolved incident with owned action items.

### Meta

- [skill-authoring](skills/meta/skill-authoring/SKILL.md): write or revise a
  skill so it loads at the right time and changes what the agent does. Start
  from the [skill template](templates/skill.md).

### Principles

- [design-principles](skills/principles/design-principles/SKILL.md): apply
  durable design principles to a decision and name the one that decides it.

### Python

- [packaging-standards](skills/python/packaging-standards/SKILL.md): define a
  consistent Python packaging baseline.
- [uv-project-setup](skills/python/uv-project-setup/SKILL.md): set up a
  reproducible Python project with uv.

### Release

- [release-management](skills/release/release-management/SKILL.md): plan and
  coordinate a software release.

### Research

- [empirical-research](skills/research/empirical-research/SKILL.md): check a
  new ask against principles and goals, then test it by experiment. The entry
  point for the `research-` skills.
- [research-benchmark-comparison](skills/research/research-benchmark-comparison/SKILL.md):
  compare two implementations with numbers that can be reproduced.
- [research-design-rfc](skills/research/research-design-rfc/SKILL.md): write a
  design proposal built one checked step at a time.
- [research-feasibility-trial](skills/research/research-feasibility-trial/SKILL.md):
  test the riskiest assumption with throwaway code first.
- [research-generality-test](skills/research/research-generality-test/SKILL.md):
  prove a core is general with two different use cases and a strain log.
- [research-reference-model](skills/research/research-reference-model/SKILL.md):
  check a fast implementation against a slow, obviously correct one.
- [research-stand-in-testing](skills/research/research-stand-in-testing/SKILL.md):
  test against a fake of an outside service, then confirm once for real.

### Security

- [appsec-review](skills/security/appsec-review/SKILL.md): review code,
  configuration, and infrastructure for security risks.

### Ship

- [ship-checks](skills/ship/ship-checks/SKILL.md): choose and run the checks
  something must pass before it goes out. The entry point for the `ship-`
  skills.
- [ship-agent-containment](skills/ship/ship-agent-containment/SKILL.md): try
  every path around the limits placed on an AI agent or untrusted caller.
- [ship-dependency-pinning](skills/ship/ship-dependency-pinning/SKILL.md): pin
  exact versions and move each pin on purpose.
- [ship-public-repo-readiness](skills/ship/ship-public-repo-readiness/SKILL.md):
  check a private repository before it is made public.
- [ship-release-publishing](skills/ship/ship-release-publishing/SKILL.md):
  publish the files that were reviewed, with a person taking the publish step.

### Testing

- [test-strategy](skills/testing/test-strategy/SKILL.md): define a practical
  testing approach for a codebase or change.

### Tooling

- [just-command-orchestration](skills/tooling/just-command-orchestration/SKILL.md):
  centralize project commands in a maintainable Justfile.

### Writing

- [explanation-voice](skills/writing/explanation-voice/SKILL.md): teach an
  idea to a reader meeting it for the first time, from a concrete situation.
- [reference-voice](skills/writing/reference-voice/SKILL.md): write concise
  documentation, release notes, and UI copy.

The [capabilities index](docs/capabilities-index.md) groups skills with the
workflows, templates, and tools that support them.

## Install As A Plugin

The skills install as one plugin, `ma`, in Claude Code and in Codex. Both read
the same `skills/` folders, so there is one copy of each skill.

In Claude Code, at the prompt of a session:

```text
/plugin install ma --marketplace kannandreams/manage-agents
```

Run a skill as `/ma:<skill-name>`, such as `/ma:no-comments`.

In Codex, from a shell:

```bash
codex plugin marketplace add kannandreams/manage-agents
codex plugin add ma@manage-agents
```

Type `$` in a Codex session and pick a skill, listed as `ma:<skill-name>`.

See [Consuming manage-agents](docs/consuming.md#install-as-a-plugin) for what
each runtime reads and how to keep the manifests in step.

## Claude Code Mods

Mods change Claude Code's own interface. This repository is a Claude Code
plugin marketplace for them.

- [task-pane](mods/task-pane/README.md): a pane beside the chat that shows the
  agent's task list and ticks items off as they complete.
- [ctx-filter](mods/ctx-filter/README.md): keeps noisy test output out of
  Claude's context. Claude reads a short summary with the error lines; the full
  output is saved to a log it can open.

Install a mod at the prompt of a Claude Code session, replacing `task-pane`
with the mod's name:

```text
/plugin install task-pane --marketplace kannandreams/manage-agents
```

Or from a shell:

```bash
claude plugin install task-pane --marketplace kannandreams/manage-agents
```

Add `--scope project` to install a mod for one project only. Each mod's README
covers its setup and how to turn it off.

## Repository Layout

```text
skills/<domain>/<name>/   one skill: SKILL.md and its cases.md
workflows/                sequences that combine skills
templates/                document shapes for standard outputs
examples/                 worked examples of the above in use
tools/<domain>/           scripts that execute actions and checks
hooks/                    Git hooks for this repository
mods/<name>/              Claude Code mods, one plugin per folder
docs/                     architecture, consumption models, and the index
.claude-plugin/           Claude Code marketplace: the mods and the skills plugin
.codex-plugin/            Codex manifest for the skills plugin
.agents/plugins/          Codex marketplace
```

- [Workflows](workflows/) compose skills into repeatable sequences.
- [Templates](templates/) standardize common outputs.
- [Examples](examples/README.md) show the capabilities in use.
- [Hooks](docs/hooks.md) run the repository checks before a commit or push.
- [Tools](tools/README.md) execute focused actions and quality checks.
- [Documentation](docs/) covers the architecture and consumption models.

Markdown files and folders use `kebab-case` names. Shell scripts use
`snake_case`. A file does not repeat its folder's name: the release workflow
is `workflows/release.md`. A skill that belongs to a group carries the group's
prefix, `goals-`, `research-`, or `ship-`, so the group sorts together where
skills are listed by name.

## Reference The Library Directly

Clone, mount, or vendor the repository when a project needs workflows,
templates, examples, hooks, tools, or several skills as reference material.
Point the project's `AGENTS.md` at the specific files it should use.

To use one skill, copy its folder, with `SKILL.md` and `cases.md` together,
into the project's skills directory.

See [Consuming manage-agents](docs/consuming.md) for sibling checkout,
submodule, subtree, and vendored layouts.

## Repository Model

- Skills describe reusable capabilities.
- Workflows sequence skills.
- Tools execute actions.
- Templates standardize outputs.
- Examples demonstrate usage.

Content stays Markdown-first, modular, and independent of a specific model or
agent runtime. New capabilities should extend the smallest relevant layer and
link to shared material instead of duplicating it.
