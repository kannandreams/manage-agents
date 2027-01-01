---
name: ship-checks
version: 1.0.0
description: Choose and run the checks a change, release, or repository must pass before it goes out, and report which passed, which failed, and which were not run. Use when asked "is this ready to ship", "what should we check before release", or before making something public.
triggers:
  - "is this ready to ship"
  - "pre-release checks"
  - "what should we check before release"
  - "ship checklist"
allowed-tools: [Read, Grep, Bash]
---

# Ship Checks Skill

## When to invoke this skill

Use it to decide which checks apply to what is about to go out, run them, and
report the result.

Do not use it to plan and run the release itself. That is
`release-management`. Do not use it to review a diff for bugs. That is
`change-review`.

## Inputs

- what is going out: a release, a package, a repository, a page
- who receives it

## Outputs

- the list of checks that apply, with the reason each applies
- a result for each: passed, failed, or not run
- the blocking failures, and what the owner must decide

## Choosing The Checks

| Going out | Check |
| --- | --- |
| A product that runs AI agents or limits untrusted callers | [ship-agent-containment](../ship-agent-containment/SKILL.md) |
| A private repository becoming public | [ship-public-repo-readiness](../ship-public-repo-readiness/SKILL.md) |
| A package or binary to a registry | [ship-release-publishing](../ship-release-publishing/SKILL.md) |
| A change to a pinned dependency, base image, or vendored copy | [ship-dependency-pinning](../ship-dependency-pinning/SKILL.md) |
| An installable tool that new users will meet | [goals-first-run-walkthrough](../../goals/goals-first-run-walkthrough/SKILL.md) |
| Public copy or a demo | [goals-claims-check](../../goals/goals-claims-check/SKILL.md) |
| Code touching authentication, user input, or secrets | [appsec-review](../../security/appsec-review/SKILL.md) |

## Result Format

| Check | Result | Evidence | Blocks release |
| --- | --- | --- | --- |
| ship-release-publishing | Passed | Draft installed into an empty folder | |
| goals-first-run-walkthrough | Not run | No clean machine available | Yes |

## Rules

- Report a check that was not run as not run. Never fold it into "passed".
- Run each check against the built artifact, not the source tree.
- A failed check blocks the release unless the owner waives it in writing.
- Permission to merge is not permission to release, and permission to release
  is not permission to deploy. Ask for each.
- The owner takes any step that cannot be undone.

## Example Workflow

1. Name what is going out and who receives it.
2. Pick the checks from the table, with the reason for each.
3. Run each through its own skill.
4. Fill in the result table.
5. Hand the blocking failures and the not-run checks to the owner.

## Acceptance Criteria

The output is acceptable when it:

- lists every check that applies and why
- gives each check one of passed, failed, or not run, with evidence
- marks which results block the release
- leaves the irreversible step to the owner
