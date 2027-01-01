# Architecture

`manage-agents` is a Markdown-first capability library with a simple layered
structure. The layers are deliberately boring: they make it clear where process
definition ends and execution begins.

## Layers

### Skills

Skills are the smallest reusable units. A skill describes a capability with inputs, outputs, rules, and expected behavior.

### Workflows

Workflows orchestrate skills. They define the order of operations for a repeatable task or process.

### Templates

Templates standardize structure. They help projects produce consistent outputs without redefining formatting each time.

### Tools

Tools execute actions. They connect process guidance to shell scripts, APIs, or
local utilities. Tool logic should stay narrow; reusable judgment belongs in
skills and workflows.

### Examples

Examples show how the pieces fit together in practice. They are a bridge between shared capability and project usage.

### Mods

Mods change Claude Code's own interface. Each one is a self-contained plugin
under `mods/`, listed in `.claude-plugin/marketplace.json`. They are the one
layer tied to a specific agent runtime.

### Plugin Manifests

The manifests let an agent runtime install the skills as a plugin. They hold
names and paths only, and each runtime has its own file: the `ma` entry in
`.claude-plugin/marketplace.json` for Claude Code, and
`.codex-plugin/plugin.json` with `.agents/plugins/marketplace.json` for Codex.
Both point at `skills/`, so a skill is written once and stays free of
runtime-specific tool names.

## Repository Shape

The repository is intentionally shallow:

```text
skills/<domain>/<name>/   one skill: SKILL.md and its cases.md
workflows/                one file per end-to-end process
templates/                reusable document shapes
examples/                 worked examples
tools/<domain>/           executable helpers with a README per folder
hooks/                    Git hooks for this repository
mods/<name>/              Claude Code mods, one plugin per folder
docs/                     the operating model and the capabilities index
```

## Naming

- Markdown files and folders use `kebab-case`.
- Shell scripts use `snake_case`.
- A file does not repeat its folder's name: `workflows/release.md`, not
  `workflows/release_workflow.md`.
- A skill that belongs to a group carries the group's prefix: `goals-`,
  `research-`, or `ship-`. The group's entry skill has a plain name, such as
  `empirical-research`, and links to the prefixed skills.
- Skill paths are a contract. Consumers reference
  `skills/<domain>/<name>/SKILL.md` by path, so moving a skill is a breaking
  change.

## Design Constraints

- no framework required initially
- no vendor lock-in
- no assumptions about a single agent runtime
- no hidden coupling between shared assets and project-specific state
- no placeholder directories without a stated owner, purpose, or next action

## Growth Model

Add new capability by extending the smallest relevant layer:

1. add or refine a skill
2. compose it into a workflow if needed
3. add a template if the output should be standardized
4. document the pattern with an example

This keeps the repository easy to understand as it grows.
