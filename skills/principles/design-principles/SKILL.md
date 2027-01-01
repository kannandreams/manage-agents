---
name: design-principles
version: 1.0.0
description: Apply a short list of durable design principles to a decision, and say which principle decides it and why. Use when choosing between designs, reviewing a proposal against the project's rules, or answering "should we build it this way" before code is written.
triggers:
  - "design principles"
  - "which option should we pick"
  - "should we build it this way"
  - "check this against our principles"
allowed-tools: [Read]
---

# Design Principles Skill

## When to invoke this skill

Use it when a decision has more than one reasonable answer and the project's
standing rules should settle it.

Do not use it to record the decision afterwards. That is
`architecture-decision-record`. Do not use it when the answer needs an
experiment. That is `empirical-research`.

## Inputs

- the decision and the options being weighed
- the project's own principles file, such as `docs/principles.md`, when one
  exists

## Outputs

- for each option, the principles it keeps and the principles it breaks
- the chosen option, with the one principle that decides it
- any principle knowingly broken, with the reason and what would reverse it

## Principles

Each principle was paid for by a real mistake. The last column is that
mistake.

| Principle | What it rules out | Why |
| --- | --- | --- |
| Changes to stored data only add | Dropping or renaming a column in the release that stops using it | The previous release must still run, or rollback is impossible. Remove in a later release. |
| Enforce a limit from outside the thing it limits | A budget, network rule, or timeout checked by the code it restricts | The limited code can be wrong or hostile. |
| Allow what is known and refuse the rest | Block lists | Each path around a block list is found after someone used it. |
| Secrets stay with one broker | Keys in files, sandboxes, logs, or client machines | A copied key cannot be recalled. |
| Claim only what exists | Docs, pages, or demos that describe planned behaviour as present | Readers act on the claim, and the claim outlives the plan. |
| Pin exact versions and move the pin on purpose | Branch names and floating tags | An upgrade that arrives unasked brings its breaking changes with it. |
| Keep a third-party library behind one small interface | Library types spread through the codebase | The choice stays cheap to reverse. |
| A check that cannot fail proves nothing | Trusting a test or checker that has never reported a failure | Break the thing on purpose once and watch the check notice. |
| Plan by order, not by dates | Week estimates as the plan | What unblocks what stays true. Estimates do not. |
| The owner takes the step that cannot be undone | Publishing, releasing, deleting, or changing visibility on an approximate go-ahead | "Ready" is a status, not an instruction. |
| Know where every piece of state lives | In-memory state that a restart silently loses | Updating the service then ends the users' work in progress. |
| Adding means adding | Dropping existing items while adding new ones | A request to add is not a request to remove. |

## Rules

- The project's own principles come first. Where they conflict with this list,
  the project's file wins.
- Name the one principle that decides the question. A list of every principle
  that applies hides which one mattered.
- When two principles conflict, say so and let the owner choose. Do not pick
  silently.
- A principle is broken only with a written reason and the condition that
  would reverse the choice.
- Add a principle only after it was paid for, and record the case beside it. A
  principle with no case behind it is a preference.

## Example Workflow

1. Read the project's principles file when one exists, then the table above.
2. Write each option in one sentence.
3. Mark, for each option, the principles it keeps and breaks.
4. Choose, and name the deciding principle.
5. Hand a decision that is costly to reverse to
   `architecture-decision-record`.

## Acceptance Criteria

The output is acceptable when it:

- names one deciding principle for the chosen option
- lists every principle the chosen option breaks, each with a reason
- surfaces any conflict between principles instead of resolving it silently
- cites the project's own principles file when one exists
