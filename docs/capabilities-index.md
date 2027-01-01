# Capabilities Index

`manage-agents` is organized as a reusable capability library. This index groups the shared assets by topic so downstream projects can reference only what they need.

## Selection Rules

- Use a skill when one capability is enough.
- Use a workflow when multiple skills need sequencing or handoff.
- Use a template when the output shape matters.
- Use a tool only when execution or external state changes are required.
- Prefer the narrowest matching asset. Do not load a full workflow for a single
  review, checklist, or one-file decision.

## Principles

- `skills/principles/design-principles/SKILL.md`

## Goals

- `skills/goals/project-goals/SKILL.md`
- `skills/goals/goals-done-when/SKILL.md`
- `skills/goals/goals-first-run-walkthrough/SKILL.md`
- `skills/goals/goals-claims-check/SKILL.md`

## Research

- `skills/research/empirical-research/SKILL.md`
- `skills/research/research-design-rfc/SKILL.md`
- `skills/research/research-feasibility-trial/SKILL.md`
- `skills/research/research-benchmark-comparison/SKILL.md`
- `skills/research/research-stand-in-testing/SKILL.md`
- `skills/research/research-reference-model/SKILL.md`
- `skills/research/research-generality-test/SKILL.md`

## Ship

- `skills/ship/ship-checks/SKILL.md`
- `skills/ship/ship-agent-containment/SKILL.md`
- `skills/ship/ship-public-repo-readiness/SKILL.md`
- `skills/ship/ship-release-publishing/SKILL.md`
- `skills/ship/ship-dependency-pinning/SKILL.md`

## Planning

- `skills/github/backlog-creation/SKILL.md`
- `skills/github/project-milestone/SKILL.md`
- `skills/github/issue-breakdown/SKILL.md`
- `workflows/backlog-creation.md`
- `workflows/milestone-execution.md`
- `templates/milestone.md`

## Quality

- `skills/github/change-review/SKILL.md`
- `skills/security/appsec-review/SKILL.md`
- `skills/testing/test-strategy/SKILL.md`
- `skills/code-quality/no-comments/SKILL.md`
- `workflows/code-review.md`

## Delivery

- `skills/github/pull-request-lifecycle/SKILL.md`
- `skills/github/commit-conventions/SKILL.md`
- `skills/release/release-management/SKILL.md`
- `skills/ci-cd/ci-cd-pipeline/SKILL.md`
- `workflows/release.md`
- `tools/release/changelog.sh`

## Tooling

- `skills/tooling/just-command-orchestration/SKILL.md`
- `tools/quality/check_all.sh`

## Operations

- `skills/incident/incident-response/SKILL.md`
- `skills/incident/postmortem/SKILL.md`
- `skills/debugging/debugging/SKILL.md`
- `workflows/incident-response.md`

## Cloudflare

- `skills/cloudflare/cloudflare-pages-web-analytics-status/SKILL.md`

## Agents

- `skills/agents/agent-handoff/SKILL.md`
- `skills/agents/llm-eval-design/SKILL.md`
- `skills/agents/mcp-tool-design/SKILL.md`

## Architecture

- `skills/architecture/architecture-decision-record/SKILL.md`
- `templates/adr.md`
- `skills/architecture/service-design/SKILL.md`
- `skills/architecture/cli-first-tool-design/SKILL.md`
- `skills/architecture/artifact-driven-integration/SKILL.md`
- `templates/architecture.md`
- `workflows/architecture-design.md`

## Writing

- `skills/writing/reference-voice/SKILL.md`
- `skills/writing/explanation-voice/SKILL.md`

## Authoring

- `skills/meta/skill-authoring/SKILL.md`
- `templates/skill.md`

## Python

- `skills/python/uv-project-setup/SKILL.md`
- `skills/python/packaging-standards/SKILL.md`
- `workflows/python-bootstrap.md`
- `tools/project/scaffold.sh`

## GitHub Tooling

- `tools/github/backlog_to_project.sh`

## How To Use

Downstream repos should reference only the relevant topic entries for the task
at hand and keep project-specific state in the consuming repo.

Example:

```md
For lightweight planning, use `skills/github/backlog-creation/SKILL.md` and `workflows/backlog-creation.md`.
For release tasks, use `skills/release/release-management/SKILL.md` and `workflows/release.md`.
```

## Claude Code Mods

- `mods/task-pane/`
- `mods/ctx-filter/`
- `.claude-plugin/marketplace.json`

## Plugin Manifests

- `.claude-plugin/marketplace.json`: the `ma` skills plugin for Claude Code
- `.codex-plugin/plugin.json`: the `ma` skills plugin for Codex
- `.agents/plugins/marketplace.json`: the Codex marketplace
- `tools/quality/check_plugin_manifests.sh`
