# Consuming manage-agents

Downstream repositories mount the library, or copy the files they need, and
reference them from their own `AGENTS.md`.

## Use The Library

Skills, workflows, templates, examples, hooks, and tools are ordinary files in
this library. Mount the repository inside the consuming project to use them.

There are four practical Git-based layouts:

1. sibling repository
2. git submodule
3. git subtree
4. vendored copy

The recommended default is a git submodule when teams want explicit version
pinning, or a git subtree when they want the files to behave like normal repo
content. Both make the shared files visible inside the consuming repository.

## Recommended Layout

Use an in-repo path such as:

```text
consuming-repo/
  vendor/
    manage-agents/
```

This makes relative references stable for humans, agents, CI, and local tooling.

## Option 1: Sibling Repository

Example layout:

```text
workspace/
  manage-agents/
  consuming-repo/
```

Reference `manage-agents` from the consuming repo with paths like:

```md
- `../manage-agents/docs/capabilities-index.md`
- `../manage-agents/skills/python/uv-project-setup/SKILL.md`
```

Use this only when your agent runtime can read sibling directories. It is simple, but less reliable than mounting inside the repo.

## Option 2: Git Submodule

Use this when you want:

- a stable in-repo path
- independent version pinning
- explicit updates

Add it to the consuming repo:

```bash
git submodule add <manage-agents-repo-url> vendor/manage-agents
git commit -m "Add manage-agents submodule"
```

Clone with submodules:

```bash
git clone --recurse-submodules <consuming-repo-url>
```

Update the mounted version later:

```bash
git submodule update --remote vendor/manage-agents
git add vendor/manage-agents
git commit -m "Update manage-agents"
```

Use this when you want downstream repos to pin a specific `manage-agents` revision and upgrade deliberately.

## Option 3: Git Subtree

Use this when you want:

- the files committed directly into the consuming repo
- no submodule workflow
- simpler cloning for other contributors

Initial add:

```bash
git remote add manage-agents <manage-agents-repo-url>
git subtree add --prefix=vendor/manage-agents manage-agents main --squash
```

Pull updates later:

```bash
git subtree pull --prefix=vendor/manage-agents manage-agents main --squash
```

Use this when you want the mounted content to behave like normal repo files.

## Option 4: Vendored Copy

You can copy selected files or directories into the consuming repo manually.

Use this only when:

- the consuming repo needs a frozen local snapshot
- the team does not want git submodule or subtree workflows

This has the highest maintenance cost because updates are manual.

## Recommended AGENTS.md Pattern

Keep the consuming repo `AGENTS.md` short. Point to `manage-agents`, then list only the relevant topic files.

Example when mounted in `vendor/manage-agents/`:

```md
# Agent Instructions

## Shared Capability Library

Primary reference:
- `vendor/manage-agents/docs/capabilities-index.md`

Use these topic files for this project:
- `vendor/manage-agents/skills/python/uv-project-setup/SKILL.md`
- `vendor/manage-agents/skills/python/packaging-standards/SKILL.md`
- `vendor/manage-agents/skills/architecture/cli-first-tool-design/SKILL.md`
- `vendor/manage-agents/skills/architecture/artifact-driven-integration/SKILL.md`
- `vendor/manage-agents/skills/testing/test-strategy/SKILL.md`

## Project Constraints

- keep v1 simple
- use `target/manifest.json`
- generate outputs into `target/ggsql/`
```

## What Stays Local

Keep these in the consuming repo:

- project-specific paths
- domain-specific constraints
- exact command names
- current milestone scope
- local architecture decisions

Keep these in `manage-agents`:

- reusable engineering policy
- packaging standards
- workflow patterns
- shared tooling conventions
- generic capability definitions

## Decision Guide

Choose the mount strategy by operational need:

| Need | Recommended model |
|------|-------------------|
| Pin exact shared guidance per repo | Git submodule |
| Keep shared files as normal repository content | Git subtree |
| Local experimentation across sibling repos | Sibling repository |
| Frozen snapshot with manual updates | Vendored copy |

## Recommendation

- Mount `manage-agents` at `vendor/manage-agents/`, then reference only the
  relevant entries from `docs/capabilities-index.md` in the consuming
  repository's `AGENTS.md`.
- Copy a single skill folder, with `SKILL.md` and `cases.md` together, when the
  project needs one skill and a frozen snapshot is acceptable.

Each approach keeps project-specific decisions local. A submodule or subtree
also keeps a clear update path for shared capability.

## Install As A Plugin

Use this when you want the skills available in every project without mounting
the repository. The plugin is named `ma` and carries every skill under
`skills/`. Workflows, templates, tools, and hooks are not part of it.

| Runtime | Install | Run a skill |
| --- | --- | --- |
| Claude Code | `/plugin install ma --marketplace kannandreams/manage-agents` | `/ma:<skill-name>` |
| Codex | `codex plugin marketplace add kannandreams/manage-agents`, then `codex plugin add ma@manage-agents` | type `$` and pick `ma:<skill-name>` |

Each runtime reads its own manifest, and both manifests point at the same
`skills/` folders:

| File | Read by | Holds |
| --- | --- | --- |
| `.claude-plugin/marketplace.json` | Claude Code | the `ma` entry, with one path per skill domain |
| `.codex-plugin/plugin.json` | Codex | the plugin name, version, and `"skills": "./skills/"` |
| `.agents/plugins/marketplace.json` | Codex | the marketplace entry for `ma` |

Claude Code loads only the domains the `ma` entry lists, so a new domain
folder under `skills/` needs a line there. `just check-plugins` fails when one
is missing. Codex scans `skills/` recursively and needs no list.

Codex caches an installed plugin by the `version` in
`.codex-plugin/plugin.json`. Raise it when the skills change, then run
`codex plugin marketplace upgrade manage-agents`.

A skill works in both runtimes when it describes actions in plain words, such
as "start a subagent" or "ask the user", and names no runtime's tools. A skill
that needs a subagent keeps the subagent's brief in a file beside its
`SKILL.md`, as `no-comments` does, because the two runtimes define custom
agents in different formats.
