---
name: goals-done-when
version: 1.0.0
description: Give every step of a plan a "done when" line that someone can check, order the steps by what unblocks what, and end each stage with a decision to continue, change course, or stop. Use when writing or reviewing a plan, a task list, or acceptance criteria, or when a plan has dates but no checks.
triggers:
  - "done when"
  - "definition of done"
  - "order the plan"
  - "plan without dates"
allowed-tools: [Read, Write]
---

# Goals Done When Skill

## When to invoke this skill

Use it when a plan needs a finish line for each step and an order that does
not depend on estimates.

Do not use it to plan scope, ownership, and risks across several workstreams.
That is `project-milestone`. Do not use it to split one issue into tasks. That
is `issue-breakdown`.

## Inputs

- the goal the plan serves
- the steps, in any order
- anything outside the team's control that a step waits on

## Outputs

- an ordered step table
- a gate at the end of each stage
- for each outside blocker, what it blocks and what it does not

## Step Format

| Step | Needs | Done when | Status |
| --- | --- | --- | --- |
| Record the feed | Access token | One full day of records is stored and readable | Done |
| Build the checker | Recorded feed | The checker reports a planted difference | In progress |

Status is one of: not started, in progress, done, dropped. A dropped step
keeps its row and gains a reason.

## Rules

- Write "done when" as something observed, not something done. "The export
  command prints 40 rows for the sample file" can be checked. "Export
  implemented" cannot.
- Order steps by dependency. Leave out week estimates unless the owner asks
  for them. An order stays true when the work takes longer. Estimates do not.
- Start first whatever cannot be recovered later, such as recording data that
  is not kept anywhere else.
- Put the riskiest step early and test it the cheapest way. Use
  `research-feasibility-trial` for that step.
- Build the safety net before the thing it protects. A checker comes before
  the fast path it checks.
- End each stage with a gate: continue, change course, or stop, with the
  evidence that was looked at.
- For an outside blocker, list what it blocks and what can proceed without it.
  A blocker named without its reach stops more work than it has to.

## Example Workflow

1. List the steps.
2. Write what each step needs.
3. Sort by need, unrecoverable work first, riskiest work next.
4. Write each "done when" line.
5. Group the steps into stages and write each gate.
6. Update the status column as work lands.

## Acceptance Criteria

The output is acceptable when it:

- gives every step a "done when" line that a person or script can check
- orders steps so that no step comes before something it needs
- contains no date or duration unless the owner asked for one
- ends every stage with a gate
- keeps dropped steps with a reason
